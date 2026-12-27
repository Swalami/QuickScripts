#!/bin/sh

# set -x

# USER DATA #
read -p "Repository Name:" repo_name
read -p "Git User Name:" user_name
read -p "User Email:" user_email
cur_dir=$PWD

# INIT #
lg2 init "$cur_dir"

# CONFIGS #
lg2 config default.branch main
lg2 config user.name $user_name
lg2 config user.email $user_email

# MODS #
echo $repo_name > .git/description
