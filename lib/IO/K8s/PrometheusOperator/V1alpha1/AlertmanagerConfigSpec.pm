package IO::K8s::PrometheusOperator::V1alpha1::AlertmanagerConfigSpec;
# ABSTRACT: spec defines the specification of AlertmanagerConfigSpec
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s inhibitRules      => ['+IO::K8s::PrometheusOperator::V1alpha1::InhibitRule'];
k8s muteTimeIntervals => ['+IO::K8s::PrometheusOperator::V1alpha1::MuteTimeInterval'];
k8s receivers         => ['+IO::K8s::PrometheusOperator::V1alpha1::Receiver'];
k8s route             => '+IO::K8s::PrometheusOperator::V1alpha1::Route';

=attr inhibitRules

inhibitRules defines the list of inhibition rules. The rules will only apply to alerts matching
the resource's namespace.

=cut

=attr muteTimeIntervals

muteTimeIntervals defines the list of MuteTimeInterval specifying when the routes should be muted.

=cut

=attr receivers

receivers defines the list of receivers.

=cut

=attr route

route defines the Alertmanager route definition for alerts matching the resource's
namespace. If present, it will be added to the generated Alertmanager
configuration as a first-level route.

=cut

1;
