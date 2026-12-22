use v5.42;
use utf8;

use feature      qw(class);
use experimental qw(class);

class Kalaclista::Context::Environment {
  field $env : param;

  sub detect {
    my $class = shift;

    if ( !exists $ENV{'KALACLISTA_ENV'} || !defined $ENV{'KALACLISTA_ENV'} ) {
      return $class->new( env => ( exists $ENV{'HARNESS_ACTIVE'} ? 'test' : 'development' ) );
    }

    my @entries = qw(production staging development test);
    my ($env) = ( grep { $ENV{'KALACLISTA_ENV'} eq $_ } @entries );

    if ( !defined $env ) {
      $env = 'unknown';
    }

    return Kalaclista::Context::Environment->new( env => $env );
  }

  method production  { $env eq 'production' }
  method staging     { $env eq 'staging' }
  method development { $env eq 'development' }
  method test        { $env eq 'test' }
  method unknown     { $env eq 'unknown' }
}

=encoding utf8

=head1 NAME

Kalaclista::Context::Environment - Detect the runtime environment

=head1 SYNOPSIS

  use Kalaclista::Context::Environment;

  my $env = Kalaclista::Context::Environment->detect;

  my $bool = $env->production # whether this environment is production or not

=head1 CLASS METHOD

=head2 detect

  my $env = Kalaclista::Context::Environment->detect;

Detect the runtime environment.

This class method detects the runtime environment from C<KALACLISTA_ENV>.

C<KALACLISTA_ENV> supports these values: C<production>, C<staging>, C<development>, or C<test>.

If C<KALACLISTA_ENV> has an unsupported value, this class method sets the detected environment to C<unknown>.

=head1 INSTANCE METHOD

=head2 production, staging, development, test, or unknown

  my $is_production = $env->production;
  my $is_staging = $env->staging;
  my $is_development = $env->development;
  my $is_test = $env->test;

Returns a boolean value whether the environment matches a specific one.

=head1 AUTHOR

OKAMURA Naoki a.k.a nyarla / kalaclista E<lt>me@nyarla.jpE<gt>

=head1 LICENSE

SPDX-License-Identifier: ISC

Copyright 2022 OKAMURA Naoki.

Permission to use, copy, modify, and /or distribute this software for any purpose with or without fee is hereby granted, provided that the above copyright notice and this permission notice appear in all copies.

THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.

=cut
