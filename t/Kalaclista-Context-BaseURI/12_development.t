#!/usr/bin/env perl

use v5.42;
use utf8;

use Test2::Util::Importer 'Test2::Tools::Subtest' => 'subtest_buffered' => { -as => 'subtest' };
use Test2::Tools::Basic   qw(done_testing);
use Test2::Tools::Compare qw(is);
use Test2::Tools::Class   qw(isa_ok);

use Kalaclista::Context::BaseURI;

my $env  = 'development';
my %URIs = (
  production  => 'https://www.example.com',
  staging     => 'https://staging.example.com',
  development => 'http://localhost:1313',
  test        => 'https://test.example.com',
  unknown     => 'https://unknown.example.com',
);

subtest $env => sub {
  local $ENV{'KALACLISTA_ENV'} = $env;

  my $baseURI = Kalaclista::Context::BaseURI->dispatch(%URIs);

  isa_ok $baseURI->baseURI, ['URI::Fast'], 'The baseURI method returns a URI::Fast instance.';
  is $baseURI->baseURI->to_string, $URIs{$env}, "The baseURI method returns the ${env} URL.";

  isa_ok $baseURI->href('/foo'), ['URI::Fast'], 'The href method returns a URI::Fast instance.';
  is $baseURI->href('/foo')->to_string, $URIs{$env} . '/foo', 'The href method returns the path to `/foo`.';
};

done_testing;
