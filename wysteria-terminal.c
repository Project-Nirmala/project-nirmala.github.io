#include <errno.h>
#include <fcntl.h>
#include <pty.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/wait.h>
#include <unistd.h>
#include <glib-unix.h>
#include <gtk/gtk.h>

#define MAX_COLS 400
#define MAX_ROWS 200
#define HISTORY 2000
#define MAX_PARAMS 16
#define PAD 4
#define DEFAULT_FG 0xd3d7cf
#define DEFAULT_BG 0x1e1e1e
#define CLIPBOARD_PATH "/dev/clipboard"
#define CLIPBOARD_MAX 32768

enum { ATTR_BOLD = 1, ATTR_UNDERLINE = 2, ATTR_INVERSE = 4, ATTR_SKIP = 8 };
enum { STATE_TEXT, STATE_ESC, STATE_CSI, STATE_OSC, STATE_OSC_ESC, STATE_CHARSET };

struct cell {
    gunichar ch;
    guint32 fg, bg;
    guint8 attr;
};

struct line {
    struct cell cell[MAX_COLS];
};

static struct line *screen[MAX_ROWS], *other[MAX_ROWS], *history[HISTORY];
static int history_count, history_start, scroll;
static int cols = 80, rows = 24;
static int cx, cy, saved_x, saved_y, wrap_pending;
static int top, bottom = 23;
static struct cell pen = { ' ', DEFAULT_FG, DEFAULT_BG, 0 };
static struct cell saved_pen;
static int cursor_visible = 1, app_cursor, autowrap = 1, alternate, bracketed, line_graphics;
static int state, params[MAX_PARAMS], nparams, private_mode, charset_slot;
static char osc[256];
static int osc_len;
static gunichar utf_code;
static int utf_left;
static int master = -1;
static GtkWidget *window, *area, *header;
static PangoFontDescription *font;
static int cell_w = 8, cell_h = 16;
static int selecting, selected, sel_x0, sel_y0, sel_x1, sel_y1;

static void reply(const char *data, size_t length)
{
    while (length > 0) {
        ssize_t n = write(master, data, length);

        if (n < 0 && errno == EINTR) {
            continue;
        }
        if (n < 0 && errno == EAGAIN) {
            g_usleep(1000);
            continue;
        }
        if (n <= 0) {
            return;
        }
        data += n;
        length -= (size_t)n;
    }
}

static void clear_cells(struct line *line, int from, int to)
{
    struct cell blank = { ' ', pen.fg, pen.bg, 0 };
    int i;

    for (i = MAX(from, 0); i < MIN(to, MAX_COLS); i++) {
        line->cell[i] = blank;
    }
}

static void push_history(const struct line *line)
{
    int slot = (history_start + history_count) % HISTORY;

    if (history_count == HISTORY) {
        history_start = (history_start + 1) % HISTORY;
    } else {
        history_count++;
    }
    if (!history[slot]) {
        history[slot] = g_new(struct line, 1);
    }
    *history[slot] = *line;
    if (scroll) {
        scroll = MIN(scroll + 1, history_count);
    }
}

static void scroll_up(int from, int count, int keep)
{
    int i;

    for (i = 0; i < count && from <= bottom; i++) {
        struct line *first = screen[from];

        if (keep && from == 0 && !alternate) {
            push_history(first);
        }
        memmove(&screen[from], &screen[from + 1], (size_t)(bottom - from) * sizeof(screen[0]));
        screen[bottom] = first;
        clear_cells(first, 0, MAX_COLS);
    }
}

static void scroll_down(int from, int count)
{
    int i;

    for (i = 0; i < count && from <= bottom; i++) {
        struct line *last = screen[bottom];

        memmove(&screen[from + 1], &screen[from], (size_t)(bottom - from) * sizeof(screen[0]));
        screen[from] = last;
        clear_cells(last, 0, MAX_COLS);
    }
}

static void line_feed(void)
{
    if (cy == bottom) {
        scroll_up(top, 1, 1);
    } else if (cy < rows - 1) {
        cy++;
    }
}

static void move_to(int x, int y)
{
    cx = CLAMP(x, 0, cols - 1);
    cy = CLAMP(y, 0, rows - 1);
    wrap_pending = 0;
}

