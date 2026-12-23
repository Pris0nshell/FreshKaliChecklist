#!/bin/bash
sudo rm -f /usr/share/keyrings/neo4j-archive-keyring.gpg
wget -q -O - https://debian.neo4j.com/neotechnology.gpg.key | sudo gpg --dearmor -o /usr/share/keyrings/neo4j-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/neo4j-archive-keyring.gpg] https://debian.neo4j.com stable 4.5" | sudo tee /etc/apt/sources.list.d/neo4j.list
sudo sh -c 'echo "xfwm4 --compositor=off --replace >/dev/null 2>&1 &" > /etc/profile.d/disable-compositing.sh'
pipx install --force git+https://github.com/Pris0nshell/impacket.git
echo "kali ALL=(ALL:ALL) NOPASSWD: ALL" | sudo tee /etc/sudoers.d/kali
gunzip /usr/share/wordlists/rockyou.txt.gz
sudo timedatectl set-timezone Africa/Johannesburg
mkdir /home/kali/Desktop/Tools/
chmod 777 /home/kali/Desktop/Tools/
cd /home/kali/Desktop/Tools/
curl -L -o nessus.deb \
"https://www.tenable.com/downloads/api/v2/pages/nessus/files/Nessus-latest-debian10_amd64.deb"
sudo dpkg -i nessus.deb
git clone https://github.com/Pris0nshell/airgeddon.git
git clone https://github.com/Pris0nshell/BloodhoundCustomQueries.git
wget https://github.com/SpecterOps/BloodHound-Legacy/releases/download/v4.3.1/BloodHound-linux-x64.zip
unzip BloodHound-linux-x64.zip
git clone https://github.com/Pris0nshell/adPEAS.git
git clone https://github.com/Pris0nshell/Kerbrute.git
cp /home/kali/Desktop/Tools/Kerbrute/kerbrute_linux_amd64 /usr/local/bin/kerbrute 
chmod +x /usr/local/bin/kerbrute
git clone https://github.com/Pris0nshell/PEASS.git
git clone https://github.com/Pris0nshell/PetitPotam.git
git clone https://github.com/Pris0nshell/GodPotato.git
cd GodPotato
wget https://github.com/BeichenDream/GodPotato/releases/download/V1.20/GodPotato-NET4.exe
cd ..
git clone https://github.com/Pris0nshell/WordlistGenerator.git
git clone https://github.com/danielmiessler/SecLists.git
mv /home/kali/Desktop/Tools/SecLists /usr/share/wordlists
git clone https://github.com/Pris0nshell/FTPAnonChecker.git
git clone https://github.com/Pris0nshell/SysInternals.git
git clone https://github.com/Pris0nshell/SMB_Killer.git
git clone https://github.com/dirkjanm/mitm6.git
git clone https://github.com/Pris0nshell/PowerSploit.git
git clone https://github.com/Pris0nshell/Inveigh.git
wget https://github.com/int0x33/nc.exe/raw/refs/heads/master/nc64.exe
git clone https://github.com/Pris0nshell/SQLAuthBypass.git
git clone https://github.com/Pris0nshell/Ligolo.git
cd Ligolo
tar -xvf ligolo-ng_proxy_0.8.3_linux_amd64.tar.gz
rm -rf LICENSE
unzip -o ligolo-ng_agent_0.8.3_windows_amd64.zip
rm -rf LICENSE
cd ..
wget https://github.com/r3motecontrol/Ghostpack-CompiledBinaries/raw/refs/heads/master/Rubeus.exe
wget https://github.com/ParrotSec/mimikatz/blob/master/x64/mimikatz.exe
wget https://github.com/itm4n/PrintSpoofer/releases/download/v1.0/PrintSpoofer64.exe
wget https://raw.githubusercontent.com/ivan-sincek/php-reverse-shell/refs/heads/master/src/reverse/php_reverse_shell.php
cd /home/kali/Desktop/Tools/BloodHound-linux-x64/
timeout 3 ./BloodHound --no-sandbox
cd ~/.local/bin
wget https://raw.githubusercontent.com/dirkjanm/PKINITtools/refs/heads/master/gettgtpkinit.py
chmod +x gettgtpkinit.py
wget https://raw.githubusercontent.com/dirkjanm/PKINITtools/refs/heads/master/getnthash.py
chmod +x getnthash.py
wget https://raw.githubusercontent.com/dirkjanm/PKINITtools/refs/heads/master/gets4uticket.py
chmod +x gets4uticket.py
wget https://raw.githubusercontent.com/ShutdownRepo/pywhisker/refs/heads/main/pywhisker/pywhisker.py
chmod +x pywhisker.py
wget https://raw.githubusercontent.com/ShutdownRepo/targetedKerberoast/refs/heads/main/targetedKerberoast.py
chmod +x targetedKerberoast.py
pipx install minidump minikerberos aiowinreg msldap winacl
sudo DEBIAN_FRONTEND=noninteractive apt update -y
sudo DEBIAN_FRONTEND=noninteractive apt upgrade -yq
sudo DEBIAN_FRONTEND=noninteractive apt autoremove -yq
sudo DEBIAN_FRONTEND=noninteractive apt install -y neo4j
sed -i 's/^#dbms.security.auth_enabled=false/dbms.security.auth_enabled=false/' /etc/neo4j/neo4j.conf
sudo mkdir -p /home/kali/.config/bloodhound
chmod 777 /home/kali/.config/bloodhound
sudo cp /home/kali/Desktop/Tools/BloodhoundCustomQueries/customqueries.json /home/kali/.config/bloodhound/customqueries.json
sudo apt install golang -y
git clone https://github.com/Pris0nshell/subfinder.git
chmod 777 /home/kali/Desktop/Tools/subfinder/
cd subfinder
unzip subfinder.zip
chmod 777 subfinder
rm -f /usr/bin/httpx
rm -f /bin/httpx
mv /home/kali/Desktop/Tools/subfinder/subfinder /usr/local/bin/
go install github.com/projectdiscovery/httpx/cmd/httpx@latest
export PATH=$PATH:$(go env GOPATH)/bin
sudo apt install golang -y
go install github.com/tomnomnom/httprobe@latest 
export PATH=$PATH:/root/go/bin
cd /home/kali/Desktop/Tools
wget https://github.com/michenriksen/aquatone/releases/download/v1.7.0/aquatone_linux_amd64_1.7.0.zip
unzip aquatone_linux_amd64_1.7.0.zip 
sudo mv aquatone /usr/local/bin/
updatedb
cd /home/kali
cd /home/kali
wget -O /home/kali/kali.png https://raw.githubusercontent.com/Pris0nshell/FreshKaliChecklist/main/kali.png
chown kali:kali /home/kali/kali.png
# Install uv
curl -LsSf https://astral.sh/uv/install.sh | sh
# Add uv to PATH for the rest of this script (no shell restart needed)
if [ -f "$HOME/.local/bin/env" ]; then
    . "$HOME/.local/bin/env"
