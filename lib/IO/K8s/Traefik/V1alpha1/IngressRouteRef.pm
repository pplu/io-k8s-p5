package IO::K8s::Traefik::V1alpha1::IngressRouteRef;
# ABSTRACT: IngressRouteRef is a reference to an IngressRoute resource.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s name      => Str, { required => 'schema' };
k8s namespace => Str;

=attr name

Name defines the name of the referenced IngressRoute resource.

=cut

=attr namespace

Namespace defines the namespace of the referenced IngressRoute resource.

=cut

1;
