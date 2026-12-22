import json
import tkinter as tk
from functools import partial
from pathlib import Path

from PIL import Image, ImageTk

from clips_engine import ClipsEngine

BASE_DIR = Path(__file__).parent
NAVY = "#102C40"
BACKGROUND = "#F2F7F7"
TEAL = "#006D65"
MINT = "#BDF5DD"


def create_button(parent, text, command, bg="white", fg=NAVY, hover=MINT):
    button = tk.Button(
        parent,
        text=text,
        command=command,
        font=("Segoe UI", 11, "bold"),
        bg=bg,
        fg=fg,
        activebackground=hover,
        activeforeground=fg,
        takefocus=True,
        highlightthickness=2,
        highlightcolor=TEAL,
        highlightbackground="#D5E6E4",
        relief="flat",
        borderwidth=0,
        cursor="hand2",
        padx="10p",
        pady="8p",
    )
    button.bind("<Enter>", lambda event: button.configure(bg=hover))
    button.bind("<Leave>", lambda event: button.configure(bg=bg))
    button.bind("<Return>", lambda event: button.invoke())
    return button


class App:
    def __init__(self, root):
        self.engine = ClipsEngine()
        self.strings = json.loads(
            (BASE_DIR / "strings.json").read_text(encoding="utf-8")
        )

        root.title(self.strings["tytul"])
        root.resizable(False, False)
        root.configure(bg=BACKGROUND)
        self.create_header(root)

        panel = tk.Frame(root, bg=BACKGROUND, width="490p", height="270p")
        panel.pack()
        self.content = tk.Frame(panel, bg=BACKGROUND)
        self.content.place(relx=0.5, rely=0.5, relwidth=0.91, anchor="center")

        root.bind("<KeyPress>", self.select_by_number)
        self.start()

    def create_header(self, root):
        header = tk.Frame(root, bg=NAVY, padx="20p", pady="12p")
        header.pack(fill="x")
        tk.Label(
            header,
            text=self.strings["tytul"],
            fg="white",
            bg=NAVY,
            font=("Segoe UI", 13, "bold"),
        ).pack()

        with Image.open(BASE_DIR / "bg.jpg") as image:
            width = root.winfo_pixels("490p")
            image.thumbnail((width, width), Image.Resampling.LANCZOS)
            self.image = ImageTk.PhotoImage(image)
        tk.Label(root, image=self.image, bd=0, bg=BACKGROUND).pack(fill="x")

    def start(self):
        self.question_number = 1
        self.engine.start()
        self.refresh()

    def choose(self, feature, value):
        self.engine.answer(feature, value)
        self.question_number += 1
        self.refresh()

    def refresh(self):
        self.buttons = []
        for widget in self.content.winfo_children():
            widget.destroy()

        result = self.engine.get_result()
        if result is None:
            self.show_question()
        else:
            self.show_result(result)

    def label(self, text, size, color, spacing):
        tk.Label(
            self.content,
            text=text,
            fg=color,
            bg=BACKGROUND,
            font=("Segoe UI", size, "bold"),
            wraplength="426p",
        ).pack(pady=(0, spacing))

    def show_question(self):
        feature, *options = self.engine.get_question()
        texts = self.strings[feature]
        self.label(f"PYTANIE  {self.question_number:02}", 10, TEAL, "3p")
        self.label(texts["pytanie"], 19, NAVY, "8p")

        grid = tk.Frame(self.content, bg=BACKGROUND)
        grid.pack(fill="x")
        columns = 2 if len(options) > 4 else 1
        for column in range(columns):
            grid.columnconfigure(column, weight=1, uniform="options")

        last_row = (len(options) - 1) // columns
        for index, option in enumerate(options):
            text = f"{index + 1}. {texts[option]}"
            button = create_button(grid, text, partial(self.choose, feature, option))
            button.configure(
                anchor="w",
                justify="left",
                wraplength="184p" if columns == 2 else "400p",
            )
            row, column = divmod(index, columns)
            button.grid(
                row=row,
                column=column,
                sticky="nsew",
                padx="4p",
                pady=("4p", 0 if row == last_row else "4p"),
            )
            self.buttons.append(button)

        self.bind_arrows(columns)
        self.buttons[0].focus_set()

    def bind_arrows(self, columns):
        for index, button in enumerate(self.buttons):
            targets = {"Up": index - columns, "Down": index + columns}
            if columns == 2:
                if index % 2 == 0:
                    targets["Right"] = index + 1
                else:
                    targets["Left"] = index - 1

            for key, target in targets.items():
                if 0 <= target < len(self.buttons):
                    neighbor = self.buttons[target]
                    button.bind(f"<{key}>", lambda event, b=neighbor: b.focus_set())

    def select_by_number(self, event):
        if event.char and event.char in "123456789":
            number = int(event.char)
            if number <= len(self.buttons):
                self.buttons[number - 1].invoke()

    def show_result(self, result):
        self.label("TWÓJ WYNIK", 10, TEAL, "6p")
        self.label(result["gatunek"], 25, NAVY, "12p")
        tk.Label(
            self.content,
            text="Gen  -  " + result["gen"],
            bg=MINT,
            fg=NAVY,
            font=("Segoe UI", 12, "bold"),
            padx="15p",
            pady="7p",
        ).pack(pady=(0, "16p"))

        if result["uwaga"]:
            self.label(result["uwaga"], 11, NAVY, "14p")

        restart = create_button(
            self.content, "Spróbuj ponownie", self.start, TEAL, "white", "#005550"
        )
        restart.pack()
        restart.focus_set()


if __name__ == "__main__":
    root = tk.Tk()
    App(root)
    root.mainloop()
