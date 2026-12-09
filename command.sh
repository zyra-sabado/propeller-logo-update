
#!/bin/bash

# REPO_URL https://github.com/zyra-sabado/propeller-logo-update

# STEP 1 - Create React App
npx.cmd create-react-app propeller-logo-update
cd propeller-logo-update

# STEP 2 - Initialize Git and create GitHub repository
git init
git branch -M master
git config --global user.name "Zyra Sabado"
git config --global user.email "YOUR_GITHUB_EMAIL"
git add .
git commit -m "Initial React application setup"

gh auth login
gh repo create propeller-logo-update --public --source=. --remote=origin --push

# STEP 3 - Switch branch
git switch -c update_logo

# STEP 4 - Download and replace logo
curl.exe -L "https://cdn-ikponof.nitrocdn.com/vGqfYAGlOLDkYkJqZhYIYKEsibdbZnkc/assets/images/optimized/rev-f684a87/www.propelleraero.com/wp-content/uploads/2023/05/footer-logo.svg" -o "src\propeller-logo.svg"

# STEP 5 - Update website link
# Updated in src/App.js:
# https://www.propelleraero.com/dirtmate/

# STEP 6 - Commit and push changes
git add src/App.js src/App.css src/propeller-logo.svg
git commit -m "Update Propeller Aero logo and link"
git push -u origin update_logo

# STEP 7 - Create Pull Request
gh pr create --base master --head update_logo --title "Update Propeller Aero logo and link" --body "Replaced the default React logo with the Propeller Aero logo and updated the hyperlink to the DirtMate website."

# STEP 8 - Merge Pull Request
gh pr merge 1 --merge
gh pr view 1
