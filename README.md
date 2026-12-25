# dotfiles

Cấu hình tối giản cho **Terminal, Nhạc offline & Fastfetch** trên Arch / CachyOS.

## Thành phần đi kèm

- `.config/kitty/` — `kitty.conf` + bảng màu `themes/noctalia.conf`
- `.config/fish/` — `config.fish` (thiết lập bộ gõ `fcitx`)
- `.config/fastfetch/` — `config.jsonc` + logo `2b.txt`
- `.config/mpd/` — `mpd.conf` (PipeWire, nhận symlink trong `~/Music`, tự khôi phục ở trạng thái pause)
- `.config/rmpc/` — `config.ron` + theme `themes/clean.ron` (mở sẵn `Albums` sort theo `Year`, hiển thị `Disc-Track  Title`, bỏ `S/D`, thanh `Tabs` + `AlbumArt` + `Now Playing` bên phải `25%`, tắt chuột, 100% offline)

## Cài lại trên máy mới

```bash
git clone <URL_REPO_CUA_BAN> ~/dotfiles
cd ~/dotfiles
./install.sh
```

Script `install.sh` sẽ tự động:
1. Cài các gói cần thiết: `kitty`, `fish`, `ttf-jetbrains-mono-nerd`, `fastfetch`, `mpd`, `rmpc`, `mpd-mpris`.
2. Copy toàn bộ config trong `.config/` vào `~/.config/`.
3. Tạo thư mục `~/.local/share/mpd/playlists`, `~/.local/state/mpd`, `~/Music`.
4. Bật `mpd.socket` và `mpd-mpris.service`.

## Liên kết thư mục nhạc

```bash
ln -s /duong/dan/thu-muc-nhac ~/Music/
```

Sau khi thêm shortcut mới vào `~/Music`, mở `rmpc` và bấm `u` để quét lại thư viện.

## Phím tắt `rmpc` thường dùng

- `1` / `2` / `3` hoặc `Tab` / `Shift+Tab`: Chuyển tab `Albums`, `Queue`, `Search`
- `↑` / `↓` / `←` / `→` (hoặc `k` `j` `h` `l`): Di chuyển
- `Enter`: Mở / Phát | `a` / `A`: Thêm album / tất cả vào Queue
- `p`: Play / Pause | `>` / `<`: Bài tiếp / trước | `f` / `b`: Tua tới / lùi
- `.` / `,`: Tăng / giảm âm lượng
- `z` / `x` / `c` / `v`: Repeat / Random / Consume / Single
- `d` / `D` (trong `Queue`): Xóa 1 bài / xóa sạch Queue
- `/`: Lọc tìm nhanh | `u`: Quét nhạc mới | `q`: Thoát (nhạc vẫn chạy nền)
