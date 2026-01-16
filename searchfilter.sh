#!/bin/sh

# DuckDuckGo
echo "! Title: Custom filters - DuckDuckGo search results
" > ddg.txt
awk '{
print "\
duckduckgo.com##a[data-testid=\"result-title-a\"][href*=\""$1"\"]\
:upward(.nrn-react-div)\n\
duckduckgo.com##.tile-wrap a[href*=\""$1"\"]:upward(.tile)"
}' searchfilter.txt >> ddg.txt

# Ecosia
echo "! Title: Custom filters - Ecosia search results
" > ecosia.txt
awk '{
print "ecosia.org##a[href*=\""$1"\"]:upward(2)"
}' searchfilter.txt >> ecosia.txt

# Google
echo "! Title: Custom filters - Google search results
" > google.txt
awk '{
print "google.*##a[href*=\""$1"\"]:upward(2)"
}' searchfilter.txt >> google.txt

