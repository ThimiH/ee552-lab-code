# What changed, and exactly how?
git status
git diff

# Stage the files you want to save, then commit them
git add README.md scripts/env.sh
git commit -m "Lab 1: fill README and add environment script"

# Upload to GitHub and look at the history
git push
git log --oneline --graph -5
