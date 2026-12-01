#!/bin/bash

# This script creates multiple users based on an array of usernames.

# the array of usernames
usernames=("atanaka" "alee" "rpatel")

# creates the users by looping through the array
for username in "${usernames[@]}"
do
    # If the home directories already exist, it will delete everything in the current home directories.
    sudo userdel "$username"
    sudo rm -rf "/home/$username"
    # creates the users by looping through the array
    sudo useradd -m "$username" 
    # Creates two directories in each user's home directory called "homework" and "projects"
    sudo mkdir /home/$username/homework
    sudo mkdir /home/$username/projects
    # sets the permissions of the homework and projects directories to 666
    sudo chmod 666 /home/$username/homework
    sudo chmod 666 /home/$username/projects
done
# outputs a message indicating that the users were successfully created
echo "Successfully created users"

# Creates a file named homework1.txt in atanaka's homework directory
sudo touch /home/atanaka/homework/homework1.txt
# sets the permissions of the homework1.txt file to 666
sudo chmod 666 /home/atanaka/homework/homework1.txt

# Adds the text "My Answers" to the homework1.txt file in atanaka's homework directory
sudo echo "My Answers" > /home/atanaka/homework/homework1.txt

# Creates a hard link between "homework1" in alee's "homework" directory, to "homework 1" in atanaka's "homework" directory
sudo ln /home/atanaka/homework/homework1.txt /home/alee/homework/homework1.txt
# outputs a message indicating that the hard link was successfully created
echo "Successfully created hard link"

# Creates a symbolic link from “homework1” in rpatel’s “homework” directory to “homework1” in atanaka’s “homework” directory
sudo ln -s /home/atanaka/homework/homework1.txt /home/rpatel/homework/homework1.txt
# outputs a message indicating that the symbolic link was successfully created
echo "Successfully created symbolic link"
