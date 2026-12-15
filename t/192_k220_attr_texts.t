#!/usr/bin/env perl
# k220: the =attr texts follow the v1.37.4 descriptions. Three that had
# drifted: ReplicaSetSpec.replicas (still named replicationcontroller),
# DeploymentStatus.terminatingReplicas (missed the feature-gate wording) and
# RollingUpdateDaemonSet.maxSurge (the "immediatedly" typo).
use strict;
use warnings;
use Test::More;
use FindBin;
use Path::Tiny qw(path);

sub attr_text {
    my ($class, $attr) = @_;
    (my $rel = $class) =~ s{::}{/}g;
    my $src = path("$FindBin::Bin/../lib/$rel.pm")->slurp_utf8;
    $src =~ /^=attr \Q$attr\E\n\n(.*?)\n\n?=cut/ms or return undef;
    return $1;
}

my $replicas = attr_text('IO::K8s::Api::Apps::V1::ReplicaSetSpec', 'replicas');
like($replicas, qr/number of desired pods/, 'ReplicaSetSpec.replicas speaks of pods');
unlike($replicas, qr/replicationcontroller/, 'ReplicaSetSpec.replicas no longer points at replicationcontroller');

like(attr_text('IO::K8s::Api::Apps::V1::DeploymentStatus', 'terminatingReplicas'),
    qr/requires enabling DeploymentReplicaSetTerminatingReplicas feature \(enabled by default\)/,
    'DeploymentStatus.terminatingReplicas carries the current beta paragraph');

my $surge = attr_text('IO::K8s::Api::Apps::V1::RollingUpdateDaemonSet', 'maxSurge');
like($surge, qr/immediately created/, 'RollingUpdateDaemonSet.maxSurge has the typo fixed');
unlike($surge, qr/immediatedly/, 'and no longer the misspelling');

done_testing;
