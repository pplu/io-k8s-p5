package IO::K8s::PrometheusOperator::V1alpha1::GoogleIAM;
# ABSTRACT: googleIAM defines Google Cloud IAM authentication for the URL.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s credentials => 'Core::V1::SecretKeySelector';

=attr credentials

credentials defines a key of a Secret in the namespace that contains the
Google Cloud service account credentials JSON with monitoring write
permissions.

If omitted, Prometheus uses Application Default Credentials (for example,
Workload Identity Federation or the GOOGLE_APPLICATION_CREDENTIALS
environment variable).

=cut

1;
