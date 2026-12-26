import math
import os
import struct
import zlib

DENSITIES = {
    "mdpi": 48,
    "hdpi": 72,
    "xhdpi": 96,
    "xxhdpi": 144,
    "xxxhdpi": 192,
}

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def lerp(a, b, t):
    return a + (b - a) * max(0.0, min(1.0, t))


def dist_to_segment(px, py, x1, y1, x2, y2):
    dx, dy = x2 - x1, y2 - y1
    length_sq = dx * dx + dy * dy
    t = 0.0 if length_sq == 0 else max(0.0, min(1.0, ((px - x1) * dx + (py - y1) * dy) / length_sq))
    return math.hypot(px - (x1 + t * dx), py - (y1 + t * dy))


def sample(x, y):
    t = (x + y) * 0.5
    bg = (
        int(lerp(7, 22, t)),
        int(lerp(22, 52, t)),
        int(lerp(40, 89, t)),
        255,
    )
    r = 0.22
    cx = max(r - x, 0.0, x - (1.0 - r))
    cy = max(r - y, 0.0, y - (1.0 - r))
    outside_round = math.hypot(cx, cy) - r
    if outside_round > 0:
        return (0, 0, 0, 0)

    shield = False
    if 0.18 <= y <= 0.82:
        if y <= 0.50:
            half = 0.26 + 0.02 * ((y - 0.18) / 0.32)
        else:
            half = 0.28 * math.sqrt(max(0.0, 1.0 - ((y - 0.50) / 0.32) ** 2))
        shield = abs(x - 0.5) <= half

    if shield:
        st = (x - 0.22 + (y - 0.18)) / 1.2
        color = (
            int(lerp(0, 79, st)),
            int(lerp(169, 195, st)),
            int(lerp(157, 247, st)),
            255,
        )
        border = abs(x - 0.5) > half - 0.012 or y < 0.20
        if border:
            color = (255, 255, 255, 110)
        d1 = dist_to_segment(x, y, 0.38, 0.50, 0.47, 0.59)
        d2 = dist_to_segment(x, y, 0.47, 0.59, 0.64, 0.41)
        if min(d1, d2) < 0.034:
            color = (255, 255, 255, 255)
        return color
    return bg


def png_chunk(tag, data):
    return (
        struct.pack(">I", len(data))
        + tag
        + data
        + struct.pack(">I", zlib.crc32(tag + data) & 0xFFFFFFFF)
    )


def render(size, ss=4):
    n = size * ss
    rows = []
    for py in range(n):
        row = bytearray([0])
        for px in range(n):
            x = (px + 0.5) / n
            y = (py + 0.5) / n
            r = g = b = a = 0
            for oy in range(ss):
                for ox in range(ss):
                    cr, cg, cb, ca = sample((px + ox + 0.5) / n, (py + oy + 0.5) / n)
                    alpha = ca / 255.0 * (1.0 / (ss * ss))
                    r += cr * alpha
                    g += cg * alpha
                    b += cb * alpha
                    a += alpha * 255
            if a > 0:
                r, g, b = int(r / (a / 255)), int(g / (a / 255)), int(b / (a / 255))
            row.extend((min(255, int(r)), min(255, int(g)), min(255, int(b)), min(255, int(a))))
        rows.append(bytes(row))
    raw = b"".join(rows)
    ihdr = struct.pack(">IIBBBBB", size, size, 8, 6, 0, 0, 0)
    return (
        b"\x89PNG\r\n\x1a\n"
        + png_chunk(b"IHDR", ihdr)
        + png_chunk(b"IDAT", zlib.compress(raw, 9))
        + png_chunk(b"IEND", b"")
    )


def main():
    for density, size in DENSITIES.items():
        path = os.path.join(ROOT, "android", "app", "src", "main", "res", "mipmap-" + density, "ic_launcher.png")
        with open(path, "wb") as f:
            f.write(render(size))
        print("wrote", path)


if __name__ == "__main__":
    main()
