package IO::K8s::Api::Apiserverinternal::V1alpha1::ServerStorageVersion;
# ABSTRACT: An API server instance reports the version it can decode and the version it encodes objects to when persisting objects in the backend.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s apiServerID => Str, 'required';

=attr apiServerID

apiServerID is the ID of the reporting API server.

=cut

k8s decodableVersions => [Str], 'required';

=attr decodableVersions

decodableVersions are the encoding versions the API server can handle to decode. The API server can decode objects encoded in these versions. The encodingVersion must be included in the decodableVersions.

=cut

k8s encodingVersion => Str, 'required';

=attr encodingVersion

encodingVersion the API server encodes the object to when persisting it in the backend (e.g., etcd).

=cut

k8s servedVersions => [Str];

=attr servedVersions

servedVersions lists all versions the API server can serve. DecodableVersions must include all ServedVersions.

=cut

1;
