cd $PROJ_ROOT
git status
git add rtl/ tb/ vcs/scripts/ vcs/reports/
git commit -m "Lab 2: RTL simulation, coverage and performance reports"
git push
git tag -a lab02 -m "Lab 2 / Project Step 1 submission"
git push origin lab02