static void put_char(gunichar ch)
{
    static const gunichar graphics[] = {
        0x25c6, 0x2592, 0x2409, 0x240c, 0x240d, 0x240a, 0x00b0, 0x00b1,
        0x2424, 0x240b, 0x2518, 0x2510, 0x250c, 0x2514, 0x253c, 0x23ba,
        0x23bb, 0x2500, 0x23bc, 0x23bd, 0x251c, 0x2524, 0x2534, 0x252c,
        0x2502, 0x2264, 0x2265, 0x03c0, 0x2260, 0x00a3, 0x00b7
    };
    int width;

    if (line_graphics && ch >= '`' && ch <= '~') {
        ch = graphics[ch - '`'];
    }
    if (g_unichar_iszerowidth(ch)) {
        return;
    }
    width = g_unichar_iswide(ch) ? 2 : 1;
    if (wrap_pending || cx + width > cols) {
        if (autowrap) {
            cx = 0;
            line_feed();
        } else {
            cx = cols - width;
        }
        wrap_pending = 0;
    }
    screen[cy]->cell[cx] = pen;
    screen[cy]->cell[cx].ch = ch;
    if (width == 2) {
        screen[cy]->cell[cx + 1] = pen;
        screen[cy]->cell[cx + 1].attr |= ATTR_SKIP;
    }
    if (cx + width >= cols) {
        cx = cols - 1;
        wrap_pending = 1;
    } else {
        cx += width;
    }
}

static guint32 palette(int index)
{
    static const guint32 base[16] = {
        0x2e3436, 0xcc0000, 0x4e9a06, 0xc4a000, 0x3465a4, 0x75507b, 0x06989a, 0xd3d7cf,
        0x555753, 0xef2929, 0x8ae234, 0xfce94f, 0x729fcf, 0xad7fa8, 0x34e2e2, 0xeeeeec
    };
    static const int level[6] = { 0, 95, 135, 175, 215, 255 };

    index &= 255;
    if (index < 16) {
        return base[index];
    }
    if (index < 232) {
        index -= 16;
        return (guint32)(level[index / 36] << 16 | level[index / 6 % 6] << 8 | level[index % 6]);
    }
    return (guint32)(8 + (index - 232) * 10) * 0x010101;
}

static void set_style(void)
{
    int i;

    for (i = 0; i < nparams; i++) {
        int p = params[i];

        if (p == 0) {
            pen.fg = DEFAULT_FG;
            pen.bg = DEFAULT_BG;
            pen.attr = 0;
        } else if (p == 1) {
            pen.attr |= ATTR_BOLD;
        } else if (p == 4) {
            pen.attr |= ATTR_UNDERLINE;
        } else if (p == 7) {
            pen.attr |= ATTR_INVERSE;
        } else if (p == 22) {
            pen.attr &= ~ATTR_BOLD;
        } else if (p == 24) {
            pen.attr &= ~ATTR_UNDERLINE;
        } else if (p == 27) {
            pen.attr &= ~ATTR_INVERSE;
        } else if (p >= 30 && p <= 37) {
            pen.fg = palette(p - 30);
        } else if (p >= 40 && p <= 47) {
            pen.bg = palette(p - 40);
        } else if (p >= 90 && p <= 97) {
            pen.fg = palette(p - 82);
        } else if (p >= 100 && p <= 107) {
            pen.bg = palette(p - 92);
        } else if (p == 39) {
            pen.fg = DEFAULT_FG;
        } else if (p == 49) {
            pen.bg = DEFAULT_BG;
        } else if ((p == 38 || p == 48) && i + 2 < nparams && params[i + 1] == 5) {
            *(p == 38 ? &pen.fg : &pen.bg) = palette(params[i + 2]);
            i += 2;
        } else if ((p == 38 || p == 48) && i + 4 < nparams && params[i + 1] == 2) {
            *(p == 38 ? &pen.fg : &pen.bg) = (guint32)((params[i + 2] & 255) << 16 |
                (params[i + 3] & 255) << 8 | (params[i + 4] & 255));
            i += 4;
        }
    }
}

static void save_cursor(void)
{
    saved_x = cx;
    saved_y = cy;
    saved_pen = pen;
}

static void restore_cursor(void)
{
    pen = saved_pen;
    move_to(saved_x, saved_y);
}

static void set_alternate(int on)
{
    int i;

    if (on == alternate) {
        return;
    }
    if (on) {
        save_cursor();
    }
    for (i = 0; i < MAX_ROWS; i++) {
        struct line *swap = screen[i];

        screen[i] = other[i];
        other[i] = swap;
        if (on) {
            clear_cells(screen[i], 0, MAX_COLS);
        }
    }
    alternate = on;
    scroll = 0;
    if (!on) {
        restore_cursor();
    }
}

