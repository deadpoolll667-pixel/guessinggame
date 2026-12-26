#!/usr/bin/env bash

function count_files {
    local count
    count=$(ls -1 | wc -l)
    echo "$count"
}

target=$(count_files)
guess=-1

echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while [[ "$guess" -ne "$target" ]]; do
    read -r -p "Entrez votre estimation : " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Veuillez entrer un nombre entier valide."
    elif [[ "$guess" -lt "$target" ]]; then
        echo "Votre estimation est trop basse. Essayez encore."
    elif [[ "$guess" -gt "$target" ]]; then
        echo "Votre estimation est trop haute. Essayez encore."
    fi
done

echo "Félicitations ! Vous avez deviné le bon nombre de fichiers ($target)."
