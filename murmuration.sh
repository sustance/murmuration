#!/usr/bin/env sh
#!/bin/sh
# murmururation.sh - Sourced from GitHub.

#NOTE... go thru and remov the touch commands for tidytness

# ==========================================
# COMMON COMMANDS (Runs on ALL servers)
# ==========================================
echo "[$(date)] Running common commands..."

# Following to ~
curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/.nanorc -o /home/$(id -un)/.local/bin/starling.py
/home/$(id -un)/.nanorc
echo "Done .nanorc"


# Following to .local/bin/


# Following to .local/bin/
curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/starling.py -o /home/$(id -un)/.local/bin/starling.py
/home/$(id -un)/.local/bin/starling.py
echo "Done starling.py"

curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/mm           -o /home/$(id -un)/.local/bin/mm
echo "Done mm"
touch /home/$(id -un)/.config/jgmenu/mnu-dialog.sh

curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/mnu-dialog.sh -o /home/$(id -un)/.local/bin/mnu-dialog.sh
echo "Done mnu-dialog.sh"

curl https://sustance.github.io/bookmark.html -o /home/$(id -un)/.w3m/bookmark.html
echo "Done bookmark.html"

# Following to public_html

curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/hello.php      -o /home/$(id -un)/public_html/hello.php
echo "Done hello.php"


curl https://raw.githubusercontent.com/sustance/configs/refs/heads/main/php/status_slaves.py -o /home/$(id -un)/public_html/status_slaves.py
python3 /home/$(id -un)/public_html/status_slaves.py
# FIX FREEBSD uptime OPTION p ILLEGAL ACTION. maybe remove?

# ==========================================
# SERVER SPECIFIC COMMANDS 
# ==========================================

homedir=$(eval echo ~"$(id -un)")

# Try standard location first, then the known non-standard one
if [ -r "$homedir/.murmuration_id" ]; then
    id_file="$homedir/.murmuration_id"
elif [ -r "$homedir/i/.murmuration_id" ]; then
    id_file="$homedir/i/.murmuration_id"
else
    echo "murmuration id file not found for $(id -un)" >&2
    exit 1
fi


if [ ! -r "$id_file" ]; then
    echo "murmuration id file missing/unreadable: $id_file" >&2
    exit 1
fi

MURMURATION=$(cat "$id_file")
echo "[$MURMURATION] Running machine specific commands..."

# ==========================================
# NODES
# ==========================================

if [ "$MURMURATION" = "3" ]; then
    echo "Running commands for Server '3'..."
    # (Asus_RT-AX3000/Asus_RT-AX3000.md) ASUSWRT-Merlin RT-AX58U_V2 3004.388.11_1-gnuton1 
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/test.txt \
       -o /home/$(id -un)/.local/bin/test.txt
    # ASUSWRT-Merlin has specific need to recover config from special persistent folder on reboot  
fi

# ==========================================
# TERMINALS
# ==========================================
#  Rsync
# -a (archive): Preserves permissions, ownership, timestamps. modification time. copied, future syncs compare timestamps
# -q (quiet): Suppresses non-error messages. don't get emails/spam from cron
# -z (compress): Compresses file data during the transfer.small XML file, no a noticeable speed difference.

if [ "$MURMURATION" = "9" ]; then
    echo "Running commands for Server '9' the FreeBSD Dell Laptop (de-bsd)"
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/append.csv    -o /home/$(id -un)/.config/jgmenu/append.csv 
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/prepend.csv   -o /home/$(id -un)/.config/jgmenu/prepend.csv 
    touch /home/$(id -un)/.config/jgmenu/mnu-dialog.sh
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/mnu-dialog-term.sh -o /home/$(id -un)/.local/bin/mnu-dialog-term.sh
echo "Done mnu-dialog-term.sh"
    # Experimental and learning
fi

if [ "$MURMURATION" = "4" ]; then
    echo "Running commands for Server '4' The Debian Lenovo Laptop (li)"
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/append.csv    -o /home/$(id -un)/.config/jgmenu/append.csv 
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/prepend.csv   -o /home/$(id -un)/.config/jgmenu/prepend.csv 
    touch /home/$(id -un)/.config/jgmenu/mnu-dialog.sh
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/mnu-dialog-term.sh -o /home/$(id -un)/.local/bin/mnu-dialog-term.sh
echo "Done mnu-dialog-term.sh"
    # May be dedicated to GPU and Video tasks
fi