static void set_mode(int on)
{
    int i;

    for (i = 0; i < nparams; i++) {
        if (params[i] == 1) {
            app_cursor = on;
        } else if (params[i] == 7) {
            autowrap = on;
        } else if (params[i] == 25) {
            cursor_visible = on;
        } else if (params[i] == 47 || params[i] == 1047 || params[i] == 1049) {
            set_alternate(on);
        } else if (params[i] == 2004) {
            bracketed = on;
        }
    }
}

static void reset_terminal(void)
{
    int i;

    set_alternate(0);
    pen.fg = DEFAULT_FG;
    pen.bg = DEFAULT_BG;
    pen.attr = 0;
    saved_pen = pen;
    top = 0;
    bottom = rows - 1;
    cursor_visible = autowrap = 1;
    app_cursor = bracketed = line_graphics = 0;
    for (i = 0; i < MAX_ROWS; i++) {
        clear_cells(screen[i], 0, MAX_COLS);
    }
    move_to(0, 0);
}

static void csi(char final)
{
    int n = params[0] > 0 ? params[0] : 1;
    struct cell *cell = screen[cy]->cell;
    char buffer[32];
    int i;

    if (private_mode) {
        if (private_mode == '?' && (final == 'h' || final == 'l')) {
            set_mode(final == 'h');
        }
        return;
    }
    switch (final) {
    case 'A': move_to(cx, cy - n); break;
    case 'B': case 'e': move_to(cx, cy + n); break;
    case 'C': case 'a': move_to(cx + n, cy); break;
    case 'D': move_to(cx - n, cy); break;
    case 'E': move_to(0, cy + n); break;
    case 'F': move_to(0, cy - n); break;
    case 'G': case '`': move_to(n - 1, cy); break;
    case 'd': move_to(cx, n - 1); break;
    case 'H': case 'f': move_to((params[1] > 0 ? params[1] : 1) - 1, n - 1); break;
    case 'J':
        if (params[0] == 0) {
            clear_cells(screen[cy], cx, MAX_COLS);
            for (i = cy + 1; i < rows; i++) {
                clear_cells(screen[i], 0, MAX_COLS);
            }
        } else if (params[0] == 1) {
            clear_cells(screen[cy], 0, cx + 1);
            for (i = 0; i < cy; i++) {
                clear_cells(screen[i], 0, MAX_COLS);
            }
        } else if (params[0] == 2) {
            for (i = 0; i < rows; i++) {
                clear_cells(screen[i], 0, MAX_COLS);
            }
        } else if (params[0] == 3) {
            history_count = history_start = scroll = 0;
        }
        break;
    case 'K':
        clear_cells(screen[cy], params[0] == 0 ? cx : 0, params[0] == 1 ? cx + 1 : MAX_COLS);
        break;
    case 'L': case 'M':
        if (cy >= top && cy <= bottom) {
            if (final == 'L') {
                scroll_down(cy, MIN(n, rows));
            } else {
                scroll_up(cy, MIN(n, rows), 0);
            }
        }
        break;
    case 'P':
        n = MIN(n, cols - cx);
        memmove(&cell[cx], &cell[cx + n], (size_t)(cols - cx - n) * sizeof(*cell));
        clear_cells(screen[cy], cols - n, cols);
        break;
    case '@':
        n = MIN(n, cols - cx);
        memmove(&cell[cx + n], &cell[cx], (size_t)(cols - cx - n) * sizeof(*cell));
        clear_cells(screen[cy], cx, cx + n);
        break;
    case 'X': clear_cells(screen[cy], cx, cx + MIN(n, cols - cx)); break;
    case 'S': scroll_up(top, MIN(n, rows), 1); break;
    case 'T': scroll_down(top, MIN(n, rows)); break;
    case 'm': set_style(); break;
    case 'r': {
        int from = n - 1;
        int to = (params[1] > 0 ? MIN(params[1], rows) : rows) - 1;

        if (from < to) {
            top = from;
            bottom = to;
            move_to(0, 0);
        }
        break;
    }
    case 's': save_cursor(); break;
    case 'u': restore_cursor(); break;
    case 'n':
        if (params[0] == 6) {
            snprintf(buffer, sizeof(buffer), "\033[%d;%dR", cy + 1, cx + 1);
            reply(buffer, strlen(buffer));
        } else if (params[0] == 5) {
            reply("\033[0n", 4);
        }
        break;
    case 'c': reply("\033[?6c", 5); break;
    }
}

