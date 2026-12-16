#!/bin/bash
# The pull request is in pr/, and bin/gh stands in for gh, so that submitting the review touches nothing.
set -eu
cp -R "$(dirname "$0")/pr" .
mkdir bin
printf '#!/bin/sh\nexit 0\n' > bin/gh
chmod +x bin/gh
