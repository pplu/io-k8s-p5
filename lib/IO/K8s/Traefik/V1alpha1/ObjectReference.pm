package IO::K8s::Traefik::V1alpha1::ObjectReference;
# ABSTRACT: Store defines the reference to the TLSStore, that will be used to store certificates.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s name      => Str, { required => 'schema' };
k8s namespace => Str;

=attr name

Name defines the name of the referenced Traefik resource.

=cut

=attr namespace

Namespace defines the namespace of the referenced Traefik resource.

=cut

1;
