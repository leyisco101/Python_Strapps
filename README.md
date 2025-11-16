                      Python Project Environment Bootstrapper

This project contains a Bash automation script (setup.sh) used to quickly set up a standardized Python development environment for new engineers at Beejan Technology.  
It eliminates the need for manual setup by automating the creation of a virtual environment, upgrading pip, generating a .gitignore file, and installing essential Python packages.  

                            What the Script Does

The setup.sh script performs the complete environment setup automatically. It includes:

 1. Virtual Environment Automation
- Checks if a .venv folder already exists.
- If it exists → activates it.
- If it doesn't → creates a new virtual environment and activates it.

 2. pip Upgrade
- I ensured that the latest version of pip is installed in the virtual environment.

 3. Auto-Generate .gitignore
- Creates a .gitignore file with standard Python ignore rules.
- If .gitignore already exists, the script prints a warning and skips it.

 4. Install Python Packages
Automatically installs:
- pandas
- requests

 5. Colorful Feedback Messages
Displays:
- [INFO] in blue  
- [SUCCESS] in green  
- [WARNING] in yellow  
- [ERROR] in red  

This makes the output easy to read and understand.

 6. Logging
Every action performed by the script is saved to a file called:
setup.log

7. Error Handling
The script stops immediately if any command fails, ensuring safe and predictable behavior.


             Challenges faced and Lesson learnt

1. Missing python3-venv Package
On Ubuntu, the virtual environment failed to create until i installed another python environment

2. Writing Colorful Output in Bash, I learned how to use ANSI escape codes

3. Error Handling with set -e
Using set -e ensures the script stops immediately if anything goes wrong, making it safer.

4. Writing Log Files
A logging function was implemented to send messages both to the terminal and setup.log.



