package IO::K8s::PrometheusOperator::V1alpha1::MSTeamsConfig;
# ABSTRACT: MSTeamsConfig configures notifications via Microsoft Teams.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s httpConfig   => '+IO::K8s::PrometheusOperator::V1alpha1::HTTPConfig';
k8s sendResolved => Bool;
k8s summary      => Str;
k8s text         => Str;
k8s title        => Str;
k8s webhookUrl   => 'Core::V1::SecretKeySelector', { required => 'schema' };

=attr httpConfig

httpConfig defines the HTTP client configuration for Teams webhook requests.

=cut

=attr sendResolved

sendResolved defines whether or not to notify about resolved alerts.

=cut

=attr summary

summary defines the message summary template for Teams notifications.
This provides a brief overview that appears in Teams notification previews.
It requires Alertmanager >= 0.27.0.

=cut

=attr text

text defines the message body template for Teams notifications.
This contains the detailed content of the Teams message.

=cut

=attr title

title defines the message title template for Teams notifications.
This appears as the main heading of the Teams message card.

=cut

=attr webhookUrl

webhookUrl defines the MSTeams webhook URL for sending notifications.
This is the incoming webhook URL configured in your Teams channel.

=cut

1;
