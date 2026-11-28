cd $PROJ_ROOT
git status
git add icc2/scripts/ icc2/reports/
git commit -m "Lab 5: floorplan, power plan and placement"
git push
git tag -a lab05 -m "Lab 5 submission"
git push origin lab05
