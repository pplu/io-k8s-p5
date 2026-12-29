package IO::K8s::PrometheusOperator::V1alpha1::RocketChatActionConfig;
# ABSTRACT: RocketChatActionConfig defines actions for RocketChat messages.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s msg  => Str;
k8s text => Str;
k8s url  => Str;

=attr msg

msg defines the message to send when the button is clicked.
This allows the button to post a predefined message to the channel.

=cut

=attr text

text defines the button text displayed to users.
This is the label that appears on the interactive button.

=cut

=attr url

url defines the URL the button links to when clicked.
This creates a clickable button that opens the specified URL.

=cut

1;
