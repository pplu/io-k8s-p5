package IO::K8s::Api::Authentication::V1::BoundObjectReference;
# ABSTRACT: BoundObjectReference is a reference to an object that a token is bound to.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s apiVersion => Str;

=attr apiVersion

apiVersion is API version of the referent.

=cut

k8s kind => Str;

=attr kind

Kind of the referent. Valid kinds are 'Pod', 'Secret', 'Node', 'ValidatingWebhookConfiguration', and 'MutatingWebhookConfiguration'.

=cut

k8s name => Str;

=attr name

Name of the referent.

=cut

k8s uid => Str;

=attr uid

uid of the referent.

=cut

1;
