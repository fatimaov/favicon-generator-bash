#!/bin/bash

# Generate favicon files for a website using ImageMagick 7+

# Prompt for the source image file
read -r -p $'\nEnter the image file you want to use to generate favicons:\t' fileName

# Check whether the input is empty or contains only spaces
if [[ -z "${fileName// }" ]]
    then
        until [[ -n "${fileName// }" ]]; do
                read -r -p $'\nFile name cannot be empty. Please enter a file name:\t' fileName
            done
        
fi 

# Check whether the file exists in the current directory
if [[ -z "$(find . -maxdepth 1 -type f -iname $fileName)" ]] 
then 
    until [[ -n "$(find . -maxdepth 1 -type f -iname $fileName)" ]]; do
                read -r -p $'\nFile not found. Please enter an existing file name:\t' fileName
            done
        
fi  

echo -e "\nGenerating favicon files... Please wait."

# Generate favicon files in different sizes
magick "$fileName" -resize 16x16 favicon-16.png
magick "$fileName" -resize 32x32 favicon-32.png
magick "$fileName" -resize 48x48 favicon-48.png
# Combine all sizes into a single .ico file
magick favicon-16.png favicon-32.png favicon-48.png favicon.ico

echo -e "\nDone! Favicon files generated successfully."