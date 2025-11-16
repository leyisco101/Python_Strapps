#!/bin/bash

# Color Codes
ERROR="\e[31m"
SUCCESS="\e[32m"
WARNING="\e[33m"

INFO="\e[34m"
RESET="\e[0m"

LOG_FILE="setup.log"

# Make script stop on any error
set -e

log() {
    echo -e "$(date +"%Y-%m-%d %H:%M:%S") - $1" >> "$LOG_FILE"
}




# 1. Create or Activate Virtual Environment

create_or_activate_venv() {
    if [ -d ".venv" ]; then
        echo -e "${INFO}.venv already exists. Activating it...${RESET}"
    else
        echo -e " ${INFO}Creating virtual environment  (.venv)...${RESET}"
        python -m venv .venv
        echo -e "${SUCCESS}Virtual environment created.${RESET}"
    fi

    # Activate venv
    source ./.venv/Scripts/activate
    echo "Virtual environment activated."
}


# 2. Upgrade pip

upgrade_pip() {
    echo -e "${INFO}Upgrading pip...${RESET}"
    python -m pip install --upgrade pip
    echo -e "${SUCCESS}pip upgraded successfully.${RESET}"
}


# 3. Create .gitignore if missing

create_gitignore() {
    if [ -f ".gitignore" ]; then
        echo -e "${WARNING}.gitignore already exists. Skipping creation.${RESET}"
    else
        echo -e "${INFO}Creating .gitignore file...${RESET}"
        cat <<EOF > .gitignore
# Python standard ignores
__pycache__/
*.pyc
*.pyo
*.pyd
*.env
.env
.venv/
build/
dist/
*.egg-info
EOF
        echo -e "${SUCCESS}.gitignore created."
    fi
}


# 4. Install essential Python packages

install_packages() {
    echo -e "${INFO}Installing required Python packages...${RESET}"
    pip install pandas requests
    echo -e "${SUCCESS}Packages installed.${RESET}"
}


# MAIN FUNCTION

main() {
    echo -e "${INFO}Starting project setup..."
    create_or_activate_venv
    upgrade_pip
    create_gitignore
    install_packages
    echo -e "${SUCCESS}Setup completed successfully!${RESET}"
}

main

