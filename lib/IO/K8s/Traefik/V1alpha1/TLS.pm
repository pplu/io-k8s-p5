package IO::K8s::Traefik::V1alpha1::TLS;
# ABSTRACT: TLS defines the TLS configuration.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s certResolver => Str;
k8s domains      => ['+IO::K8s::Traefik::V1alpha1::Domain'];
k8s options      => '+IO::K8s::Traefik::V1alpha1::TLSOptionRef';
k8s secretName   => Str;
k8s store        => '+IO::K8s::Traefik::V1alpha1::TLSStoreRef';

=attr certResolver

CertResolver defines the name of the certificate resolver to use.
Cert resolvers have to be configured in the static configuration.
More info: https://doc.traefik.io/traefik/v3.8/reference/install-configuration/tls/certificate-resolvers/acme/

=cut

=attr domains

Domains defines the list of domains that will be used to issue certificates.
More info: https://doc.traefik.io/traefik/v3.8/reference/routing-configuration/http/tls/tls-certificates/#domains

=cut

=attr options

Options defines the reference to a TLSOption, that specifies the parameters of the TLS connection.
If not defined, the `default` TLSOption is used.
More info: https://doc.traefik.io/traefik/v3.8/reference/routing-configuration/http/tls/tls-options/

=cut

=attr secretName

SecretName is the name of the referenced Kubernetes Secret to specify the certificate details.

=cut

=attr store

Store defines the reference to the TLSStore, that will be used to store certificates.
Please note that only `default` TLSStore can be used.

=cut

1;
