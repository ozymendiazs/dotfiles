#!/bin/bash

# 1. "grep Active" : On ne garde que la ligne qui contient "Active"
# 2. "awk" : On prend le dernier mot de cette ligne
# 3. "tr" : On met en minuscule pour comparer facilement
PROFILE=$(asusctl profile get | grep "Active" | awk '{print $NF}' | tr '[:upper:]' '[:lower:]')

# Vérification stricte du mot trouvé
if [[ "$PROFILE" == *"quiet"* ]]; then
    echo "🍃"
elif [[ "$PROFILE" == *"balanced"* ]]; then
    echo "🌀"
elif [[ "$PROFILE" == *"performance"* ]]; then
    echo "🔥"
else
    # Si ça rate, affiche ce qu'il a trouvé pour qu'on comprenne
    echo "❓ $PROFILE"
fi
