package IO::K8s::Traefik::V1alpha1::MiddlewareRef;
# ABSTRACT: MiddlewareRef is a reference to a Middleware resource.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s name      => Str, { required => 'schema' };
k8s namespace => Str;

=attr name

Name defines the name of the referenced Middleware resource.

=cut

=attr namespace

Namespace defines the namespace of the referenced Middleware resource.

=cut

1;
