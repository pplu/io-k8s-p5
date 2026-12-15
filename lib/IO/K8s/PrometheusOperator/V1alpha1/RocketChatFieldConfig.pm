package IO::K8s::PrometheusOperator::V1alpha1::RocketChatFieldConfig;
# ABSTRACT: RocketChatFieldConfig defines additional fields for RocketChat messages.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s short => Bool;
k8s title => Str;
k8s value => Str;

=attr short

short defines whether this field should be a short field.
When true, the field may be displayed inline with other short fields to save space.

=cut

=attr title

title defines the title of this field.
This appears as bold text labeling the field content.

=cut

=attr value

value defines the value of this field, displayed underneath the title.
This contains the actual data or content for the field.

=cut

1;
