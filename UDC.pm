package Mo::utils::UDC;

use base qw(Exporter);
use strict;
use warnings;

use Business::UDC;
use Error::Pure qw(err);
use Readonly;

Readonly::Array our @EXPORT_OK => qw(check_udc);

our $VERSION = 0.01;

sub check_udc {
	my ($self, $key) = @_;

	_check_key($self, $key) && return;

	my $value = $self->{$key};
	my $udc = Business::UDC->new($value);
	if (! $udc->is_valid) {
		err "Parameter '".$key."' doesn't contain valid Universal Decimal Classification string.",
			'Value', $value,
			'Error', $udc->error,
		;
	}

	return;
}

sub _check_key {
	my ($self, $key) = @_;

	if (! exists $self->{$key} || ! defined $self->{$key}) {
		return 1;
	}

	return 0;
}

1;

__END__
