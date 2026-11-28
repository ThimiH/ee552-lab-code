# Use the same e-mail address as your GitHub account
git config --global user.name  "Your Full Name"
git config --global user.email "you@example.com"

# Sensible defaults for this course
git config --global init.defaultBranch main
git config --global pull.rebase true
git config --global core.editor nano

# Check the settings
git config --global --list
