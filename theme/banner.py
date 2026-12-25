#!/usr/bin/env python3
"""3-line block-letter banner generator for the Sakibin Termux Theme.

Usage: python3 banner.py "Your Name"
Prints the name as 3 lines of block letters (A-Z, 0-9, space, - _ .).
Unknown characters are rendered as spaces.
"""

import sys

GLYPHS = {
    "A": ["╔═╗", "╠═╣", "╩ ╩"],
    "B": ["╔╗ ", "╠╩╗", "╚═╝"],
    "C": ["╔═╗", "║  ", "╚═╝"],
    "D": ["╔╦╗", " ║║", "═╩╝"],
    "E": ["╔═╗", "╠═ ", "╚═╝"],
    "F": ["╔═╗", "╠═ ", "╩  "],
    "G": ["╔═╗", "║ ╦", "╚═╝"],
    "H": ["╦ ╦", "╠═╣", "╩ ╩"],
    "I": ["╦", "║", "╩"],
    "J": ["  ╦", "  ║", "╚═╝"],
    "K": ["╦╔═", "╠╩╗", "╩ ╩"],
    "L": ["╦  ", "║  ", "╚═╝"],
    "M": ["╔╦╗", "║║║", "╩ ╩"],
    "N": ["╔╗╔", "║║║", "╝╚╝"],
    "O": ["╔═╗", "║ ║", "╚═╝"],
    "P": ["╔═╗", "╠═╝", "╩  "],
    "Q": ["╔═╗", "║ ║", "╚╬╝"],
    "R": ["╔═╗", "╠╦╝", "╩╚═"],
    "S": ["╔═╗", "╚═╗", "╚═╝"],
    "T": ["╔╦╗", " ║ ", " ╩ "],
    "U": ["╦ ╦", "║ ║", "╚═╝"],
    "V": ["╦ ╦", "╚╦╝", " ╩ "],
    "W": ["╦ ╦", "║║║", "╚╩╝"],
    "X": ["╦ ╦", "╔╬╝", "╩ ╩"],
    "Y": ["╦ ╦", "╚╦╝", " ╩ "],
    "Z": ["╔═╗", "╔═╝", "╚═╝"],
    "0": ["╔═╗", "║║║", "╚═╝"],
    "1": [" ╦", " ║", " ╩"],
    "2": ["╔═╗", "╔═╝", "╚═╝"],
    "3": ["╔═╗", " ═╣", "╚═╝"],
    "4": ["╦ ╦", "╚═╣", "  ╩"],
    "5": ["╔═╗", "╚═╗", "╚═╝"],
    "6": ["╔═╗", "╠═╗", "╚═╝"],
    "7": ["╔═╗", "  ║", "  ╩"],
    "8": ["╔═╗", "╠═╣", "╚═╝"],
    "9": ["╔═╗", "╚═╣", "╚═╝"],
    " ": ["   ", "   ", "   "],
    "-": ["   ", "═══", "   "],
    "_": ["   ", "   ", "═══"],
    ".": [" ", " ", "▪"],
}


def banner(name):
    """Return the name rendered as 3 lines of block letters."""
    rows = ["", "", ""]
    for ch in name.upper():
        glyph = GLYPHS.get(ch, GLYPHS[" "])
        for i in range(3):
            rows[i] += glyph[i] + " "
    return [row.rstrip() for row in rows]


if __name__ == "__main__":
    text = " ".join(sys.argv[1:]) or "SAKIBIN"
    for line in banner(text):
        print(line)
