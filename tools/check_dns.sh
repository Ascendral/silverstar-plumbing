#!/bin/sh
# Watch the silverstarplumbing.co cutover. Run it after changing DNS at GoDaddy.
echo "apex A  : $(dig +short A silverstarplumbing.co | tr '\n' ' ')"
echo "          want 75.2.60.5"
echo "www     : $(dig +short www.silverstarplumbing.co | tr '\n' ' ')"
echo "          want silver-star-plumbing.netlify.app"
echo "http    : $(curl -s -o /dev/null -w '%{http_code}' -L http://silverstarplumbing.co)"
echo "https   : $(curl -s -o /dev/null -w '%{http_code}' -L https://silverstarplumbing.co)"
