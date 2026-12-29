package IO::K8s::PrometheusOperator::V1alpha1::OpsGenieConfigResponder;
# ABSTRACT: OpsGenieConfigResponder defines a responder to an incident.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s id       => Str;
k8s name     => Str;
k8s type     => Str, { required => 'schema', enum => [qw(team teams user escalation schedule)] };
k8s username => Str;

=attr id

id defines the unique identifier of the responder.
This corresponds to the responder's ID within OpsGenie.

=cut

=attr name

name defines the display name of the responder.
This is used when the responder is identified by name rather than ID.

=cut

=attr type

type defines the type of responder.
Valid values include "user", "team", "schedule", and "escalation".
This determines how OpsGenie interprets the other identifier fields.

=cut

=attr username

username defines the username of the responder.
This is typically used for user-type responders when identifying by username.

=cut

1;
