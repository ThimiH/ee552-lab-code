# On your laptop: copy the GDS file and open it in KLayout
sudo apt install -y klayout
mkdir -p ~/ee552/gds && cd ~/ee552/gds
scp vlsilab:~/ee552/ee552-eXXyyy/icc2/outputs/alu8/alu8_final.gds .
klayout alu8_final.gds
