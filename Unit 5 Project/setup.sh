#!/bin/bash

# This script creates multiple users based on an array of usernames.
# I asked AI to explain how printf works, and I also asked it to explain how to use printf to make colored text.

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
printf "\n\e[36mSuccessfully created users\n\n\e[0m"

# Creates a file named homework1.txt in atanaka's homework directory
sudo touch /home/atanaka/homework/homework1.txt
# sets the permissions of the homework1.txt file to 666
sudo chmod 666 /home/atanaka/homework/homework1.txt

# Adds the text "My Answers" to the homework1.txt file in atanaka's homework directory
sudo echo "My Answers" > /home/atanaka/homework/homework1.txt

# Creates a hard link between "homework1" in alee's "homework" directory, to "homework 1" in atanaka's "homework" directory
sudo ln /home/atanaka/homework/homework1.txt /home/alee/homework/homework1.txt
# outputs a message indicating that the hard link was successfully created
printf "\e[36mSuccessfully created hard link\n\n\e[0m"

# Creates a symbolic link from “homework1” in rpatel’s “homework” directory to “homework1” in atanaka’s “homework” directory
sudo ln -s /home/atanaka/homework/homework1.txt /home/rpatel/homework/homework1.txt
# outputs a message indicating that the symbolic link was successfully created
printf "\e[36mSuccessfully created symbolic link\n\n\e[0m"

# Prints the contents of “homework1” to the terminal for each user
printf  "\e[35mContents of homework1.txt for $username:\n\e[33m⌊_\t\e[31m"
sudo cat /home/atanaka/homework/homework1.txt
printf  "\e[35mContents of homework1.txt for $username:\n\e[33m⌊_\t\e[31m"
sudo cat /home/alee/homework/homework1.txt
printf  "\e[35mContents of homework1.txt for $username:\n\e[33m⌊_\t\e[31m"
sudo cat /home/rpatel/homework/homework1.txt

# outputs a message saying that the script ran successfully given that there were no errors in the output above
printf "\e[36m\nScript ran successfully unless there were any errors above. Please check the output for any errors.\n\e[0m"