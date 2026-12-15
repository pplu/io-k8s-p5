package IO::K8s::PrometheusOperator::V1alpha1::DayOfMonthRange;
# ABSTRACT: DayOfMonthRange is an inclusive range of days of the month beginning at 1
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s end   => Int, { minimum => -31, maximum => 31 };
k8s start => Int, { minimum => -31, maximum => 31 };

=attr end

end of the inclusive range

=cut

=attr start

start of the inclusive range

=cut

1;
