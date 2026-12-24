use v5.42;
use utf8;

use feature      qw(class state);
use experimental qw(class);

use Carp ();

use URI::Fast;

use Kalaclista::Context::Environment;

class Kalaclista::Context::BaseURI {
  field $baseURI : param;

  sub dispatch {
    my $class    = shift;
    my %baseURIs = @_;

    state $global;
    return $global if defined $global;

    if ( keys %baseURIs == 0 ) {
      Carp::confess "The global baseURI has not been initialized.";
    }

    my $env     = Kalaclista::Context::Environment->detect->env;
    my $baseURI = exists $baseURIs{$env} ? $baseURIs{$env} : undef;

    if ( !defined $baseURI ) {
      Carp::confess "The global baseURI is not defined.";
    }

    $global = $class->new( baseURI => URI::Fast->new($baseURI) );
    return $global;
  }

  method baseURI { $baseURI->clone }

  method href ( $path = "/" ) {
    my $new = $baseURI->clone;
    $new->path($path);

    return $new;
  }
}

=head1 NAME

Kalaclista::Context::BaseURI - The global context for baseURIs  

=head1 SYNOPSYS

  use Kalaclista::Context::BaseURI;

  my $baseURI = Kalaclista::Context::BaseURI->dispatch(
    production  => 'https://example.com',
    staging     => 'https://staging.example.com',
    development => 'http://localhost:1313',
    test        => 'https://example.com',
  );

  my $href = $baseURI->href('/foo/bar');

=head1 CLASS METHOD

=head2 dispatch

  my $baseURI = Kalaclista::Context::BaseURI->dispatch(
    production  => 'https://example.com',
    staging     => 'https://staging.example.com',
    development => 'http://localhost:1313',
    test        => 'https://example.com',
  );

Dispatches the baseURI based on C<KALACLISTA_ENV>.

The argument should be a C<%hash> and must include these keys: C<production>, C<staging>, C<development>, C<test> and C<unknown>.

=head1 INSTANCE METHODS

=head2 baseURI

  my $url = $baseURI->baseURI;

Gets a L<URI::Fast> instance for the root URL.

=head2 href

  my $path = '/foo';
  my $href = $baseURI->href($path);

Returns a L<URI::Fast> instance for C<$path> from the root URL.

=head1 AUTHOR

OKAMURA Naoki a.k.a nyarla / kalaclista E<lt>me@nyarla.jpE<gt>

=head1 LICENSE

SPDX-License-Identifier: ISC

Copyright 2022 OKAMURA Naoki.

Permission to use, copy, modify, and /or distribute this software for any purpose with or without fee is hereby granted, provided that the above copyright notice and this permission notice appear in all copies.

THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.

=cut
