cd $PROJ_ROOT
git status
git add icc2/scripts/ icc2/reports/ icc2/outputs/
git commit -m "Lab 6: CTS, routing, fillers and final layout outputs"
git push
git tag -a lab06 -m "Lab 6 / Project Step 6 submission"
git push origin lab06
