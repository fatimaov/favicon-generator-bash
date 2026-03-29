# Favicon Generator - Bash

Small Bash script that generates the favicon files commonly needed for a website from a source image using ImageMagick.

## Requirements

- Bash
- [ImageMagick](https://imagemagick.org/) 7 or later

The script uses the `magick` command, so ImageMagick must be installed and available in your terminal. It was tested with `ImageMagick 7.1.2-3`.

## What It Generates

Running the script creates:

- `favicon-16.png`
- `favicon-32.png`
- `favicon-48.png`
- `favicon.ico`

## Usage

You can use the script in two ways:

### 1. Simple Usage

Place `favicon.sh` in the same directory as the image you want to use, open a terminal in that directory, and run:

```bash
bash favicon.sh
```

### 2. Keep the Script Anywhere and Add It to Your PATH

You can also keep `favicon.sh` wherever you want and add its location to your `PATH`. Then open a terminal in the directory that contains the source image and run:

```bash
favicon.sh
```

When prompted, enter the image filename, for example:

```text
logo.png
```

## Demo

![Favicon generator demo](demo.gif)

## Important Notes

- Run the script from the directory where the source image is located.
- If the script is stored somewhere else and added to your `PATH`, you can call it from any folder, but you should run it while your terminal is in the directory where the source image is located.
- Enter the image filename exactly as it appears in the current directory.
- If the filename is empty or the file is not found, the script will keep prompting until a valid filename is entered.

## Future Improvements

- Check whether `ImageMagick 7+` is installed before running the script.
- Improve support for filenames with spaces.
- Allow passing the image filename as a command-line argument instead of prompting for it.
