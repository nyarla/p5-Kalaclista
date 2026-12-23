#!/usr/bin/env perl

use v5.42;
use utf8;

use Test2::Util::Importer 'Test2::Tools::Subtest' => 'subtest_buffered' => { -as => 'subtest' };
use Test2::Tools::Basic   qw(done_testing);
use Test2::Tools::Compare qw(is);
use Test2::Tools::Class   qw(isa_ok);

use Kalaclista::Path;
use Kalaclista::Context::Path;

my $anchor  = qr{^t$};
my $path    = Kalaclista::Path->detect($anchor);
my $context = Kalaclista::Context::Path->detect($anchor);

isa_ok $context, ['Kalaclista::Context::Path'], 'The `detect` class method returns an instance of Kalaclista::Context::Path.';

subtest root => sub {
  is $context->root->path, $path->path, 'The root directory is the root detected by Kalaclista::Path->detect().';
};

subtest dist => sub {
  is $context->dist->path, $path->child('public')->path, 'The dist directory is the `public` subdirectory of the root directory.';
};

subtest cache => sub {
  is $context->cache->path, $path->child('cache')->path, 'The dist directory is the `cache` subdirectory of the root directory.';
};

subtest src => sub {
  is $context->src->path, $path->child('src')->path, 'The dist directory is the `src` subdirectory of the root directory.';
};

done_testing;
