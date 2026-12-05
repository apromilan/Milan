import sys
import tkinter as tk
from tkinter import filedialog, messagebox
from pathlib import Path

try:
    from PIL import Image, ImageTk
except ImportError:
    import subprocess
    subprocess.check_call([sys.executable, "-m", "pip", "install", "pillow"])
    from PIL import Image, ImageTk

try:
    RESAMPLE_FAST = Image.Resampling.BILINEAR
    RESAMPLE_HQ = Image.Resampling.LANCZOS
except AttributeError:
    RESAMPLE_FAST = Image.BILINEAR
    RESAMPLE_HQ = Image.LANCZOS

# Fájlnevek és a hozzájuk tartozó ablak-címek
IMAGE_SPECS = (
    ("Pressure_coefficient.png", "Nyomás tényező (Cp)"),
    ("Total_Pressure_coefficient.png", "Össznyomás tényező"),
    ("Velocity_coefficient.png", "Sebesség"),
    ("Turbulence_Intensity.png", "Turbulencia Intenzitás"),
)

ZOOM_STEP = 1.2
MIN_SCALE_FACTOR = 0.05
MAX_SCALE_FACTOR = 40.0

class LinkedQuadView:
    def __init__(self, folder: Path, root: tk.Tk) -> None:
        self.root = root
        self.root.title(f"CFD Eredmények - {folder.name}")
        self.root.configure(bg="#111111")
        self.root.minsize(800, 500)

        # Képek betöltése (hibatűrő módon)
        self.images = []
        for name, title in IMAGE_SPECS:
            path = folder / name
            if path.is_file():
                self.images.append((title, Image.open(path).convert("RGB")))
            else:
                self.images.append((title, None))

        valid_images = [img for _, img in self.images if img is not None]
        if not valid_images:
            raise FileNotFoundError("Egyetlen megadott PNG kép sem található a kiválasztott mappában!")

        self.img_w, self.img_h = valid_images[0].size

        for i in range(len(self.images)):
            title, img = self.images[i]
            if img is not None and img.size != (self.img_w, self.img_h):
                self.images[i] = (title, img.resize((self.img_w, self.img_h), RESAMPLE_HQ))

        self.scale = 1.0
        self.tx = 0.0
        self.ty = 0.0
        self._fitted = False
        self._dragging = False
        self._last_x = 0
        self._last_y = 0
        self._hq = True

        hint = tk.Label(
            self.root,
            text="Görgő: Nagyítás  ·  Húzás: Mozgatás  ·  Dupla katt: Visszaállítás  ·  Esc/Q: Kilépés",
            fg="#dddddd",
            bg="#111111",
            font=("Segoe UI", 9),
        )
        hint.pack(side=tk.BOTTOM, fill=tk.X, pady=2)

        grid = tk.Frame(self.root, bg="#111111")
        grid.pack(fill=tk.BOTH, expand=True)
        for r in range(2):
            grid.rowconfigure(r, weight=1)
            grid.columnconfigure(r, weight=1)

        self.panes: list[dict] = []
        positions = ((0, 0), (0, 1), (1, 0), (1, 1))
        
        for (row, col), (title, image) in zip(positions, self.images):
            pane = tk.Frame(grid, bg="#111111", highlightthickness=1, highlightbackground="#333333")
            pane.grid(row=row, column=col, sticky="nsew", padx=1, pady=1)
            pane.rowconfigure(1, weight=1)
            pane.columnconfigure(0, weight=1)

            tk.Label(
                pane,
                text=title,
                fg="#ffffff",
                bg="#1a1a1a",
                font=("Segoe UI", 11, "bold"),
            ).grid(row=0, column=0, sticky="ew")

            canvas = tk.Canvas(pane, bg="#000000", highlightthickness=0, cursor="fleur")
            canvas.grid(row=1, column=0, sticky="nsew")

            self.panes.append({"canvas": canvas, "image": image, "photo": None, "item": None})
            
            canvas.bind("<Configure>", self._on_configure)
            canvas.bind("<MouseWheel>", self._on_wheel)
            canvas.bind("<Button-4>", self._on_wheel)
            canvas.bind("<Button-5>", self._on_wheel)
            canvas.bind("<ButtonPress-1>", self._on_press)
            canvas.bind("<B1-Motion>", self._on_drag)
            canvas.bind("<ButtonRelease-1>", self._on_release)
            canvas.bind("<Double-Button-1>", self._on_reset)

        self.root.bind("<Escape>", lambda _e: self.root.destroy())
        self.root.bind("q", lambda _e: self.root.destroy())
        self.root.bind("Q", lambda _e: self.root.destroy())
        self.root.bind("<Home>", self._on_reset)

        self.root.after(0, self._maximize)
        # BIZTOSÍTÉK: 200 ms után kényszerítjük a képek beigazítását, amikor már biztosan megnőtt az ablak
        self.root.after(200, self._on_reset)

    def _maximize(self) -> None:
        try:
            self.root.state("zoomed")
        except tk.TclError:
            self.root.attributes("-fullscreen", True)

    def _on_configure(self, _event: tk.Event) -> None:
        canvas = self._ref_canvas()
        if canvas.winfo_width() < 50 or canvas.winfo_height() < 50:
            return 
            
        if not self._fitted:
            self._fit()
            self._fitted = True
        self._redraw()

    def _ref_canvas(self) -> tk.Canvas:
        return self.panes[0]["canvas"]

    def _fit(self) -> None:
        canvas = self._ref_canvas()
        cw = max(canvas.winfo_width(), 1)
        ch = max(canvas.winfo_height(), 1)
        self.scale = min(cw / self.img_w, ch / self.img_h)
        self.tx = (cw - self.img_w * self.scale) / 2
        self.ty = (ch - self.img_h * self.scale) / 2
        self._hq = True

    def _on_reset(self, _event: tk.Event | None = None) -> None:
        canvas = self._ref_canvas()
        if canvas.winfo_width() > 50:
            self._fit()
            self._redraw()

    def _on_wheel(self, event: tk.Event) -> None:
        if event.delta:
            zoom_in = event.delta > 0
        else:
            zoom_in = getattr(event, "num", 0) == 4
        factor = ZOOM_STEP if zoom_in else 1.0 / ZOOM_STEP

        fit_scale = min(
            max(self._ref_canvas().winfo_width(), 1) / self.img_w,
            max(self._ref_canvas().winfo_height(), 1) / self.img_h,
        )
        new_scale = max(fit_scale * MIN_SCALE_FACTOR, min(fit_scale * MAX_SCALE_FACTOR, self.scale * factor))
        if abs(new_scale - self.scale) < 1e-12:
            return

        ix = (event.x - self.tx) / self.scale
        iy = (event.y - self.ty) / self.scale
        self.scale = new_scale
        self.tx = event.x - ix * self.scale
        self.ty = event.y - iy * self.scale
        self._hq = False
        self._redraw()
        self.root.after_idle(self._redraw_hq)

    def _on_press(self, event: tk.Event) -> None:
        self._dragging = True
        self._last_x = event.x
        self._last_y = event.y
        self._hq = False

    def _on_drag(self, event: tk.Event) -> None:
        if not self._dragging:
            return
        self.tx += event.x - self._last_x
        self.ty += event.y - self._last_y
        self._last_x = event.x
        self._last_y = event.y
        self._redraw()

    def _on_release(self, _event: tk.Event) -> None:
        self._dragging = False
        self._hq = True
        self._redraw()

    def _redraw_hq(self) -> None:
        if self._dragging:
            return
        self._hq = True
        self._redraw()

    def _redraw(self) -> None:
        resample = RESAMPLE_HQ if self._hq else RESAMPLE_FAST
        for pane in self.panes:
            self._draw_pane(pane, resample)

    def _draw_pane(self, pane: dict, resample) -> None:
        canvas: tk.Canvas = pane["canvas"]
        image = pane["image"]
        
        cw = canvas.winfo_width()
        ch = canvas.winfo_height()
        
        if cw < 2 or ch < 2:
            return

        if image is None:
            canvas.delete("img")
            pane["photo"] = None
            canvas.create_text(cw/2, ch/2, text="Kép nem található", fill="#ff4444", font=("Segoe UI", 14, "bold"), tags="img")
            return

        x0 = max(0, int((-self.tx) / self.scale))
        y0 = max(0, int((-self.ty) / self.scale))
        x1 = min(self.img_w, int((-self.tx + cw) / self.scale) + 2)
        y1 = min(self.img_h, int((-self.ty + ch) / self.scale) + 2)
        
        if x1 <= x0 or y1 <= y0:
            canvas.delete("img")
            pane["photo"] = None
            return

        crop = image.crop((x0, y0, x1, y1))
        dest_w = max(1, int(round((x1 - x0) * self.scale)))
        dest_h = max(1, int(round((y1 - y0) * self.scale)))
        shown = crop.resize((dest_w, dest_h), resample)
        photo = ImageTk.PhotoImage(shown)
        pane["photo"] = photo

        px = self.tx + x0 * self.scale
        py = self.ty + y0 * self.scale
        item = pane.get("item")
        if item is None:
            pane["item"] = canvas.create_image(px, py, anchor="nw", image=photo, tags="img")
        else:
            canvas.coords(item, px, py)
            canvas.itemconfig(item, image=photo)

    def run(self) -> None:
        self.root.mainloop()

def main() -> int:
    root = tk.Tk()
    root.withdraw()

    # AZONNALI MAPPABEKÉRÉS
    folder_str = filedialog.askdirectory(title="Válaszd ki az iteráció mappáját (pl. Results)!")
    
    # Ha a felhasználó rányom a 'Mégse' gombra, kilép a program
    if not folder_str:
        print("Mappaválasztás megszakítva. Kilépés...")
        return 0
        
    folder = Path(folder_str)

    try:
        view = LinkedQuadView(folder, root)
        root.deiconify() 
        view.run()
    except Exception as exc:
        messagebox.showerror("Hiba történt", str(exc))
        return 1
    return 0

if __name__ == "__main__":
    sys.exit(main())