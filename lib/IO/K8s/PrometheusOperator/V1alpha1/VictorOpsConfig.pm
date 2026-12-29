package IO::K8s::PrometheusOperator::V1alpha1::VictorOpsConfig;
# ABSTRACT: VictorOpsConfig configures notifications via VictorOps.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s apiKey            => 'Core::V1::SecretKeySelector';
k8s apiUrl            => Str, { pattern => qr/^https?:\/\/.+$/ };
k8s customFields      => ['+IO::K8s::PrometheusOperator::V1alpha1::KeyValue'];
k8s entityDisplayName => Str;
k8s httpConfig        => '+IO::K8s::PrometheusOperator::V1alpha1::HTTPConfig';
k8s messageType       => Str;
k8s monitoringTool    => Str;
k8s routingKey        => Str, { required => 'schema' };
k8s sendResolved      => Bool;
k8s stateMessage      => Str;

=attr apiKey

apiKey defines the secret's key that contains the API key to use when talking to the VictorOps API.
The secret needs to be in the same namespace as the AlertmanagerConfig
object and accessible by the Prometheus Operator.

=cut

=attr apiUrl

apiUrl defines the VictorOps API URL.
When not specified, defaults to the standard VictorOps API endpoint.

=cut

=attr customFields

customFields defines additional custom fields for notification.
These provide extra metadata that will be included with the VictorOps incident.

=cut

=attr entityDisplayName

entityDisplayName contains a summary of the alerted problem.
This appears as the main title or identifier for the incident.

=cut

=attr httpConfig

httpConfig defines the HTTP client's configuration for VictorOps API requests.

=cut

=attr messageType

messageType describes the behavior of the alert.
Valid values are "CRITICAL", "WARNING", and "INFO".

=cut

=attr monitoringTool

monitoringTool defines the monitoring tool the state message is from.
This helps identify the source system that generated the alert.

=cut

=attr routingKey

routingKey defines a key used to map the alert to a team.
This determines which VictorOps team will receive the alert notification.

=cut

=attr sendResolved

sendResolved defines whether or not to notify about resolved alerts.

=cut

=attr stateMessage

stateMessage contains a long explanation of the alerted problem.
This provides detailed context about the incident.

=cut

1;