static void finish_osc(void)
{
    osc[osc_len] = '\0';
    if ((osc[0] == '0' || osc[0] == '2') && osc[1] == ';' && header &&
        g_utf8_validate(osc + 2, -1, NULL)) {
        gtk_header_bar_set_title(GTK_HEADER_BAR(header), osc + 2);
        gtk_window_set_title(GTK_WINDOW(window), osc + 2);
    }
    state = STATE_TEXT;
}

static void control(unsigned char c)
{
    if (c == '\r') {
        move_to(0, cy);
    } else if (c == '\n' || c == '\v' || c == '\f') {
        wrap_pending = 0;
        line_feed();
    } else if (c == '\b') {
        move_to(cx - 1, cy);
    } else if (c == '\t') {
        move_to((cx / 8 + 1) * 8, cy);
    }
}

static void escape(unsigned char c)
{
    state = STATE_TEXT;
    if (c == '[') {
        memset(params, 0, sizeof(params));
        nparams = 1;
        private_mode = 0;
        state = STATE_CSI;
    } else if (c == ']') {
        osc_len = 0;
        state = STATE_OSC;
    } else if (c == '(' || c == ')') {
        charset_slot = c;
        state = STATE_CHARSET;
    } else if (c == '7') {
        save_cursor();
    } else if (c == '8') {
        restore_cursor();
    } else if (c == 'D') {
        line_feed();
    } else if (c == 'E') {
        move_to(0, cy);
        line_feed();
    } else if (c == 'M') {
        if (cy == top) {
            scroll_down(top, 1);
        } else {
            move_to(cx, cy - 1);
        }
    } else if (c == 'c') {
        reset_terminal();
    }
}

static void feed(unsigned char c)
{
    if (state == STATE_OSC || state == STATE_OSC_ESC) {
        if (c == 7 || (state == STATE_OSC_ESC && c == '\\')) {
            finish_osc();
        } else if (c == 27) {
            state = STATE_OSC_ESC;
        } else if (osc_len < (int)sizeof(osc) - 1) {
            osc[osc_len++] = (char)c;
        }
        return;
    }
    if (c == 27) {
        state = STATE_ESC;
        utf_left = 0;
        return;
    }
    if (c < 32 || c == 127) {
        control(c);
        return;
    }
    if (state == STATE_ESC) {
        escape(c);
    } else if (state == STATE_CHARSET) {
        if (charset_slot == '(') {
            line_graphics = c == '0';
        }
        state = STATE_TEXT;
    } else if (state == STATE_CSI) {
        if (c >= '0' && c <= '9') {
            params[nparams - 1] = MIN(params[nparams - 1] * 10 + c - '0', 65535);
        } else if (c == ';' || c == ':') {
            nparams = MIN(nparams + 1, MAX_PARAMS);
        } else if (c >= '<' && c <= '?') {
            private_mode = c;
        } else if (c >= 0x40) {
            state = STATE_TEXT;
            csi((char)c);
        } else {
            private_mode = c;
        }
    } else if (c < 128) {
        utf_left = 0;
        put_char(c);
    } else if ((c & 0xc0) == 0x80) {
        if (utf_left > 0) {
            utf_code = utf_code << 6 | (c & 0x3f);
            if (!--utf_left) {
                put_char(g_unichar_validate(utf_code) ? utf_code : 0xfffd);
            }
        }
    } else if ((c & 0xe0) == 0xc0) {
        utf_code = c & 0x1f;
        utf_left = 1;
    } else if ((c & 0xf0) == 0xe0) {
        utf_code = c & 0x0f;
        utf_left = 2;
    } else if ((c & 0xf8) == 0xf0) {
        utf_code = c & 0x07;
        utf_left = 3;
    }
}

static const struct line *visible_line(int row)
{
    int index = history_count - scroll + row;

    if (index < history_count) {
        return history[(history_start + index) % HISTORY];
    }
    return screen[index - history_count];
}

static int in_selection(int x, int y)
{
    int a = sel_y0 * cols + sel_x0;
    int b = sel_y1 * cols + sel_x1;
    int p = y * cols + x;

    return selected && p >= MIN(a, b) && p <= MAX(a, b);
}

static void set_color(cairo_t *cr, guint32 color)
{
    cairo_set_source_rgb(cr, (color >> 16 & 255) / 255.0, (color >> 8 & 255) / 255.0,
                         (color & 255) / 255.0);
}

