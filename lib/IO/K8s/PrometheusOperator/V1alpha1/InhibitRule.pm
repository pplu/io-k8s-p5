package IO::K8s::PrometheusOperator::V1alpha1::InhibitRule;
# ABSTRACT: InhibitRule defines an inhibition rule that allows to mute alerts when other alerts are already firing.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s equal       => [Str];
k8s sourceMatch => ['+IO::K8s::PrometheusOperator::V1alpha1::Matcher'];
k8s targetMatch => ['+IO::K8s::PrometheusOperator::V1alpha1::Matcher'];

=attr equal

equal defines labels that must have an equal value in the source and target alert
for the inhibition to take effect. This ensures related alerts are properly grouped.

=cut

=attr sourceMatch

sourceMatch defines matchers for which one or more alerts have to exist for the inhibition
to take effect. The operator enforces that the alert matches the resource's namespace.
These are the "trigger" alerts that cause other alerts to be inhibited.

=cut

=attr targetMatch

targetMatch defines matchers that have to be fulfilled in the alerts to be muted.
The operator enforces that the alert matches the resource's namespace.
When these conditions are met, matching alerts will be inhibited (silenced).

=cut

1;
