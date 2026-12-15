package IO::K8s::PrometheusOperator::V1alpha1::PushoverConfig;
# ABSTRACT: PushoverConfig configures notifications via Pushover.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s device       => Str;
k8s expire       => Str, { pattern => qr/^(([0-9]+)y)?(([0-9]+)w)?(([0-9]+)d)?(([0-9]+)h)?(([0-9]+)m)?(([0-9]+)s)?(([0-9]+)ms)?$/ };
k8s html         => Bool;
k8s httpConfig   => '+IO::K8s::PrometheusOperator::V1alpha1::HTTPConfig';
k8s message      => Str;
k8s monospace    => Bool;
k8s priority     => Str;
k8s retry        => Str, { pattern => qr/^(([0-9]+)y)?(([0-9]+)w)?(([0-9]+)d)?(([0-9]+)h)?(([0-9]+)m)?(([0-9]+)s)?(([0-9]+)ms)?$/ };
k8s sendResolved => Bool;
k8s sound        => Str;
k8s title        => Str;
k8s token        => 'Core::V1::SecretKeySelector';
k8s tokenFile    => Str;
k8s ttl          => Str, { pattern => qr/^(0|(([0-9]+)y)?(([0-9]+)w)?(([0-9]+)d)?(([0-9]+)h)?(([0-9]+)m)?(([0-9]+)s)?(([0-9]+)ms)?)$/ };
k8s url          => Str;
k8s urlTitle     => Str;
k8s userKey      => 'Core::V1::SecretKeySelector';
k8s userKeyFile  => Str;

=attr device

device defines the name of a specific device to send the notification to.
If not specified, the notification is sent to all user's devices.

=cut

=attr expire

expire defines how long your notification will continue to be retried for,
unless the user acknowledges the notification. Only applies to priority 2 notifications.

=cut

=attr html

html defines whether notification message is HTML or plain text.
When true, the message can include HTML formatting tags.
html and monospace formatting are mutually exclusive.

=cut

=attr httpConfig

httpConfig defines the HTTP client configuration for Pushover API requests.

=cut

=attr message

message defines the notification message content.
This is the main body text of the Pushover notification.

=cut

=attr monospace

monospace optional HTML/monospace formatting for the message, see https://pushover.net/api#html
html and monospace formatting are mutually exclusive.

=cut

=attr priority

priority defines the notification priority level.
See https://pushover.net/api#priority for valid values and behavior.

=cut

=attr retry

retry defines how often the Pushover servers will send the same notification to the user.
Must be at least 30 seconds. Only applies to priority 2 notifications.

=cut

=attr sendResolved

sendResolved defines whether or not to notify about resolved alerts.

=cut

=attr sound

sound defines the name of one of the sounds supported by device clients.
This overrides the user's default sound choice for this notification.

=cut

=attr title

title defines the notification title displayed in the Pushover message.
This appears as the bold header text in the notification.

=cut

=attr token

token defines the secret's key that contains the registered application's API token.
See https://pushover.net/apps for application registration.
The secret needs to be in the same namespace as the AlertmanagerConfig
object and accessible by the Prometheus Operator.
Either `token` or `tokenFile` is required.

=cut

=attr tokenFile

tokenFile defines the token file that contains the registered application's API token.
See https://pushover.net/apps for application registration.
Either `token` or `tokenFile` is required.
It requires Alertmanager >= v0.26.0.

=cut

=attr ttl

ttl defines the time to live for the alert notification.
This determines how long the notification remains active before expiring.

=cut

=attr url

url defines a supplementary URL shown alongside the message.
This creates a clickable link within the Pushover notification.

=cut

=attr urlTitle

urlTitle defines a title for the supplementary URL.
If not specified, the raw URL is shown instead.

=cut

=attr userKey

userKey defines the secret's key that contains the recipient user's user key.
The secret needs to be in the same namespace as the AlertmanagerConfig
object and accessible by the Prometheus Operator.
Either `userKey` or `userKeyFile` is required.

=cut

=attr userKeyFile

userKeyFile defines the user key file that contains the recipient user's user key.
Either `userKey` or `userKeyFile` is required.
It requires Alertmanager >= v0.26.0.

=cut

1;