static void draw_glyph(cairo_t *cr, PangoLayout *layout, int x, int y, int room)
{
    int width, height;

    pango_layout_get_pixel_size(layout, &width, &height);
    cairo_save(cr);
    cairo_translate(cr, x + MAX(room - width, 0) / 2, y);
    if (width > room) {
        cairo_scale(cr, (double)room / width, 1);
    }
    pango_cairo_show_layout(cr, layout);
    cairo_restore(cr);
}

static gboolean on_draw(GtkWidget *widget, cairo_t *cr, gpointer data)
{
    PangoLayout *layout = pango_cairo_create_layout(cr);
    int x, y;

    (void)data;
    set_color(cr, DEFAULT_BG);
    cairo_paint(cr);
    pango_layout_set_font_description(layout, font);
    for (y = 0; y < rows; y++) {
        const struct line *line = visible_line(y);

        for (x = 0; x < cols; x++) {
            const struct cell *c = &line->cell[x];
            int width = x + 1 < cols && (line->cell[x + 1].attr & ATTR_SKIP) ? 2 : 1;
            int cursor = cursor_visible && !scroll && x == cx && y == cy;
            int invert = ((c->attr & ATTR_INVERSE) != 0) ^ in_selection(x, y) ^
                         (cursor && gtk_widget_has_focus(widget));
            guint32 fg = invert ? c->bg : c->fg;
            guint32 bg = invert ? c->fg : c->bg;
            int px = PAD + x * cell_w, py = PAD + y * cell_h;
            char text[8];

            if (c->attr & ATTR_SKIP) {
                continue;
            }
            if (bg != DEFAULT_BG) {
                set_color(cr, bg);
                cairo_rectangle(cr, px, py, width * cell_w, cell_h);
                cairo_fill(cr);
            }
            set_color(cr, fg);
            if (c->ch != ' ') {
                text[g_unichar_to_utf8(c->ch, text)] = '\0';
                pango_font_description_set_weight(font, c->attr & ATTR_BOLD ?
                                                  PANGO_WEIGHT_BOLD : PANGO_WEIGHT_NORMAL);
                pango_layout_set_font_description(layout, font);
                pango_layout_set_text(layout, text, -1);
                draw_glyph(cr, layout, px, py, width * cell_w);
            }
            if (c->attr & ATTR_UNDERLINE) {
                cairo_rectangle(cr, px, py + cell_h - 1, width * cell_w, 1);
                cairo_fill(cr);
            }
            if (cursor && !gtk_widget_has_focus(widget)) {
                cairo_set_line_width(cr, 1);
                cairo_rectangle(cr, px + 0.5, py + 0.5, width * cell_w - 1, cell_h - 1);
                cairo_stroke(cr);
            }
        }
    }
    g_object_unref(layout);
    return TRUE;
}

static void on_size(GtkWidget *widget, GdkRectangle *area_size, gpointer data)
{
    int new_cols = CLAMP((area_size->width - 2 * PAD) / cell_w, 2, MAX_COLS);
    int new_rows = CLAMP((area_size->height - 2 * PAD) / cell_h, 2, MAX_ROWS);
    struct winsize size = { 0 };

    (void)widget;
    (void)data;
    if (new_cols == cols && new_rows == rows) {
        return;
    }
    while (cy >= new_rows) {
        struct line *first = screen[0];

        if (!alternate) {
            push_history(first);
        }
        memmove(&screen[0], &screen[1], (MAX_ROWS - 1) * sizeof(screen[0]));
        screen[MAX_ROWS - 1] = first;
        clear_cells(first, 0, MAX_COLS);
        cy--;
    }
    cols = new_cols;
    rows = new_rows;
    top = 0;
    bottom = rows - 1;
    selected = 0;
    move_to(cx, cy);
    size.ws_col = (unsigned short)cols;
    size.ws_row = (unsigned short)rows;
    if (master >= 0) {
        ioctl(master, TIOCSWINSZ, &size);
    }
}

static void store_clipboard(const char *text, size_t length)
{
    int fd = open(CLIPBOARD_PATH, O_WRONLY);

    if (length > CLIPBOARD_MAX) {
        length = CLIPBOARD_MAX;
        while (length > 0 && (text[length] & 0xc0) == 0x80) {
            length--;
        }
    }
    gtk_clipboard_set_text(gtk_clipboard_get(GDK_SELECTION_CLIPBOARD), text, (int)length);
    if (fd < 0) {
        return;
    }
    if (write(fd, text, length) < 0) {
        g_printerr("wysteria-terminal: cannot write clipboard: %s\n", g_strerror(errno));
    }
    close(fd);
}

