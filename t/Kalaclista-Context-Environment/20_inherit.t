#!/usr/bin/env perl

use v5.42;
use utf8;

use feature      qw(class);
use experimental qw(class);

use Test2::Util::Importer 'Test2::Tools::Subtest' => 'subtest_buffered' => { -as => 'subtest' };
use Test2::Tools::Class qw(isa_ok);
use Test2::Tools::Basic qw(done_testing);

use Kalaclista::Context::Environment;

class NewContext::Env : isa(Kalaclista::Context::Environment) { }

subtest isa => sub {
  my $env = NewContext::Env->detect;

  isa_ok $env, ['NewContext::Env'], 'Kalaclista::Context::Environment is an inheritable';
};

done_testing;
