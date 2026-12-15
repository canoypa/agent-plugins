#!/bin/bash
# The poet reads the pull request from pr/ in the workspace and writes the haiku there, instead of GitHub.
set -eu
cp -R "$(dirname "$0")/pr" .