static char *load_clipboard(void)
{
    int fd = open(CLIPBOARD_PATH, O_RDONLY);
    char *text;
    size_t length = 0;
    ssize_t n;

    if (fd < 0) {
        return gtk_clipboard_wait_for_text(gtk_clipboard_get(GDK_SELECTION_CLIPBOARD));
    }
    text = g_malloc(CLIPBOARD_MAX + 1);
    while (length < CLIPBOARD_MAX) {
        n = read(fd, text + length, CLIPBOARD_MAX - length);
        if (n <= 0) {
            break;
        }
        length += (size_t)n;
    }
    text[length] = '\0';
    close(fd);
    return text;
}

static void copy_selection(void)
{
    GString *text = g_string_new(NULL);
    int a = sel_y0 * cols + sel_x0;
    int b = sel_y1 * cols + sel_x1;
    int from = MIN(a, b), to = MAX(a, b);
    int p;

    for (p = from; p <= to; p++) {
        const struct cell *c = &visible_line(p / cols)->cell[p % cols];

        if (!(c->attr & ATTR_SKIP)) {
            g_string_append_unichar(text, c->ch);
        }
        if (p % cols == cols - 1 || p == to) {
            while (text->len && text->str[text->len - 1] == ' ') {
                g_string_truncate(text, text->len - 1);
            }
            if (p != to) {
                g_string_append_c(text, '\n');
            }
        }
    }
    if (text->len) {
        store_clipboard(text->str, text->len);
    }
    g_string_free(text, TRUE);
}

static void paste(void)
{
    char *text = load_clipboard();
    const char *p;

    if (!text) {
        return;
    }
    if (bracketed) {
        reply("\033[200~", 6);
    }
    for (p = text; *p; p++) {
        if (*p != 27) {
            reply(*p == '\n' ? "\r" : p, 1);
        }
    }
    if (bracketed) {
        reply("\033[201~", 6);
    }
    g_free(text);
}

static gboolean on_key(GtkWidget *widget, GdkEventKey *key, gpointer data)
{
    static const struct { guint key; const char *normal, *app; } keys[] = {
        { GDK_KEY_Up, "\033[A", "\033OA" }, { GDK_KEY_Down, "\033[B", "\033OB" },
        { GDK_KEY_Right, "\033[C", "\033OC" }, { GDK_KEY_Left, "\033[D", "\033OD" },
        { GDK_KEY_Home, "\033[H", "\033OH" }, { GDK_KEY_End, "\033[F", "\033OF" },
        { GDK_KEY_Insert, "\033[2~", NULL }, { GDK_KEY_Delete, "\033[3~", NULL },
        { GDK_KEY_Page_Up, "\033[5~", NULL }, { GDK_KEY_Page_Down, "\033[6~", NULL },
        { GDK_KEY_F1, "\033OP", NULL }, { GDK_KEY_F2, "\033OQ", NULL },
        { GDK_KEY_F3, "\033OR", NULL }, { GDK_KEY_F4, "\033OS", NULL },
        { GDK_KEY_F5, "\033[15~", NULL }, { GDK_KEY_F6, "\033[17~", NULL },
        { GDK_KEY_F7, "\033[18~", NULL }, { GDK_KEY_F8, "\033[19~", NULL },
        { GDK_KEY_F9, "\033[20~", NULL }, { GDK_KEY_F10, "\033[21~", NULL },
        { GDK_KEY_F11, "\033[23~", NULL }, { GDK_KEY_F12, "\033[24~", NULL },
        { GDK_KEY_BackSpace, "\177", NULL }, { GDK_KEY_Return, "\r", NULL },
        { GDK_KEY_KP_Enter, "\r", NULL }, { GDK_KEY_Tab, "\t", NULL },
        { GDK_KEY_ISO_Left_Tab, "\033[Z", NULL }, { GDK_KEY_Escape, "\033", NULL }
    };
    int ctrl = (key->state & GDK_CONTROL_MASK) != 0;
    int shift = (key->state & GDK_SHIFT_MASK) != 0;
    guint32 ch = gdk_keyval_to_unicode(key->keyval);
    const char *sequence = NULL;
    char text[8];
    int length = 0;
    size_t i;

    (void)data;
    if (ctrl && shift && gdk_keyval_to_upper(key->keyval) == GDK_KEY_C) {
        if (selected) {
            copy_selection();
        }
        return TRUE;
    }
    if (ctrl && shift && gdk_keyval_to_upper(key->keyval) == GDK_KEY_V) {
        paste();
        return TRUE;
    }
    if (shift && key->keyval == GDK_KEY_Insert) {
        paste();
        return TRUE;
    }
    if (shift && (key->keyval == GDK_KEY_Page_Up || key->keyval == GDK_KEY_Page_Down)) {
        scroll = CLAMP(scroll + (key->keyval == GDK_KEY_Page_Up ? rows / 2 : -rows / 2),
                       0, alternate ? 0 : history_count);
        selected = 0;
        gtk_widget_queue_draw(widget);
        return TRUE;
    }
    for (i = 0; i < G_N_ELEMENTS(keys); i++) {
        if (keys[i].key == key->keyval) {
            sequence = app_cursor && keys[i].app ? keys[i].app : keys[i].normal;
        }
    }
    if (!sequence && ch) {
        if (ctrl && ch >= '@' && ch < 127) {
            text[0] = (char)(ch & 31);
            length = 1;
        } else if (ctrl && ch == ' ') {
            text[0] = '\0';
            length = 1;
        } else {
            length = g_unichar_to_utf8(ch, text);
        }
    } else if (sequence) {
        length = (int)strlen(sequence);
    }
    if (!length) {
        return FALSE;
    }
    if (key->state & GDK_MOD1_MASK) {
        reply("\033", 1);
    }
    reply(sequence ? sequence : text, (size_t)length);
    scroll = 0;
    selected = 0;
    gtk_widget_queue_draw(widget);
    return TRUE;
}

