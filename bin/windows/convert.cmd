@echo off
rem jekyll-imagemagick calls "convert", which on Windows resolves to the
rem System32 disk utility. Forward to ImageMagick 7's "magick" instead.
magick %*
