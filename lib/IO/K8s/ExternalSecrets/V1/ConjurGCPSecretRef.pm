package IO::K8s::ExternalSecrets::V1::ConjurGCPSecretRef;
# ABSTRACT: SecretRef holds a reference to a Kubernetes Secret containing a pre-obtained GCP identity token.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s jwt => '+IO::K8s::ExternalSecrets::V1::SecretKeySelector', { required => 'schema' };

=attr jwt

JWT is a reference to the Kubernetes Secret key holding the GCP identity token.

=cut

1;
