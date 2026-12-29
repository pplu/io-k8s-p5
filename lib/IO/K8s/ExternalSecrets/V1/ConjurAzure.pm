package IO::K8s::ExternalSecrets::V1::ConjurAzure;
# ABSTRACT: Azure enables authentication to Conjur via the authn-azure authenticator.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s account           => Str, { required => 'schema' };
k8s clientId          => Str;
k8s hostId            => Str, { required => 'schema' };
k8s serviceAccountRef => '+IO::K8s::ExternalSecrets::V1::ServiceAccountSelector';
k8s serviceID         => Str, { required => 'schema' };

=attr account

Account is the Conjur organization account name.

=cut

=attr clientId

ClientID is the Azure managed identity client ID. Required for user-assigned
managed identities; omit for system-assigned identities.

=cut

=attr hostId

HostID is the Conjur host mapped to the Azure managed identity
(e.g. "data/myapp/myhost").

=cut

=attr serviceAccountRef

ServiceAccountRef specifies the Kubernetes service account for which to request
a token via the TokenRequest API. That token is used as the Azure JWT for Conjur
authn-azure. If omitted, the token is fetched from the Azure IMDS endpoint instead.

=cut

=attr serviceID

ServiceID is the Conjur authn-azure webservice identifier (e.g. "prod").

=cut

1;
