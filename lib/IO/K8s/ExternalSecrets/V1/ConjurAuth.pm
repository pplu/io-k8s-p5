package IO::K8s::ExternalSecrets::V1::ConjurAuth;
# ABSTRACT: Defines authentication settings for connecting to Conjur.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s apikey => '+IO::K8s::ExternalSecrets::V1::ConjurAPIKey';
k8s azure  => '+IO::K8s::ExternalSecrets::V1::ConjurAzure';
k8s cert   => '+IO::K8s::ExternalSecrets::V1::ConjurCert';
k8s gcp    => '+IO::K8s::ExternalSecrets::V1::ConjurGCP';
k8s iam    => '+IO::K8s::ExternalSecrets::V1::ConjurIAM';
k8s jwt    => '+IO::K8s::ExternalSecrets::V1::ConjurJWT';

=attr apikey

Authenticates with Conjur using an API key.

=cut

=attr azure

Azure enables authentication to Conjur via the authn-azure authenticator.

=cut

=attr cert

Cert enables certificate-based authentication using a client certificate and key.

=cut

=attr gcp

GCP enables authentication to Conjur via the authn-gcp authenticator.

=cut

=attr iam

IAM enables authentication to Conjur via the authn-iam authenticator.

=cut

=attr jwt

Jwt enables JWT authentication using Kubernetes service account tokens.

=cut

1;
