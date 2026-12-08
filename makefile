SHELL := /bin/bash -l

PHONY: clean

clean:
	rm -f data/pitcher_verlander.csv
	rm -f figures/visualization1.png
	rm -f figures/visualization2.png
	rm -f figures/visualization3.png
	rm -f figures/visualization4.png
	rm -f figures/visualization5.png
	rm -f Final_Report.html



data/pitcher_verlander.csv: \
	justin_verlander.R \
	data/sep2025_statcast.csv
	Rscript justin_verlander.R

figures/visualization1.png: \
	visualization1.R \
	data/pitcher_verlander.csv
	Rscript visualization1.R


figures/visualization2.png: \
	visualization2.R \
	data/pitcher_verlander.csv
	Rscript visualization2.R


figures/visualization3.png: \
	visualization3.R \
	data/pitcher_verlander.csv
	Rscript visualization3.R


figures/visualization4.png: \
	visualization4.R \
	data/pitcher_verlander.csv
	Rscript visualization4.R
	
figures/visualization5.png: \
	tsneanddistance.R \
	data/pitcher_verlander.csv
	Rscript tsneanddistance.R
	
	
Final_Report.html: Final_Report.rmd \
	figures/visualization1.png \
	figures/visualization2.png \
	figures/visualization3.png \
	figures/visualization4.png \
	figures/visualization5.png
	R -e "rmarkdown::render('Final_Report.rmd',output_format = 'html_document')"