package IO::K8s::ExternalSecrets::V1::BarbicanProviderAppCredSecretRef;
# ABSTRACT: BarbicanProviderAppCredSecretRef defines a reference to an Application Credential Secret.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s secretRef => '+IO::K8s::ExternalSecrets::V1::SecretKeySelector', { required => 'schema' };

=attr secretRef

SecretKeySelector is a reference to a specific 'key' within a Secret resource.
In some instances, `key` is a required field.

=cut

1;
