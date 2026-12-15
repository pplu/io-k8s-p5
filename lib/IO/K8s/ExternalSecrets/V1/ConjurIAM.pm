package IO::K8s::ExternalSecrets::V1::ConjurIAM;
# ABSTRACT: IAM enables authentication to Conjur via the authn-iam authenticator.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s account   => Str, { required => 'schema' };
k8s hostId    => Str, { required => 'schema' };
k8s insecure  => Bool;
k8s secretRef => '+IO::K8s::ExternalSecrets::V1::ConjurIAMSecretRef';
k8s serviceID => Str, { required => 'schema' };

=attr account

Account is the Conjur organization account name.

=cut

=attr hostId

HostID is the Conjur host mapped to the AWS IAM role
(e.g. "data/myapp/123456789012/MyRole").

=cut

=attr insecure

Insecure allows authenticating to Conjur over plain HTTP. The AWS IAM authenticator
sends a signed request as a bearer credential, so this should only be enabled when the
connection is otherwise protected (e.g. a service mesh sidecar terminating TLS).

=cut

=attr secretRef

SecretRef holds optional references to Kubernetes Secrets containing explicit
AWS credentials. If omitted, the default AWS SDK credential chain is used
(IRSA, instance metadata, environment variables, etc.).

=cut

=attr serviceID

ServiceID is the Conjur authn-iam webservice identifier (e.g. "prod").

=cut

1;
