# On your laptop. You already made ~/.ssh/id_ed25519 for the server login,
# so just print it and add it as a SECOND SSH key on GitHub.
cat ~/.ssh/id_ed25519.pub
ssh -T git@github.com

# Clone the same repository on your laptop
mkdir -p ~/ee552 && cd ~/ee552
git clone git@github.com:<your-github-username>/ee552-eXXyyy.git
