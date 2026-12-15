package IO::K8s::PrometheusOperator::V1alpha1::TelegramConfig;
# ABSTRACT: TelegramConfig configures notifications via Telegram.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s apiURL               => Str, { pattern => qr/^https?:\/\/.+$/ };
k8s botToken             => 'Core::V1::SecretKeySelector';
k8s botTokenFile         => Str;
k8s chatID               => Int, { required => 'schema' };
k8s disableNotifications => Bool;
k8s httpConfig           => '+IO::K8s::PrometheusOperator::V1alpha1::HTTPConfig';
k8s message              => Str;
k8s messageThreadID      => Int;
k8s parseMode            => Str, { enum => [qw(MarkdownV2 Markdown HTML)] };
k8s sendResolved         => Bool;

=attr apiURL

apiURL defines the Telegram API URL, e.g. https://api.telegram.org.
If not specified, the default Telegram API URL will be used.

=cut

=attr botToken

botToken defines the Telegram bot token. It is mutually exclusive with `botTokenFile`.
The secret needs to be in the same namespace as the AlertmanagerConfig
object and accessible by the Prometheus Operator.
Either `botToken` or `botTokenFile` is required.

=cut

=attr botTokenFile

botTokenFile defines the file to read the Telegram bot token from.
It is mutually exclusive with `botToken`.
Either `botToken` or `botTokenFile` is required.
It requires Alertmanager >= v0.26.0.

=cut

=attr chatID

chatID defines the Telegram chat ID where messages will be sent.
This can be a user ID, group ID, or channel ID (with @ prefix for public channels).

=cut

=attr disableNotifications

disableNotifications controls whether Telegram notifications are sent silently.
When true, users will receive the message without notification sounds.

=cut

=attr httpConfig

httpConfig defines the HTTP client configuration for Telegram API requests.

=cut

=attr message

message defines the message template for the Telegram notification.
This is the content that will be sent to the specified chat.

=cut

=attr messageThreadID

messageThreadID defines the Telegram Group Topic ID for threaded messages.
This allows sending messages to specific topics within Telegram groups.
It requires Alertmanager >= 0.26.0.

=cut

=attr parseMode

parseMode defines the parse mode for telegram message formatting.
Valid values are "MarkdownV2", "Markdown", and "HTML".
This determines how text formatting is interpreted in the message.

=cut

=attr sendResolved

sendResolved defines whether or not to notify about resolved alerts.

=cut

1;