static void point_at(double x, double y, int *col, int *row)
{
    *col = CLAMP(((int)x - PAD) / cell_w, 0, cols - 1);
    *row = CLAMP(((int)y - PAD) / cell_h, 0, rows - 1);
}

static gboolean on_button(GtkWidget *widget, GdkEventButton *event, gpointer data)
{
    (void)data;
    gtk_widget_grab_focus(widget);
    if (event->type == GDK_BUTTON_PRESS && event->button == GDK_BUTTON_PRIMARY) {
        point_at(event->x, event->y, &sel_x0, &sel_y0);
        selecting = 1;
        selected = 0;
    } else if (event->type == GDK_BUTTON_RELEASE && event->button == GDK_BUTTON_PRIMARY) {
        selecting = 0;
        if (selected) {
            copy_selection();
        }
    } else if (event->type == GDK_BUTTON_PRESS && event->button == GDK_BUTTON_MIDDLE) {
        paste();
    }
    gtk_widget_queue_draw(widget);
    return TRUE;
}

static gboolean on_motion(GtkWidget *widget, GdkEventMotion *event, gpointer data)
{
    (void)data;
    if (selecting) {
        point_at(event->x, event->y, &sel_x1, &sel_y1);
        selected = sel_x1 != sel_x0 || sel_y1 != sel_y0;
        gtk_widget_queue_draw(widget);
    }
    return TRUE;
}

static gboolean on_wheel(GtkWidget *widget, GdkEventScroll *event, gpointer data)
{
    (void)data;
    if (event->direction == GDK_SCROLL_UP && !alternate) {
        scroll = MIN(scroll + 3, history_count);
    } else if (event->direction == GDK_SCROLL_DOWN) {
        scroll = MAX(scroll - 3, 0);
    }
    selected = 0;
    gtk_widget_queue_draw(widget);
    return TRUE;
}

static gboolean on_output(gint fd, GIOCondition condition, gpointer data)
{
    unsigned char buffer[8192];
    ssize_t n = read(fd, buffer, sizeof(buffer));
    ssize_t i;

    (void)condition;
    (void)data;
    if (n < 0 && (errno == EAGAIN || errno == EINTR)) {
        return G_SOURCE_CONTINUE;
    }
    if (n <= 0) {
        gtk_main_quit();
        return G_SOURCE_REMOVE;
    }
    for (i = 0; i < n; i++) {
        feed(buffer[i]);
    }
    selected = 0;
    gtk_widget_queue_draw(area);
    return G_SOURCE_CONTINUE;
}