if [ "$MURMURATION" = "2" ]; then
    echo "Running commands for Server '2' The Debian Huawei Laptop (hu)"
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/append.csv    -o /home/$(id -un)/.config/jgmenu/append.csv 
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/prepend.csv   -o /home/$(id -un)/.config/jgmenu/prepend.csv 
    touch /home/$(id -un)/.config/jgmenu/mnu-dialog.sh
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/mnu-dialog-term.sh -o /home/$(id -un)/.local/bin/mnu-dialog-term.sh
echo "Done mnu-dialog-term.sh"

fi

if [ "$MURMURATION" = "x" ]; then
    echo "Running commands for Server 'x' "
    touch /root/jgmenu/mnu-dialog-term.sh
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/ImportNOTES.md -o /root/ImportNOTES.md
echo "Done mnu-dialog-term.sh"

fi

# ==========================================
# STARLINGS (The swarm)
# ==========================================

if [ "$MURMURATION" = "b" ]; then
    echo "Running commands for Server 'b'..."
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/b-index.php -o /home/$(id -un)/public_html/index.php
    echo "Done index.php" 
fi

if [ "$MURMURATION" = "c" ]; then
    echo "Running commands for Server 'c'..."
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/c-index.php -o /home/$(id -un)/public_html/index.php
    echo "Done index.php"  
fi

if [ "$MURMURATION" = "d" ]; then
    echo "Running commands for Server 'd'..."
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/d-index.php -o /home/$(id -un)/public_html/index.html
    echo "Done index.php"  
fi

if [ "$MURMURATION" = "e" ]; then
    echo "Running commands for Server 'e'..."
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/e-index.html -o /home/$(id -un)/public_html/index.php
    echo "Done index.php"  
fi

if [ "$MURMURATION" = "f" ]; then
    # NOTE THE LONGER HOME PATH HERE 
    echo "Running commands for Server 'f'..."
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/f-index.php -o /home/i/identity/public_html/index.php
    echo "Done index.php" 
fi

if [ "$MURMURATION" = "g" ]; then
    echo "Running commands for Server 'g'..."
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/g-index.html -o /home/$(id -un)/public_html/index.html
    echo "Done index.html -- web seems down"
fi

if [ "$MURMURATION" = "i" ]; then
    echo "Running commands for Server 'i'..."
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/i-index.html -o /home/$(id -un)/public_html/index.html
    echo "Done index.html -- web seems down"
fi

if [ "$MURMURATION" = "j" ]; then
    echo "Running commands for Server 'j'..."
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/j-index.html -o /home/$(id -un)/public_html/index.html
    echo "Done index.html no PHP or HTML served if index.php present (local PHP ok)"
fi

if [ "$MURMURATION" = "n" ]; then
    echo "Running commands for Server 'n'..."
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/n-index.html -o /home/$(id -un)/public_html/index.html
    echo "Done index.html -- Seems limited service, no SSH for now"
fi

if [ "$MURMURATION" = "o" ]; then
    echo "Running commands for Server 'o'..."
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/o-index.html -o /home/$(id -un)/public_html/index.html
    echo "Done index.html -- no PHP or HTML served if index.php present (local PHP ok)"
fi

if [ "$MURMURATION" = "p" ]; then
    echo "Running commands for Server 'p'..."
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/p-index.html -o /home/$(id -un)/public_html/index.html
    echo "Done index.html -- NO PHP SERVICE (local PHP ok)"
fi

if [ "$MURMURATION" = "r" ]; then
    echo "Running commands for Server 'r'..."
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/r-index.html -o /home/$(id -un)/public_html/index.html
    echo "Done index.html -- WORKING PHP SERVICE, CURRENT AND DEFAULT PAGE IS HTML"
fi

if [ "$MURMURATION" = "t" ]; then
    echo "Running secondary commands for Server 't'..."
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/t-index.html -o /home/$(id -un)/public_html/index.html
    echo "Done index.html -- WORKING PHP SERVICE, BUT SSH CURRENTLY DOWN SO CANT CONFIGURE"
fi

if [ "$MURMURATION" = "u" ]; then
    echo "Running secondary commands for Server 'u'..."
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/u-index.html -o /home/$(id -un)/public_html/index.html
    echo "Done index.html -- NO PHP SERVICE"
fi

if [ "$MURMURATION" = "v" ]; then
    echo "Running secondary commands for Server 'v'..."
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/v-index.html -o /home/$(id -un)/public_html/index.html
    echo "Done index.html -- server completely down (common problem)"
fi

if [ "$MURMURATION" = "x" ]; then
    echo "Running commands for Server 'X'..."
    curl https://raw.githubusercontent.com/sustance/murmuration/refs/heads/main/x-index.html -o /home/$(id -un)/public_html/index.html
    echo "Done index.html -- MOSTLY DOWN, ssh OK, No PHP, web. Lynx local only"
fi

echo "[$(date)] Script completed."
