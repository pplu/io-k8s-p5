package IO::K8s::PrometheusOperator::V1alpha1::EmailThreadingConfig;
# ABSTRACT: threading defines the threading configuration for email receiver.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s threadByDate => Str, { required => 'schema', enum => [qw(Daily None)] };

=attr threadByDate

threadByDate defines what granularity of current date to thread by. Accepted values: Daily, None.
(None means group by alert group key, no date).

=cut

1;
