# 1. Create a key pair ON THE SERVER (press Enter for the defaults)
ssh-keygen -t ed25519 -C "eXXyyy@vlsilab"

# 2. Print the PUBLIC key and copy the whole line (starts with ssh-ed25519)
cat ~/.ssh/id_ed25519.pub
