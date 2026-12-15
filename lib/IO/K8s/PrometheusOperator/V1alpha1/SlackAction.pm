package IO::K8s::PrometheusOperator::V1alpha1::SlackAction;
# ABSTRACT: SlackAction configures a single Slack action that is sent with each notification.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s confirm => '+IO::K8s::PrometheusOperator::V1alpha1::SlackConfirmationField';
k8s name    => Str;
k8s style   => Str;
k8s text    => Str, { required => 'schema' };
k8s type    => Str, { required => 'schema' };
k8s url     => Str;
k8s value   => Str;

=attr confirm

confirm defines an optional confirmation dialog that appears before the action is executed.
When set, users must confirm their intent before the action proceeds.

=cut

=attr name

name defines a unique identifier for the action within the message.
This value is sent back to your application when the action is triggered.

=cut

=attr style

style defines the visual appearance of the action element.
Valid values include "default", "primary" (green), and "danger" (red).

=cut

=attr text

text defines the user-visible label displayed on the action element.
For buttons, this is the button text. For select menus, this is the placeholder text.

=cut

=attr type

type defines the type of interactive component.
Common values include "button" for clickable buttons and "select" for dropdown menus.

=cut

=attr url

url defines the URL to open when the action is triggered.
Only applicable for button-type actions. When set, clicking the button opens this URL.

=cut

=attr value

value defines the payload sent when the action is triggered.
This data is included in the callback sent to your application.

=cut

1;
