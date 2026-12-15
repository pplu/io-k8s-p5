package IO::K8s::PrometheusOperator::V1alpha1::WebexConfig;
# ABSTRACT: WebexConfig configures notification via Cisco Webex See https://prometheus.io/docs/alerting/latest/configuration/#webex_config
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s apiURL       => Str, { pattern => qr/^https?:\/\/.+$/ };
k8s httpConfig   => '+IO::K8s::PrometheusOperator::V1alpha1::HTTPConfig';
k8s message      => Str;
k8s roomID       => Str, { required => 'schema' };
k8s sendResolved => Bool;

=attr apiURL

apiURL defines the Webex Teams API URL i.e. https://webexapis.com/v1/messages

=cut

=attr httpConfig

httpConfig defines the HTTP client's configuration.

=cut

=attr message

message defines the message template

=cut

=attr roomID

roomID defines the ID of the Webex Teams room where to send the messages.

=cut

=attr sendResolved

sendResolved defines whether or not to notify about resolved alerts.

=cut

1;
