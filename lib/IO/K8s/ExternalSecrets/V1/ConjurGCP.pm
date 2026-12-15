package IO::K8s::ExternalSecrets::V1::ConjurGCP;
# ABSTRACT: GCP enables authentication to Conjur via the authn-gcp authenticator.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s account   => Str, { required => 'schema' };
k8s hostId    => Str, { required => 'schema' };
k8s secretRef => '+IO::K8s::ExternalSecrets::V1::ConjurGCPSecretRef';
k8s serviceID => Str;

=attr account

Account is the Conjur organization account name.

=cut

=attr hostId

HostID is the Conjur host mapped to the GCP service account
(e.g. "data/myapp/myhost").

=cut

=attr secretRef

SecretRef holds a reference to a Kubernetes Secret containing a pre-obtained
GCP identity token. If omitted, the token is fetched from the GCP Metadata
Service automatically (requires GKE Workload Identity or a GCE/GKE node).

=cut

=attr serviceID

ServiceID is the Conjur authn-gcp webservice identifier (e.g. "prod").
Note: Conjur's authn-gcp authenticator does not include the service ID in the
authentication URL; this field is reserved for future use.

=cut

1;
