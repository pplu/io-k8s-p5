package IO::K8s::PrometheusOperator::V1alpha1::TimeRange;
# ABSTRACT: TimeRange defines a start and end time in 24hr format
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s endTime   => Str, { pattern => qr/^((([01][0-9])|(2[0-3])):[0-5][0-9])$|(^24:00$)/ };
k8s startTime => Str, { pattern => qr/^((([01][0-9])|(2[0-3])):[0-5][0-9])$|(^24:00$)/ };

=attr endTime

endTime defines the end time in 24hr format.

=cut

=attr startTime

startTime defines the start time in 24hr format.

=cut

1;
