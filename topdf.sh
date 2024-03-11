#!/bin/bash
for file in *.md; do
	# Extract the base name without extension
	filename=$(basename -- "$file" .md)
	# Convert markdown to PDF using pandoc
	pandoc "$file" -s -o "$filename".pdf
done
