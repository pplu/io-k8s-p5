package IO::K8s::ExternalSecrets::V1::ConjurIAMSecretRef;
# ABSTRACT: SecretRef holds optional references to Kubernetes Secrets containing explicit AWS credentials.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s accessKeyIDSecretRef     => '+IO::K8s::ExternalSecrets::V1::SecretKeySelector', { required => 'schema' };
k8s secretAccessKeySecretRef => '+IO::K8s::ExternalSecrets::V1::SecretKeySelector', { required => 'schema' };
k8s sessionTokenSecretRef    => '+IO::K8s::ExternalSecrets::V1::SecretKeySelector';

=attr accessKeyIDSecretRef

A reference to a Secret key containing the AWS Access Key ID.

=cut

=attr secretAccessKeySecretRef

A reference to a Secret key containing the AWS Secret Access Key.

=cut

=attr sessionTokenSecretRef

A reference to a Secret key containing the AWS Session Token.
Required only when using temporary credentials.

=cut

1;
