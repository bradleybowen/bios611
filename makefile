PHONY: clean

clean:
	rm -f data/pitcher_verlander.csv
	rm -f figures/visualization1.png
	rm -f figures/visualization2.png
	rm -f figures/visualization3.png
	rm -f figures/visualization4.png


data/pitcher_verlander.csv: \
	justin_verlander.R \
	data/pitcher_verlander.csv \
	Rscript visualization1.R

figures/visualization1.png: \
	visualization1.R \
	data/pitcher_verlander.csv \
	Rscript visualization1.R


figures/visualization2.png: \
	visualization2.R \
	data/pitcher_verlander.csv \
	Rscript visualization2.R


figures/visualization3.png: \
	visualization3.R \
	data/pitcher_verlander.csv \
	Rscript visualization3.R


figures/visualization4.png: \
	visualization4.R \
	data/pitcher_verlander.csv \
	Rscript visualization4.R