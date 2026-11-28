cd $PROJ_ROOT
git status
git add constraints/ dc/scripts/ dc/reports/ netlists/
git commit -m "Lab 3: constraints, synthesis scripts, reports and netlists"
git push
git tag -a lab03 -m "Lab 3 / Project Steps 2 and 4 submission"
git push origin lab03
