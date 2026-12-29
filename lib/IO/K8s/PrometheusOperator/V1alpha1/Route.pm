package IO::K8s::PrometheusOperator::V1alpha1::Route;
# ABSTRACT: route defines the Alertmanager route definition for alerts matching the resource's namespace.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s activeTimeIntervals => [Str];
k8s continue            => Bool;
k8s groupBy             => [Str];
k8s groupInterval       => Str, { pattern => qr/^(0|(([0-9]+)y)?(([0-9]+)w)?(([0-9]+)d)?(([0-9]+)h)?(([0-9]+)m)?(([0-9]+)s)?(([0-9]+)ms)?)$/ };
k8s groupWait           => Str, { pattern => qr/^(0|(([0-9]+)y)?(([0-9]+)w)?(([0-9]+)d)?(([0-9]+)h)?(([0-9]+)m)?(([0-9]+)s)?(([0-9]+)ms)?)$/ };
k8s labels              => ['+IO::K8s::PrometheusOperator::V1alpha1::KeyValue'];
k8s matchers            => ['+IO::K8s::PrometheusOperator::V1alpha1::Matcher'];
k8s muteTimeIntervals   => [Str];
k8s receiver            => Str;
k8s repeatInterval      => Str, { pattern => qr/^(0|(([0-9]+)y)?(([0-9]+)w)?(([0-9]+)d)?(([0-9]+)h)?(([0-9]+)m)?(([0-9]+)s)?(([0-9]+)ms)?)$/ };
k8s routes              => [Str];

=attr activeTimeIntervals

activeTimeIntervals is a list of MuteTimeInterval names when this route should be active.

=cut

=attr continue

continue defines the boolean indicating whether an alert should continue matching subsequent
sibling nodes. It will always be overridden to true for the first-level
route by the Prometheus operator.

=cut

=attr groupBy

groupBy defines the list of labels to group by.
Labels must not be repeated (unique list).
Special label "..." (aggregate by all possible labels), if provided, must be the only element in the list.

=cut

=attr groupInterval

groupInterval defines how long to wait before sending an updated notification.
Must be greater than 0.
Example: "5m"

=cut

=attr groupWait

groupWait defines how long to wait before sending the initial notification.
Example: "30s"

=cut

=attr labels

labels defines the list of labels that will be attached to the alerts matching this route.
They can be inherited by child routes and can be overridden by child routes.
The values support template expressions.

It requires Alertmanager >= 0.34.0.

=cut

=attr matchers

matchers defines the list of matchers that the alert's labels should match. For the first
level route, the operator removes any existing equality and regexp
matcher on the `namespace` label and adds a `namespace: <object
namespace>` matcher.

=cut

=attr muteTimeIntervals

muteTimeIntervals is a list of MuteTimeInterval names that will mute this route when matched,

=cut

=attr receiver

receiver defines the name of the receiver for this route. If not empty, it should be listed in
the `receivers` field.

=cut

=attr repeatInterval

repeatInterval defines how long to wait before repeating the last notification.
Must be greater than 0.
Example: "4h"

=cut

=attr routes

routes defines the child routes.

=cut

1;
