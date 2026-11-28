cd $PROJ_ROOT
git status
git add formality/scripts/ formality/reports/ pt/scripts/ pt/reports/
git commit -m "Lab 4: Formality equivalence check and PrimeTime STA"
git push
git tag -a lab04 -m "Lab 4 / Project Steps 3 and 5 submission"
git push origin lab04
