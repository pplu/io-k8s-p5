package IO::K8s::PrometheusOperator::V1alpha1::WebhookConfig;
# ABSTRACT: WebhookConfig configures notifications via a generic receiver supporting the webhook payload.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s httpConfig   => '+IO::K8s::PrometheusOperator::V1alpha1::HTTPConfig';
k8s maxAlerts    => Int, { minimum => 0 };
k8s payload      => Str;
k8s sendResolved => Bool;
k8s timeout      => Str, { pattern => qr/^(0|(([0-9]+)y)?(([0-9]+)w)?(([0-9]+)d)?(([0-9]+)h)?(([0-9]+)m)?(([0-9]+)s)?(([0-9]+)ms)?)$/ };
k8s url          => Str;
k8s urlSecret    => 'Core::V1::SecretKeySelector';

=attr httpConfig

httpConfig defines the HTTP client configuration for webhook requests.

=cut

=attr maxAlerts

maxAlerts defines the maximum number of alerts to be sent per webhook message.
When 0, all alerts are included in the webhook payload.

=cut

=attr payload

payload define custom payload to be sent to the webhook endpoint.
This is an advanced configuration option that allows you
to define a custom payload using Go templates.
It requires Alertmanager >= v0.32.0.

=cut

=attr sendResolved

sendResolved defines whether or not to notify about resolved alerts.

=cut

=attr timeout

timeout defines the maximum time to wait for a webhook request to complete,
before failing the request and allowing it to be retried.
It requires Alertmanager >= v0.28.0.

=cut

=attr url

url defines the URL to send HTTP POST requests to.
urlSecret takes precedence over url. One of urlSecret and url should be defined.

=cut

=attr urlSecret

urlSecret defines the secret's key that contains the webhook URL to send HTTP requests to.
urlSecret takes precedence over url. One of urlSecret and url should be defined.
The secret needs to be in the same namespace as the AlertmanagerConfig
object and accessible by the Prometheus Operator.

=cut

1;
