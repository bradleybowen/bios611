Hi, this is my 611 Data Science Project: Analysis of Pitch Trends of Major League Baseball Pither Justin Verlander

In this project, I analyze MLB player Justin Verlander's pitch data from September 2025. Specifically, I analyze general pitch trends and examine sequences 

This is a Dockerized project. You can start this project on mac or linux machine. These instructions are intended for a legacy Mac, please make any adjustments necessary to run on your local machine. 

First, open the Terminal application. If you are using Windows, please download Git Bash. 

1. The first step is to clone the GitHub repository by running the following code.

```
git clone <this project>
cd <this project>
bash.start.sh
```
2. Once you have successfully run start.sh file, then open your browser and navigate to https://localhost:8787. This should open an Rstudio window. 

3. When prompted for a username and password, type the username: rstudio and the password: rstudio. 

4. Next, set the working directory as work. In RStudio, in the Console, type:
```
setwd("~/work")
```
This will set the correct working directory. 

4. Next, in RStudio, go into the Terminal tab (beside of the Console tab) and type:
```
make Final_Report.html
```
This will render the final report. In the files tab, open the file Final_Report.html. This has the final report and text for the analysis. 

For any questions, please email bbowen07@unc.edu. 