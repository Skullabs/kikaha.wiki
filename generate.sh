#!/bin/sh

# FUNCTIONS
escape_regex(){
	sed 's/\//\\\//g;s/"/\\"/g' | tr '\n' '§' | tr '\r' '₢' | sed 's/&/#E#/g'
}

fix_hyperlinks(){
	sed 's/\(href="[A-Za-z][^/.]*\)"/\1.html"/g'
}

unescape_eol(){
	tr '§' '\n' | tr '₢' '\r' | sed 's/#E#/\&/g'
}

generate_html(){
	name=$1
	showdown makehtml -m -i ${name}.md -o output/_${name}.html --tables --ghCodeBlocks #-e ./showdown-github.min.js
	CONTENT=`cat output/_${name}.html | fix_hyperlinks | escape_regex`
	#echo $CONTENT #| unescape_eol
	sed -e "s/\${CONTENT}/$CONTENT/" -e "s/\${SIDEBAR}/${SIDEBAR}/" $TEMPLATE | unescape_eol > output/dist/${name}.html
}

# Creating output folder
echo -n "Creating the output folder... "
rm -rf output && mkdir -p output output/dist && echo "OK" || echo "Failed"


# Pre-process sidebar
echo "Pre-processing _Sidebar.md..."
sed 's/  *$//;s/)/.html)/;s/\*\*\(.*\)\*\*/\1/' _Sidebar.md > output/_Sidebar_pre.md
showdown makehtml -m -i output/_Sidebar_pre.md -o output/_Sidebar_pre.html

# VARIABLES
TEMPLATE="_template.sh"
SIDEBAR=`cat output/_Sidebar_pre.html | escape_regex`

# Convert Markdown files into HTML
# Requires Snowdown.
for file in [a-zA-Z]*.md; do
	echo "Processing $file..."
	name=`echo $file | sed 's/.md//'`
	generate_html ${name}
done

## Copying Theme
echo "Copying theme files..."
cp site.css \
	output/dist

echo "Documentation generated at output/dist."
echo 'Done!'
echo
