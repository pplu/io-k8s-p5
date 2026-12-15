package IO::K8s::Traefik::V1alpha1::TLSOptionRef;
# ABSTRACT: Options defines the reference to a TLSOption, that specifies the parameters of the TLS connection.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s name      => Str, { required => 'schema' };
k8s namespace => Str;

=attr name

Name defines the name of the referenced TLSOption.
More info: https://doc.traefik.io/traefik/v3.7/reference/routing-configuration/kubernetes/crd/http/tlsoption/

=cut

=attr namespace

Namespace defines the namespace of the referenced TLSOption.
More info: https://doc.traefik.io/traefik/v3.7/reference/routing-configuration/kubernetes/crd/http/tlsoption/

=cut

1;
