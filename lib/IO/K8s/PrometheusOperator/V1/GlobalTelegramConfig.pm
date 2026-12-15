package IO::K8s::PrometheusOperator::V1::GlobalTelegramConfig;
# ABSTRACT: telegram defines the default Telegram config
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s apiURL       => Str, { pattern => qr/^(http|https):\/\/.+$/ };
k8s botToken     => 'Core::V1::SecretKeySelector';
k8s botTokenFile => Str;

=attr apiURL

apiURL defines he default Telegram API URL.

It requires Alertmanager >= v0.24.0.

=cut

=attr botToken

botToken represents the bot token configuration for Telegram.
It is mutually exclusive with `botTokenFile`.
It requires Alertmanager >= v0.31.0.

=cut

=attr botTokenFile

botTokenFile defines the file to read the Telegram bot token from.
It is mutually exclusive with `botToken`.
It requires Alertmanager >= v0.31.0.

=cut

1;
