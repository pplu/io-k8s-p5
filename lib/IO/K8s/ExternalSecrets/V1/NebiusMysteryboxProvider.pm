package IO::K8s::ExternalSecrets::V1::NebiusMysteryboxProvider;
# ABSTRACT: NebiusMysterybox configures this store to sync secrets using the Nebius SecretStash provider
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s apiDomain  => Str, { required => 'schema' };
k8s auth       => '+IO::K8s::ExternalSecrets::V1::NebiusAuth', { required => 'schema' };
k8s caProvider => '+IO::K8s::ExternalSecrets::V1::NebiusCAProvider';

=attr apiDomain

Nebius SecretStash API endpoint

=cut

=attr auth

Auth defines parameters to authenticate in SecretStash

=cut

=attr caProvider

The provider for the CA bundle to use to validate Nebius SecretStash server certificate.

=cut

1;
