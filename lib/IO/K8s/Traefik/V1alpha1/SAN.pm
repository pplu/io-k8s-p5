package IO::K8s::Traefik::V1alpha1::SAN;
# ABSTRACT: SAN represents a Subject Alternative Name.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s type  => Str;
k8s value => Str;

=attr type

SANType is the type of the Subject Alternative Name.

=cut

=attr value

No description in the upstream schema.

=cut

1;
