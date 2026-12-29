package IO::K8s::Api::Core::V1::PodDNSConfigOption;
# ABSTRACT: PodDNSConfigOption defines DNS resolver options of a pod.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s name => Str;

=attr name

Name is this DNS resolver option's name. Required.

=cut

k8s value => Str;

1;