else
    export PATH="$HOME/.local/bin:$PATH"
fi
uv --version

# Install bloodyAD fork (--force so re-running doesn't error)
uv tool install --force git+https://github.com/Pris0nshell/bloodyAD.git

# Put uv tools on PATH in future terminals
uv tool update-shell
# --- Set wallpaper on every monitor + workspace (root drops to kali's session) ---
IMG="/home/kali/kali.png"
KALI_UID="$(id -u kali)"
BUS="unix:path=/run/user/${KALI_UID}/bus"
xq() { sudo -u kali DBUS_SESSION_BUS_ADDRESS="$BUS" xfconf-query "$@"; }
# Detect the real monitor name(s); fall back to monitorVirtual-1 if none exist yet
monitors="$(xq -c xfce4-desktop -l 2>/dev/null | grep -oE '/backdrop/screen0/monitor[^/]+' | sort -u)"
[ -z "$monitors" ] && monitors="/backdrop/screen0/monitorVirtual-1"
for mon in $monitors; do
    for ws in 0 1 2 3; do
        xq -c xfce4-desktop -p "${mon}/workspace${ws}/last-image"  -n -t string -s "$IMG" 2>/dev/null
        xq -c xfce4-desktop -p "${mon}/workspace${ws}/last-image"  -s "$IMG"
        xq -c xfce4-desktop -p "${mon}/workspace${ws}/image-style" -n -t int -s 5 2>/dev/null
        xq -c xfce4-desktop -p "${mon}/workspace${ws}/image-style" -s 5
    done
done
# Catch any oddly-named existing backdrop props too
xq -c xfce4-desktop -l 2>/dev/null | grep -E '/last-image$' | while read -r prop; do
    xq -c xfce4-desktop -p "$prop" -s "$IMG"
done
sudo -u kali DBUS_SESSION_BUS_ADDRESS="$BUS" xfdesktop --reload 2>/dev/null &
