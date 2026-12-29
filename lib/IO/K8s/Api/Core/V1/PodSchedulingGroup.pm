package IO::K8s::Api::Core::V1::PodSchedulingGroup;
# ABSTRACT: PodSchedulingGroup is used to associate a Pod with the PodGroup runtime instance it belongs to for gang-scheduling purposes.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s podGroupName => Str;

=attr podGroupName

PodGroupName specifies the name of the standalone PodGroup object that represents the runtime instance of this group. Must be a DNS subdomain.

=cut

1;
