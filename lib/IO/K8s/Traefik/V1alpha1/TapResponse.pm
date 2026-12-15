package IO::K8s::Traefik::V1alpha1::TapResponse;
# ABSTRACT: Response defines where and how the response records are sent.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s maxRecordBodySize   => Int, { minimum => -1 };
k8s path                => Str;
k8s recordBody          => Bool;
k8s rejectOnRecordError => Bool;
k8s requestHeaders      => [Str];
k8s service             => '+IO::K8s::Traefik::V1alpha1::Service';
k8s timeout             => IntOrStr, { pattern => "^([0-9]+(ns|us|\x{b5}s|ms|s|m|h)?)+\$" };

=attr maxRecordBodySize

MaxRecordBodySize defines the maximum number of body bytes in a record.
A larger body is cut in the record, which is flagged as truncated.
The recorded body is held in memory, so it bounds the memory used for the body.
It has no default, and must be set when recordBody is set.
A negative value means no limit.

=cut

=attr path

Path defines the path of the requests sending the records to the service.
Default is `/`.

=cut

=attr recordBody

RecordBody defines whether the body is part of the records.
Default is `false`.

=cut

=attr rejectOnRecordError

RejectOnRecordError defines whether the record is sent before the data it describes is handed over:
the request record before the request reaches the backend,
and the response record before the response reaches the client.
When the record cannot be sent, the request is rejected with an Internal Server Error.
Default is `false`.

=cut

=attr requestHeaders

RequestHeaders defines the request headers described in the records, along with the request line.
It allows a response record to be understood, and correlated, without the matching request record.

=cut

=attr service

Service defines the reference to a Kubernetes Service the records are sent to.

=cut

=attr timeout

Timeout defines the maximum duration allowed to send a record.
The value of timeout should be provided in seconds or as a valid duration format,
see https://pkg.go.dev/time#ParseDuration.
Default is `10s`.

=cut

1;
