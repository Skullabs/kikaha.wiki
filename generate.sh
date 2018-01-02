#!/bin/sh

# FUNCTIONS
escape_regex(){
	sed 's/\//\\\//g;s/"/\\"/g' | tr '\n' '§' | tr '\r' '₢'
}

unescape_eol(){
	tr '§' '\n' | tr '₢' '\r'
}

generate_html(){
	name=$1
	showdown makehtml -m -i ${name}.md -o _${name}.html
	CONTENT=`cat _${name}.html | escape_regex`
	#echo $CONTENT #| unescape_eol
	sed -e "s/\${CONTENT}/$CONTENT/" -e "s/\${SIDEBAR}/${SIDEBAR}/" $TEMPLATE | unescape_eol > ${name}.html
}

# Pre-process sidebar
echo "Pre-processing _Sidebar.md..."
sed 's/  *$//;s/)/.html)/;s/\*\*\(.*\)\*\*/\1/' _Sidebar.md > _Sidebar_pre.md
showdown makehtml -m -i _Sidebar_pre.md -o _Sidebar_pre.html

# VARIABLES
TEMPLATE="_template.sh"
SIDEBAR=`cat _Sidebar_pre.html | escape_regex`

# Convert Markdown files into HTML
# Requires Snowdown.
for file in [a-zA-Z]*.md; do
	echo "Processing $file..."
	name=`echo $file | sed 's/.md//'`
	generate_html ${name}
done

echo 'Done!'
echo
