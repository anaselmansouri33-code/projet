all: README.md

README.md: guessinggame.sh
	echo	"# Projet Guessing Game" > README.md
	echo	-e "\n*Date et heure* : $$(date)" >> README.md
	echo	-e "\n*Nombre de lignes* : $$(wc -l < guessinggame.sh)" >> README.md
