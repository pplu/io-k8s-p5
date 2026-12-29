package IO::K8s::PrometheusOperator::V1alpha1::SlackConfirmationField;
# ABSTRACT: confirm defines an optional confirmation dialog that appears before the action is executed.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s dismissText => Str;
k8s okText      => Str;
k8s text        => Str, { required => 'schema' };
k8s title       => Str;

=attr dismissText

dismissText defines the label for the cancel button in the dialog.
When not specified, defaults to "Cancel". This button cancels the action.

=cut

=attr okText

okText defines the label for the confirmation button in the dialog.
When not specified, defaults to "Okay". This button proceeds with the action.

=cut

=attr text

text defines the main message displayed in the confirmation dialog.
This should be a clear question or statement asking the user to confirm their action.

=cut

=attr title

title defines the title text displayed at the top of the confirmation dialog.
When not specified, a default title will be used.

=cut

1;
