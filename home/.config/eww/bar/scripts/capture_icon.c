#include <X11/Xatom.h>
#include <X11/Xlib.h>
#include <X11/Xutil.h>
#include <gd.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <time.h>

#define ICON_SIZE 25
#define CACHE_DIR "/tmp/icon_cache"
#define FALLBACK_ICON "/home/YOUR_USER/.config/eww/bar/assets/icon_fallback.png"

static Display* dpy;
static Atom net_active, net_icon;

static char* get_wm_class(Window win) {
    XClassHint hint;
    if (XGetClassHint(dpy, win, &hint)) {
        char* cls = strdup(hint.res_class ? hint.res_class : "unknown");
        if (hint.res_name) XFree(hint.res_name);
        if (hint.res_class) XFree(hint.res_class);
        return cls;
    }
    return strdup("unknown");
}

static int file_exists(const char* path) {
    struct stat st;
    return stat(path, &st) == 0;
}

static int x_error_handler(Display* d, XErrorEvent* e) { return 0; }

static void render_icon(Window win, const char* path) {
    Atom type;
    int fmt;
    unsigned long n, left;
    unsigned char* data = NULL;

    XGetWindowProperty(dpy, win, net_icon, 0, 0x7FFFFFFF, False, XA_CARDINAL,
                       &type, &fmt, &n, &left, &data);
    if (!data || n < 2) {
        if (data) XFree(data);
        return;
    }

    unsigned long* icon = (unsigned long*)data;
    unsigned long *best = NULL, best_w = 0, best_h = 0;
    unsigned long *p = icon, *end = icon + n;

    while (p + 2 < end) {
        unsigned long w = p[0], h = p[1];
        if (p + 2 + w * h > end) break;
        if (!best ||
            (w >= ICON_SIZE && h >= ICON_SIZE && w * h < best_w * best_h) ||
            (best_w < ICON_SIZE && w > best_w)) {
            best = p;
            best_w = w;
            best_h = h;
        }
        p += 2 + w * h;
    }

    if (!best) {
        XFree(data);
        return;
    }

    gdImagePtr src = gdImageCreateTrueColor(best_w, best_h);
    gdImageSaveAlpha(src, 1);
    gdImageAlphaBlending(src, 0);

    for (unsigned long y = 0; y < best_h; y++)
        for (unsigned long x = 0; x < best_w; x++) {
            unsigned long argb = best[2 + y * best_w + x];
            gdImageSetPixel(
                src, x, y,
                gdTrueColorAlpha((argb >> 16) & 0xFF, (argb >> 8) & 0xFF,
                                 argb & 0xFF,
                                 127 - (((argb >> 24) & 0xFF) >> 1)));
        }

    gdImagePtr dst = gdImageCreateTrueColor(ICON_SIZE, ICON_SIZE);
    gdImageSaveAlpha(dst, 1);
    gdImageAlphaBlending(dst, 0);
    gdImageCopyResampled(dst, src, 0, 0, 0, 0, ICON_SIZE, ICON_SIZE, best_w,
                         best_h);

    FILE* out = fopen(path, "wb");
    if (out) {
        gdImagePngEx(dst, out, 1);
        fclose(out);
    }  // 1 = fast compression

    gdImageDestroy(src);
    gdImageDestroy(dst);
    XFree(data);
}

int main(void) {
    dpy = XOpenDisplay(NULL);
    if (!dpy) return 1;

    char fallback[512];
    snprintf(fallback, sizeof(fallback),
             "%s/.config/eww/bar/assets/icon_fallback.png", getenv("HOME"));

    net_active = XInternAtom(dpy, "_NET_ACTIVE_WINDOW", False);
    net_icon = XInternAtom(dpy, "_NET_WM_ICON", False);
    mkdir(CACHE_DIR, 0755);

    Window root = DefaultRootWindow(dpy);
    XSelectInput(dpy, root, PropertyChangeMask);
    XSetErrorHandler(x_error_handler);

    Atom type;
    int fmt;
    unsigned long n, left;
    unsigned char* d;
    XEvent ev;
    char last_output[512] = "";

    d = NULL;
    XGetWindowProperty(dpy, root, net_active, 0, 1, False, XA_WINDOW, &type,
                       &fmt, &n, &left, &d);
    if (d && n > 0) {
        Window win = *(Window*)d;
        XFree(d);
        if (win == None) {
            strcpy(last_output, fallback);
        } else {
            char* cls = get_wm_class(win);
            char path[512];
            snprintf(path, sizeof(path), "%s/%s.png", CACHE_DIR, cls);
            if (!file_exists(path)) render_icon(win, path);
            if (file_exists(path))
                strcpy(last_output, path);
            else
                strcpy(last_output, fallback);
            free(cls);
        }
        printf("%s\n", last_output);
        fflush(stdout);
    }

    while (1) {
        XNextEvent(dpy, &ev);
        while (XPending(dpy)) XNextEvent(dpy, &ev);

        if (ev.type != PropertyNotify || ev.xproperty.atom != net_active)
            continue;

        d = NULL;
        XGetWindowProperty(dpy, root, net_active, 0, 1, False, XA_WINDOW, &type,
                           &fmt, &n, &left, &d);
        if (!d || n == 0) continue;

        Window win = *(Window*)d;
        XFree(d);

        char output[512];
        if (win == None) {
            strcpy(output, fallback);
        } else {
            char* cls = get_wm_class(win);
            snprintf(output, sizeof(output), "%s/%s.png", CACHE_DIR, cls);
            if (!file_exists(output)) render_icon(win, output);
            if (!file_exists(output)) strcpy(output, fallback);
            free(cls);
        }

        if (strcmp(output, last_output) != 0) {
            strcpy(last_output, output);
            printf("%s\n", output);
            fflush(stdout);
        } else if (strcmp(output, fallback) != 0) {
            printf("%s\n", output);
            fflush(stdout);
        }
    }
}
