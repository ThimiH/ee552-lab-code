# Where am I? What is in my home directory (including hidden files)?
pwd
ls -la ~

# Make a nested folder and move into it
mkdir -p ~/scratch/test
cd ~/scratch/test

# Create, print, copy and rename a file
echo "hello vlsi" > hello.txt
cat hello.txt
cp hello.txt copy.txt
mv copy.txt renamed.txt
ls -l

# Search inside files
grep -n "vlsi" *.txt

# Go home and delete the test folder
cd ~
rm -r ~/scratch

# Disk space: how much I use, and how much is left
du -sh ~
df -h ~
