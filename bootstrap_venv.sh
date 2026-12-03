#!/bin/bash

# use bash strict mode
set -euo pipefail

mkdir www/python -p

# delete the venv, if it already exists
# rm -rf www/python/venv

tfw python3.13 shell

# create the venv
/usr/bin/python3 -m venv www/python/venv


rm -rf .local _local1 local _local localx _localx
rm *.err *.out -v
rm -rf __pycache__


ln -s ~/www/python/venv ~/local -v
ln -s ~/www/python/venv ~/localx -v

# activate it
source .bashrc
venv

# install some concrete packages
pip install requests pip --upgrade

pip install -r ARWIKI_ONE_REPO/requirements.txt
pip install git+https://github.com/ArWikiCats/cats_maker.git -U
pip install git+https://github.com/ArWikiCats/ArWikiCats.git -U

# ==========================
cat << 'EOF' > ~/.bash_aliases
#!/bin/bash
alias venv='source ~/www/python/venv/bin/activate'
alias tf='toolforge'
alias tfj='toolforge jobs'
alias tfw='toolforge-webservice'
alias tfe='toolforge envvars'
# ------
alias ll='ls -l'
alias la='ls -A'
alias l='ls -CF'
EOF

nano .bashrc

export PATH=$HOME/www/python/venv/bin:$HOME/local/bin:/usr/local/bin:/usr/bin:/bin


# ==========================

# become himo
# become himowd
# become lyan
# become mdwiki
# become nada
# become sanaa
# become suha


python3 c9/pwb.py python_entries/wd_entries/si3g.py -newpages:10

ll
