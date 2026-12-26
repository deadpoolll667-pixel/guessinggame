README.md: guessinggame.sh
	echo "# Jeu de devinettes de fichiers (guessinggame.sh)" > README.md
	echo "" >> README.md
	echo "- Date et heure de génération : $$(date '+%Y-%m-%d %H:%M:%S')" >> README.md
	echo "- Nombre de lignes de code dans guessinggame.sh : $$(wc -l < guessinggame.sh)" >> README.md

clean:
	rm -f README.md
