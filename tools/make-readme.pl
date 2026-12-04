#!/usr/bin/env perl
# Regenerate README (plain text) from the POD in lib/DBD/ClickHouse.pm.
# Dev-only; not shipped (see MANIFEST.SKIP).
use strict; use warnings;
use Pod::Text;
my %keep = map { $_ => 1 } ('NAME', 'SYNOPSIS', 'DESCRIPTION', 'REQUIREMENTS', 'INSTALLATION', 'TESTING', 'LIMITATIONS', 'AUTHOR', 'COPYRIGHT AND LICENSE', 'SEE ALSO');
open my $in, '<', 'lib/DBD/ClickHouse.pm' or die $!;
my ($pod, $on, $cur) = ('', 0, '');
while (<$in>) {
    $on = 1 if /^=head1 NAME/;
    next unless $on;
    last if /^=cut/;
    if (/^=head1\s+(.*?)\s*$/) { $cur = $1 }
    $pod .= $_ if $keep{$cur};
}
my $out = '';
my $p = Pod::Text->new(width => 76, indent => 2);
$p->output_string(\$out);
$p->parse_string_document("=encoding utf8\n\n$pod\n=cut\n");
open my $o, '>', 'README' or die $!;
print $o $out;
close $o;
