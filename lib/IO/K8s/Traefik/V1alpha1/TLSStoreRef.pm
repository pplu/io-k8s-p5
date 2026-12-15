package IO::K8s::Traefik::V1alpha1::TLSStoreRef;
# ABSTRACT: Store defines the reference to the TLSStore, that will be used to store certificates.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s name      => Str, { required => 'schema' };
k8s namespace => Str;

=attr name

Name defines the name of the referenced TLSStore.
More info: https://doc.traefik.io/traefik/v3.8/reference/routing-configuration/kubernetes/crd/http/tlsstore/

=cut

=attr namespace

Namespace defines the namespace of the referenced TLSStore.
More info: https://doc.traefik.io/traefik/v3.8/reference/routing-configuration/kubernetes/crd/http/tlsstore/

=cut

1;
