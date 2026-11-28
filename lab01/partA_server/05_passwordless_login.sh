# 1. Create a key pair on your laptop (press Enter to accept the defaults)
ssh-keygen -t ed25519 -C "eXXyyy-laptop"

# 2. Copy the PUBLIC key to the server (asks for your password once)
ssh-copy-id vlsilab

# 3. Log in - no password needed from now on
ssh vlsilab