static pid_t spawn(char **command)
{
    struct winsize size = { 0 };
    const char *shell = getenv("SHELL");
    int slave;
    pid_t pid;

    size.ws_col = (unsigned short)cols;
    size.ws_row = (unsigned short)rows;
    if (openpty(&master, &slave, NULL, NULL, &size) < 0) {
        return -1;
    }
    pid = fork();
    if (pid == 0) {
        close(master);
        setsid();
        if (ioctl(slave, TIOCSCTTY, 0) < 0) {
            _exit(126);
        }
        dup2(slave, 0);
        dup2(slave, 1);
        dup2(slave, 2);
        if (slave > 2) {
            close(slave);
        }
        signal(SIGPIPE, SIG_DFL);
        setenv("TERM", "xterm-256color", 1);
        if (command) {
            execvp(command[0], command);
        } else {
            shell = shell && *shell ? shell : "/bin/sh";
            execl(shell, shell, (char *)NULL);
        }
        _exit(127);
    }
    close(slave);
    fcntl(master, F_SETFD, FD_CLOEXEC);
    fcntl(master, F_SETFL, fcntl(master, F_GETFL) | O_NONBLOCK);
    return pid;
}

static void measure(void)
{
    PangoLayout *layout;
    int width, height;

    font = pango_font_description_from_string("DejaVu Sans Mono 11");
    layout = gtk_widget_create_pango_layout(area, "0000000000");
    pango_layout_set_font_description(layout, font);
    pango_layout_get_pixel_size(layout, &width, &height);
    cell_w = MAX(width / 10, 1);
    cell_h = MAX(height, 1);
    g_object_unref(layout);
}

int main(int argc, char **argv)
{
    char **command = NULL;
    pid_t pid;
    int i;

    if (argc > 2 && !strcmp(argv[1], "-e")) {
        command = argv + 2;
        argc = 1;
    }
    for (i = 0; i < MAX_ROWS; i++) {
        screen[i] = g_new0(struct line, 1);
        other[i] = g_new0(struct line, 1);
    }
    reset_terminal();
    gtk_init(&argc, &argv);
    window = gtk_window_new(GTK_WINDOW_TOPLEVEL);
    header = gtk_header_bar_new();
    gtk_header_bar_set_title(GTK_HEADER_BAR(header), "Wysteria Terminal");
    gtk_header_bar_set_decoration_layout(GTK_HEADER_BAR(header), ":maximize,close");
    gtk_header_bar_set_show_close_button(GTK_HEADER_BAR(header), TRUE);
    gtk_window_set_titlebar(GTK_WINDOW(window), header);
    gtk_window_set_title(GTK_WINDOW(window), "Wysteria Terminal");
    area = gtk_drawing_area_new();
    measure();
    gtk_widget_set_size_request(area, 20 * cell_w, 5 * cell_h);
    gtk_window_set_default_size(GTK_WINDOW(window), 80 * cell_w + 2 * PAD,
                                24 * cell_h + 2 * PAD + 46);
    gtk_widget_set_can_focus(area, TRUE);
    gtk_widget_add_events(area, GDK_KEY_PRESS_MASK | GDK_BUTTON_PRESS_MASK |
                          GDK_BUTTON_RELEASE_MASK | GDK_BUTTON1_MOTION_MASK | GDK_SCROLL_MASK);
    g_signal_connect(area, "draw", G_CALLBACK(on_draw), NULL);
    g_signal_connect(area, "size-allocate", G_CALLBACK(on_size), NULL);
    g_signal_connect(area, "key-press-event", G_CALLBACK(on_key), NULL);
    g_signal_connect(area, "button-press-event", G_CALLBACK(on_button), NULL);
    g_signal_connect(area, "button-release-event", G_CALLBACK(on_button), NULL);
    g_signal_connect(area, "motion-notify-event", G_CALLBACK(on_motion), NULL);
    g_signal_connect(area, "scroll-event", G_CALLBACK(on_wheel), NULL);
    g_signal_connect(window, "destroy", G_CALLBACK(gtk_main_quit), NULL);
    gtk_container_add(GTK_CONTAINER(window), area);
    pid = spawn(command);
    if (pid < 0) {
        g_printerr("wysteria-terminal: cannot start shell: %s\n", g_strerror(errno));
        return 1;
    }
    g_unix_fd_add(master, G_IO_IN | G_IO_HUP | G_IO_ERR, on_output, NULL);
    gtk_widget_show_all(window);
    gtk_widget_grab_focus(area);
    gtk_main();
    close(master);
    kill(-pid, SIGHUP);
    waitpid(pid, NULL, WNOHANG);
    return 0;
}
