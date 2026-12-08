Hi, this is my 611 Data Science Project: Pitch Trends of MLB Pitcher Justin Verlander

In this project, I analyze MLB player Justin Verlander's pitch data from September 2025. Specifically, I analyze general pitch trends and examine sequences 

This is a Dockerized project. You can start this project on mac or linux machine. These instructions are intended for a legacy Mac, please make any adjustments necessary to run on your local machine. 

1. First, open the Terminal application and Docker Desktop. If you are using Windows, please download Git Bash. 

2. The next step is to clone the GitHub repository by running the following code.

```
git clone https://github.com/bradleybowen/bios611.git
cd 611project
bash start.sh
```
This will build the Docker container and install all specified R packages.

3. Once you have successfully run start.sh file, then open your browser and navigate to https://localhost:8787. This should open an RStudio window. 

4. When prompted for a username and password, type the username: `rstudio` and the password: `rstudio`. 

5. Next, set the working directory as work. In the RStudio Console, type:
```
setwd("~/work")
```
This will set the correct working directory. You can check to ensure you are in the correct directory by running `getwd()`. 

6. Next, in RStudio, navigate to the Terminal tab (beside of the Console tab) and type:
```
make Final_Report.html
```
Note: To clean the repository, type `make` into the Terminal, then type `make Final_Report.html`.

This will render the final report. In the files tab in RStudio, open the file `Final_Report.html` that was generated. This has the final report and text for the analysis. 

For any questions, please email bbowen07@unc.edu. 