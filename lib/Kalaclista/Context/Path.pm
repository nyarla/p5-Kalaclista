use v5.42;
use utf8;

use feature      qw(class state);
use experimental qw(class);

use Kalaclista::Path;
use Carp qw();

class Kalaclista::Context::Path {
  field $root  : param : reader;
  field $dist  : param : reader;
  field $cache : param : reader;
  field $src   : param : reader;

  sub detect {
    my $class  = shift;
    my $anchor = shift;

    state $global;
    return $global if defined $global;

    if ( !defined $anchor ) {
      Carp::confess "The global context has not been initialized.";
    }

    my $root  = Kalaclista::Path->detect($anchor);
    my $dist  = $root->child('public');
    my $cache = $root->child('cache');
    my $src   = $root->child('src');

    $global = Kalaclista::Context::Path->new(
      root  => $root,
      dist  => $dist,
      cache => $cache,
      src   => $src,
    );

    return $global;
  }
}

=head1 NAME

Kalaclista::Context::Path - The global context for file paths.

=head1 SYNOPSIS

  # with initialization
  my $ancker  = qr/public/;
  my $path    = Kalaclista::Context::Path->detect($ancher);

  # without initialization
  my $path = Kalaclista::Path->detect;

=head1 CLASS METHOD

=head2 detect

  # with initialization
  my $path = Kalaclista::Context::Path->detect(qr/public/);
  
  # after initialization
  my $path = Kalaclista::Context::Path->detect;

=head1 INSTANCE PROPERTIES

These properties return L<Kalaclista::Path> instances.

=head2 root

  my $rootdir = $path->root;

Project root directory.

=head2 dist

  my $distdir = $path->dist;

Public directory for deployment.

=head2 cache

  my $cachedir = $path->cache;

Temporary directory for caching files.

  my $srcdir = $path->src;

=head2 src

Source file directory.

=head1 AUTHOR

OKAMURA Naoki a.k.a nyarla / kalaclista E<lt>me@nyarla.jpE<gt>

=head1 LICENSE

SPDX-License-Identifier: ISC

Copyright 2022 OKAMURA Naoki.

Permission to use, copy, modify, and /or distribute this software for any purpose with or without fee is hereby granted, provided that the above copyright notice and this permission notice appear in all copies.

THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.

=cut
