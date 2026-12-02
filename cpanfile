requires 'Moo', '2.000000';
requires 'Type::Tiny', '2.000000';
requires 'Types::Standard';
requires 'JSON::MaybeXS', '1.004000';
requires 'Module::Runtime';
requires 'YAML::PP';
requires 'Scalar::Util';
requires 'Sub::Util', '1.40';
requires 'Import::Into';
requires 'Package::Stash';
requires 'namespace::clean';
requires 'Net::IP';
# croak ends its messages with a full stop, as die does, from 1.25 on
# (perl 5.14 ships 1.20).
requires 'Carp', '1.25';

on 'test' => sub {
    # subtest without a plan of its own (perl 5.10 ships 0.92)
    requires 'Test::More', '0.98';
    requires 'Test::Exception';
    requires 'Test::Deep';
    requires 'Path::Tiny';
};

on 'develop' => sub {
    requires 'Path::Tiny';
};
