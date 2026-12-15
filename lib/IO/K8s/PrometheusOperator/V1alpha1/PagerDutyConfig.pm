package IO::K8s::PrometheusOperator::V1alpha1::PagerDutyConfig;
# ABSTRACT: PagerDutyConfig configures notifications via PagerDuty.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s class                 => Str;
k8s client                => Str;
k8s clientURL             => Str;
k8s component             => Str;
k8s description           => Str;
k8s details               => ['+IO::K8s::PrometheusOperator::V1alpha1::KeyValue'];
k8s group                 => Str;
k8s httpConfig            => '+IO::K8s::PrometheusOperator::V1alpha1::HTTPConfig';
k8s pagerDutyImageConfigs => ['+IO::K8s::PrometheusOperator::V1alpha1::PagerDutyImageConfig'];
k8s pagerDutyLinkConfigs  => ['+IO::K8s::PrometheusOperator::V1alpha1::PagerDutyLinkConfig'];
k8s routingKey            => 'Core::V1::SecretKeySelector';
k8s sendResolved          => Bool;
k8s serviceKey            => 'Core::V1::SecretKeySelector';
k8s severity              => Str;
k8s source                => Str;
k8s timeout               => Str, { pattern => qr/^(0|(([0-9]+)y)?(([0-9]+)w)?(([0-9]+)d)?(([0-9]+)h)?(([0-9]+)m)?(([0-9]+)s)?(([0-9]+)ms)?)$/ };
k8s url                   => Str, { pattern => qr/^https?:\/\/.+$/ };

=attr class

class defines the class/type of the event.

=cut

=attr client

client defines the client identification.

=cut

=attr clientURL

clientURL defines the backlink to the sender of notification.

=cut

=attr component

component defines the part or component of the affected system that is broken.

=cut

=attr description

description of the incident.

=cut

=attr details

details defines the arbitrary key/value pairs that provide further detail about the incident.

=cut

=attr group

group defines a cluster or grouping of sources.

=cut

=attr httpConfig

httpConfig defines the HTTP client configuration.

=cut

=attr pagerDutyImageConfigs

pagerDutyImageConfigs defines a list of image details to attach that provide further detail about an incident.

=cut

=attr pagerDutyLinkConfigs

pagerDutyLinkConfigs defines a list of link details to attach that provide further detail about an incident.

=cut

=attr routingKey

routingKey defines the secret's key that contains the PagerDuty integration key (when using
Events API v2). Either this field or `serviceKey` needs to be defined.
The secret needs to be in the same namespace as the AlertmanagerConfig
object and accessible by the Prometheus Operator.

=cut

=attr sendResolved

sendResolved defines whether or not to notify about resolved alerts.

=cut

=attr serviceKey

serviceKey defines the secret's key that contains the PagerDuty service key (when using
integration type "Prometheus"). Either this field or `routingKey` needs to
be defined.
The secret needs to be in the same namespace as the AlertmanagerConfig
object and accessible by the Prometheus Operator.

=cut

=attr severity

severity of the incident.

=cut

=attr source

source defines the unique location of the affected system.

=cut

=attr timeout

timeout is the maximum time allowed to invoke the pagerduty
It requires Alertmanager >= v0.30.0.

=cut

=attr url

url defines the URL to send requests to.

=cut

1;
