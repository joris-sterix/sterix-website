# GitHub Setup Instructions

Since Git is not installed on your system yet, please follow these steps to get everything set up automatically.

## Step 1: Install Git and GitHub CLI
Open your terminal and run:
`sudo apt update && sudo apt install git gh -y`

## Step 2: Authenticate with GitHub
Run the following command and follow the prompts (select GitHub.com, HTTPS, "Login with a web browser"):
`gh auth login`

## Step 3: Initialize and Push Your Code
Once logged in, run these commands inside your project folder (`~/Documents/AI Agency/Website/sterix-website`):

1.  **Initialize Git:**
    `git init`
    `git add .`
    `git commit -m "Initial commit of sterix website"`

2.  **Create Repo & Push (All in one command):**
    `gh repo create sterix-website --public --source=. --remote=origin --push`

## Step 4: Connect to Netlify
1.  Go to your [Netlify Dashboard](https://app.netlify.com/).
2.  Click **"Add new site"** -> **"Import an existing project"**.
3.  Select **GitHub**.
4.  Authorize Netlify to access your GitHub account.
5.  Select the `sterix-website` repository you just created.
6.  Click **Deploy Site**.

Now, every time you run `git push`, your site will update automatically!
