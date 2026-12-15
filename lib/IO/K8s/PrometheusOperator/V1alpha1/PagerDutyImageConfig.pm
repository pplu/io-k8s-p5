package IO::K8s::PrometheusOperator::V1alpha1::PagerDutyImageConfig;
# ABSTRACT: PagerDutyImageConfig attaches images to an incident
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s alt  => Str;
k8s href => Str;
k8s src  => Str;

=attr alt

alt is the optional alternative text for the image.

=cut

=attr href

href defines the optional URL; makes the image a clickable link.

=cut

=attr src

src of the image being attached to the incident

=cut

1;
