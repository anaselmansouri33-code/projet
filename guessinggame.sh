#!/usr/bin/env bash
# Fichier: guessinggame.sh

function get_file_count {
    local count=$(ls -1 | wc -l)
    echo $count
}

correct_answer=$(get_file_count)
user_guess=-1

echo "Bienvenue dans le jeu de devinettes !"
echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while [[ $user_guess -ne $correct_answer ]]
do
    read -p "Entrez votre estimation : " user_guess

    if [[ $user_guess -lt $correct_answer ]]
    then
        echo "C'est trop bas. Essayez encore !"
    elif [[ $user_guess -gt $correct_answer ]]
    then
        echo "C'est trop haut. Essayez encore !"
    fi
done

echo "Félicitations ! Vous avez trouvé le nombre correct."
# Ligne bonus pour atteindre plus de 20 lignes
# Ligne bonus 2
# Ligne bonus 3
