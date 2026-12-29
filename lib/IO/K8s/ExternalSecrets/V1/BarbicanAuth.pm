package IO::K8s::ExternalSecrets::V1::BarbicanAuth;
# ABSTRACT: BarbicanAuth contains the authentication information for Barbican.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s applicationCredentialID     => '+IO::K8s::ExternalSecrets::V1::BarbicanProviderAppCredIDRef';
k8s applicationCredentialSecret => '+IO::K8s::ExternalSecrets::V1::BarbicanProviderAppCredSecretRef';
k8s authType                    => Str, { enum => [qw(password applicationCredential)], default => 'password' };
k8s password                    => '+IO::K8s::ExternalSecrets::V1::BarbicanProviderPasswordRef';
k8s username                    => '+IO::K8s::ExternalSecrets::V1::BarbicanProviderUsernameRef';

=attr applicationCredentialID

ID of the application credential used for authentication.

=cut

=attr applicationCredentialSecret

BarbicanProviderAppCredSecretRef defines a reference to an Application Credential Secret.

=cut

=attr authType

AuthType selects how Barbican authenticates.
- "password": use username and password.
- "applicationCredential": use application credential ID and secret.
Defaults to "password".

=cut

=attr password

BarbicanProviderPasswordRef defines a reference to a secret containing password for the Barbican provider.

=cut

=attr username

Username / Password authentication fields.

=cut

1;
