package IO::K8s::PrometheusOperator::V1alpha1::PagerDutyLinkConfig;
# ABSTRACT: PagerDutyLinkConfig attaches text links to an incident
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s alt  => Str;
k8s href => Str;

=attr alt

alt defines the text that describes the purpose of the link, and can be used as the link's text.

=cut

=attr href

href defines the URL of the link to be attached

=cut

1;
