package IO::K8s::PrometheusOperator::V1alpha1::OpsGenieConfig;
# ABSTRACT: OpsGenieConfig configures notifications via OpsGenie.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s actions      => Str;
k8s apiKey       => 'Core::V1::SecretKeySelector';
k8s apiURL       => Str, { pattern => qr/^https?:\/\/.+$/ };
k8s description  => Str;
k8s details      => ['+IO::K8s::PrometheusOperator::V1alpha1::KeyValue'];
k8s entity       => Str;
k8s httpConfig   => '+IO::K8s::PrometheusOperator::V1alpha1::HTTPConfig';
k8s message      => Str;
k8s note         => Str;
k8s priority     => Str;
k8s responders   => ['+IO::K8s::PrometheusOperator::V1alpha1::OpsGenieConfigResponder'];
k8s sendResolved => Bool;
k8s source       => Str;
k8s tags         => Str;
k8s updateAlerts => Bool;

=attr actions

actions defines a comma separated list of actions that will be available for the alert.
These appear as action buttons in the OpsGenie interface.

=cut

=attr apiKey

apiKey defines the secret's key that contains the OpsGenie API key.
The secret needs to be in the same namespace as the AlertmanagerConfig
object and accessible by the Prometheus Operator.

=cut

=attr apiURL

apiURL defines the URL to send OpsGenie API requests to.
When not specified, defaults to the standard OpsGenie API endpoint.

=cut

=attr description

description defines the detailed description of the incident.
This provides additional context beyond the message field.

=cut

=attr details

details defines a set of arbitrary key/value pairs that provide further detail about the incident.
These appear as additional fields in the OpsGenie alert.

=cut

=attr entity

entity defines an optional field that can be used to specify which domain alert is related to.
This helps group related alerts together in OpsGenie.

=cut

=attr httpConfig

httpConfig defines the HTTP client configuration for OpsGenie API requests.

=cut

=attr message

message defines the alert text limited to 130 characters.
This appears as the main alert title in OpsGenie.

=cut

=attr note

note defines an additional alert note.
This provides supplementary information about the alert.

=cut

=attr priority

priority defines the priority level of alert.
Possible values are P1, P2, P3, P4, and P5, where P1 is highest priority.

=cut

=attr responders

responders defines the list of responders responsible for notifications.
These determine who gets notified when the alert is created.

=cut

=attr sendResolved

sendResolved defines whether or not to notify about resolved alerts.

=cut

=attr source

source defines the backlink to the sender of the notification.
This helps identify where the alert originated from.

=cut

=attr tags

tags defines a comma separated list of tags attached to the notifications.
These help categorize and filter alerts within OpsGenie.

=cut

=attr updateAlerts

updateAlerts defines Whether to update message and description of the alert in OpsGenie if it already exists
By default, the alert is never updated in OpsGenie, the new message only appears in activity log.

=cut

1;
