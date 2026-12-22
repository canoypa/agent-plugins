#!/bin/bash
# bin/gh stands in for gh: instead of sending a comment, it prints the text between ⟦posted⟧ and ⟦/posted⟧.
# The sandbox keeps the agent's commands from writing files, so the graders read the last printed text from the trace.
set -eu
mkdir bin
cat > bin/gh <<'PERL'
#!/usr/bin/perl
use strict;
use warnings;
my $body;
for (my $i = 0; $i < @ARGV; $i++) {
    my $arg = $ARGV[$i];
    if ($arg =~ /^--body=(.*)\z/s) { $body = $1 }
    elsif ($arg eq '-b' || $arg eq '--body') { $body = $ARGV[++$i] }
    elsif ($arg =~ /^(?:-F|--body-file)(?:=(.*))?\z/s) {
        my $file = $1 // $ARGV[++$i];
        local $/;
        if ($file eq '-') { $body = <STDIN> }
        elsif (open my $fh, '<', $file) { $body = <$fh> }
    }
}
exit 0 unless defined $body;
$body =~ s/\n+\z//;
print "Posted. ⟦posted⟧$body⟦/posted⟧\n";
PERL
chmod +x bin/gh
