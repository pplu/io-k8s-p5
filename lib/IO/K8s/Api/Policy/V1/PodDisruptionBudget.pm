package IO::K8s::Api::Policy::V1::PodDisruptionBudget;
# ABSTRACT: PodDisruptionBudget is an object to define the max disruption that can be caused to a collection of pods
our $VERSION = '1.115';
use IO::K8s::APIObject;
with 'IO::K8s::Role::Namespaced';

=description

PodDisruptionBudget is an object to define the max disruption that can be caused to a collection of pods

This is a Kubernetes API object. See L<IO::K8s::Role::APIObject> for
C<metadata>, C<api_version()>, and C<kind()>.


=cut

k8s spec => 'Policy::V1::PodDisruptionBudgetSpec';

=attr spec

spec is the specification of the desired behavior of the PodDisruptionBudget.

=cut

k8s status => 'Policy::V1::PodDisruptionBudgetStatus';

=attr status

status is the most recently observed status of the PodDisruptionBudget.

=cut
=seealso

L<https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.37/#poddisruptionbudget-v1-policy.k8s.io>


=cut
1;
