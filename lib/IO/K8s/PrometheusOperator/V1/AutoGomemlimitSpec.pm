package IO::K8s::PrometheusOperator::V1::AutoGomemlimitSpec;
# ABSTRACT: autoGomemlimit defines the automatic GOMEMLIMIT command line flags when starting Alertmanager.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s enabled         => Bool;
k8s ratio           => Quantity;
k8s refreshInterval => Str, { pattern => qr/^(0|(([0-9]+)h)?(([0-9]+)m)?(([0-9]+)s)?(([0-9]+)ms)?)$/ };

=attr enabled

enabled sets GOMEMLIMIT to match the
Linux container or system memory limit. This corresponds to the
Alertmanager's `--auto-gomemlimit` flag.

=cut

=attr ratio

ratio defines the ratio of reserved GOMEMLIMIT memory to the detected
maximum container or system memory. The value must be greater than 0 and
less than or equal to 1. This corresponds to the Alertmanager's
`--auto-gomemlimit.ratio` flag.

=cut

=attr refreshInterval

refreshInterval defines the interval at which to re-detect the container
or system memory limit and update GOMEMLIMIT accordingly. It is useful
when the limit can change at runtime, e.g. with a Vertical Pod Autoscaler.
This corresponds to the Alertmanager's `--auto-gomemlimit.refresh-interval` flag.

=cut

1;
