cd $PROJ_ROOT
git status
git add power/ scripts/collect_final.sh final/<design>/ docs/
git commit -m "Lab 7: post-route STA, power analysis and final package"
git push
git tag -a lab07 -m "Lab 7 / Project Steps 7 and 8"
git tag -a v1.0 -m "EE552 project: final tape-out package"
git push origin lab07 v1.0
