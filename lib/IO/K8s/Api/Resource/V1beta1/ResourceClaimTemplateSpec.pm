package IO::K8s::Api::Resource::V1beta1::ResourceClaimTemplateSpec;
# ABSTRACT: ResourceClaimTemplateSpec contains the metadata and fields for a ResourceClaim.
our $VERSION = '1.115';
use IO::K8s::Resource;

=description

ResourceClaimTemplateSpec contains the metadata and fields for a ResourceClaim.

=cut

k8s metadata => 'Meta::V1::ObjectMeta';

=attr metadata

ObjectMeta may contain labels and annotations that will be copied into the ResourceClaim when creating it. No other fields are allowed and will be rejected during validation.

=cut

k8s spec => 'Resource::V1beta1::ResourceClaimSpec';

=attr spec

Spec for the ResourceClaim. The entire content is copied unchanged into the ResourceClaim that gets created from this template. The same fields as in a ResourceClaim are also valid here.

=cut

1;
