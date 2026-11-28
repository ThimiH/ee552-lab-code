# Copy a file FROM the server TO the current folder on your laptop
scp vlsilab:~/ee552/ee552-eXXyyy/README.md .

# Copy a file FROM your laptop TO your home folder on the server
scp my_notes.txt vlsilab:~/

# Without the ~/.ssh/config entry, give the port explicitly (capital -P)
scp -P 22651 eXXyyy@192.248.40.216:~/file.txt .

# Copy a whole folder (only changed files are transferred)
rsync -avz vlsilab:~/ee552/ee552-eXXyyy/docs/ ./docs/
