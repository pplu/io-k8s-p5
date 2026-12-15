package IO::K8s::PrometheusOperator::V1alpha1::SlackField;
# ABSTRACT: SlackField configures a single Slack field that is sent with each notification.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s short => Bool;
k8s title => Str, { required => 'schema' };
k8s value => Str, { required => 'schema' };

=attr short

short determines whether this field can be displayed alongside other short fields.
When true, Slack may display this field side by side with other short fields.
When false or not specified, the field takes the full width of the message.

=cut

=attr title

title defines the label or header text displayed for this field.
This appears as bold text above the field value in the Slack message.

=cut

=attr value

value defines the content or data displayed for this field.
This appears below the title and can contain plain text or Slack markdown.

=cut

1;
