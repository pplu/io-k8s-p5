package IO::K8s::PrometheusOperator::V1alpha1::MuteTimeInterval;
# ABSTRACT: MuteTimeInterval specifies the periods in time when notifications will be muted
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s name          => Str, { required => 'schema' };
k8s timeIntervals => ['+IO::K8s::PrometheusOperator::V1alpha1::TimeInterval'];

=attr name

name of the time interval

=cut

=attr timeIntervals

timeIntervals defines a list of TimeInterval

=cut

1;
