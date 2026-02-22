#!/bin/bash
# On récupère la valeur actuelle
CURRENT=$(brightnessctl --device='asus::kbd_backlight' get)

# On calcule la prochaine valeur (Modulo 4 pour faire 0->1->2->3->0)
NEXT=$(( (CURRENT + 1) % 4 ))

# On applique
brightnessctl --device='asus::kbd_backlight' set $NEXT
