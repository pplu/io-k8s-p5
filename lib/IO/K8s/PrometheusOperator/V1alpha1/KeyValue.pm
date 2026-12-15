package IO::K8s::PrometheusOperator::V1alpha1::KeyValue;
# ABSTRACT: KeyValue defines a (key, value) tuple.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s key   => Str, { required => 'schema' };
k8s value => Str, { required => 'schema' };

=attr key

key defines the key of the tuple.
This is the identifier or name part of the key-value pair.

=cut

=attr value

value defines the value of the tuple.
This is the data or content associated with the key.

=cut

1;
