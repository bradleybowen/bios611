
### Pitch Trends of MLB Pitcher Justin Verlander
### Bradley Bowen

Hi, this is my 611 Data Science Project!

## Project Goals/Summary:
In this project, I examine trends of Justin Verlander's pitch selection and pitch sequencing during September 2025 MLB season. The focus of this project is strikeouts and whether similar pitch sequences emerge in these specific at bats. For the methods, I developed a character string to encode information about the pitch sequence. Sequences include thepitch type (Fastball, curveball, etc.), horizontal location (inside, outside), and vertical location (high, low, etc.). The strings were compared using t-SNE and visualized to identify groupings.

## Dataset:

The dataset includes MLB pitch-by-pitch data from the September 2025 season. The data was obtained throuhg the baseballR package, which includes data from Baseball Savant, Baseball Reference, and FanGraphs. The full 2025 dataset included 111,477 pitches from September 2025, but was reduced to 480 pitches for the five games that Verlander pitched in (9/6/25, 9/12/25, 9/17/25, 9/22/25, 9/29/25).


## Instructions to access the final report:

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
Note: To clean the repository, type `make` into the Terminal and run it. Following, then type `make Final_Report.html`.

This will render the final report. In the files tab in RStudio, open the file `Final_Report.html` that was generated. This has the final report and text for the analysis. 

## Additional Information:
For any questions, please email bbowen07@unc.edu. 