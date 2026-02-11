#!/bin/bash
set -e

echo "--- Setting up Git and GitHub ---"

# 1. Install Git and GitHub CLI
echo "Installing Git and GitHub CLI..."
if ! command -v git &> /dev/null || ! command -v gh &> /dev/null; then
    echo "You will be prompted for your sudo password to install packages."
    sudo apt update && sudo apt install git gh -y
else
    echo "Gi and GitHub CLI are already installed."
fi

# 2. Configure Git User
echo "Configuring Git..."
CURRENT_NAME=$(git config --global user.name || true)
if [ -z "$CURRENT_NAME" ]; then
    read -p "Enter your Name (for Git commits): " git_name
    git config --global user.name "$git_name"
else
    echo "Git user.name is already set to '$CURRENT_NAME'"
fi

CURRENT_EMAIL=$(git config --global user.email || true)
if [ -z "$CURRENT_EMAIL" ]; then
    read -p "Enter your Email (for Git commits): " git_email
    git config --global user.email "$git_email"
else
    echo "Git user.email is already set to '$CURRENT_EMAIL'"
fi

# 3. Authenticate with GitHub
echo "Authenticating with GitHub..."
mkdir -p ~/.config/gh
if ! gh auth status &> /dev/null; then
    echo "Please follow the prompts to log in to GitHub."
    gh auth login
else
    echo "Already logged in to GitHub."
fi

# 4. Initialize and Push
echo "Initializing repository..."
if [ ! -d ".git" ]; then
    git init
    # Create a default .gitignore if it doesn't exist
    if [ ! -f .gitignore ]; then
        echo "node_modules/" > .gitignore
        echo ".DS_Store" >> .gitignore
        echo ".env" >> .gitignore
    fi
    git add .
    git commit -m "Initial commit of sterix-website"
else
    echo "Git repository already initialized."
fi

# 5. Create GitHub Repo
echo "Creating GitHub repository..."
if ! git remote | grep -q origin; then
    # Create repo 'sterix-website' publicly and push source
    gh repo create sterix-website --public --source=. --remote=origin --push
    echo "Repository created and code pushed!"
else
    echo "Remote 'origin' already exists. Skipping repo creation."
fi

echo "--- Setup Complete! ---"
echo "Next step: Go to Netlify -> Add New Site -> Import from GitHub -> Select 'sterix-website'."
