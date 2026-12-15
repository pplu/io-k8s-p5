package IO::K8s::PrometheusOperator::V1alpha1::MSTeamsV2Config;
# ABSTRACT: MSTeamsV2Config configures notifications via Microsoft Teams using the new message format with adaptive cards as required by flows.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s httpConfig   => '+IO::K8s::PrometheusOperator::V1alpha1::HTTPConfig';
k8s sendResolved => Bool;
k8s text         => Str;
k8s title        => Str;
k8s webhookURL   => 'Core::V1::SecretKeySelector';

=attr httpConfig

httpConfig defines the HTTP client configuration for Teams webhook requests.

=cut

=attr sendResolved

sendResolved defines whether or not to notify about resolved alerts.

=cut

=attr text

text defines the message body template for adaptive card notifications.
This contains the detailed content displayed in the Teams adaptive card format.

=cut

=attr title

title defines the message title template for adaptive card notifications.
This appears as the main heading in the Teams adaptive card.

=cut

=attr webhookURL

webhookURL defines the MSTeams incoming webhook URL for adaptive card notifications.
This webhook must support the newer adaptive cards format required by Teams flows.

=cut

1;
