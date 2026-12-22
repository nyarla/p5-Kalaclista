#!/usr/bin/env perl

use v5.42;
use utf8;

use Test2::Util::Importer 'Test2::Tools::Subtest' => 'subtest_buffered' => { -as => 'subtest' };
use Test2::Tools::Basic qw(ok done_testing);

use Kalaclista::Context::Environment;

subtest production => sub {
  local $ENV{'KALACLISTA_ENV'} = 'production';

  my $env = Kalaclista::Context::Environment->detect;

  ok $env->production,   'Detect as production environment.';
  ok !$env->staging,     'This is not the staging environment.';
  ok !$env->development, 'This is not the development environment.';
  ok !$env->test,        'This is not the test environment.';
  ok !$env->unknown,     'This is not the unknown environment.';
};

subtest staging => sub {
  local $ENV{'KALACLISTA_ENV'} = 'staging';

  my $env = Kalaclista::Context::Environment->detect;

  ok !$env->production,  'This is not production environment.';
  ok $env->staging,      'Detect as staging environment.';
  ok !$env->development, 'This is not the development environment.';
  ok !$env->test,        'This is not the test environment.';
  ok !$env->unknown,     'This is not the unknown environment.';
};

subtest development => sub {
  local $ENV{'KALACLISTA_ENV'} = 'development';

  my $env = Kalaclista::Context::Environment->detect;

  ok !$env->production, 'This is not production environment.';
  ok !$env->staging,    'This is not the staging environment.';
  ok $env->development, 'Detect as development environment.';
  ok !$env->test,       'This is not the test environment.';
  ok !$env->unknown,    'This is not the unknown environment.';

};

subtest test => sub {
  local $ENV{'KALACLISTA_ENV'} = 'test';

  my $env = Kalaclista::Context::Environment->detect;

  ok !$env->production,  'This is not production environment.';
  ok !$env->staging,     'This is not the staging environment.';
  ok !$env->development, 'This is not the development environment.';
  ok $env->test,         'Detect as test environment.';
  ok !$env->unknown,     'This is not the unknown environment.';
};

subtest test => sub {
  local $ENV{'KALACLISTA_ENV'} = 'unsupported value';

  my $env = Kalaclista::Context::Environment->detect;

  ok !$env->production,  'This is not production environment.';
  ok !$env->staging,     'This is not the staging environment.';
  ok !$env->development, 'This is not the development environment.';
  ok !$env->test,        'This is not the test environment.';
  ok $env->unknown,      'Detect as unknown environment.';
};

subtest auto_detect => sub {
  my $env = Kalaclista::Context::Environment->detect;

  ok !$env->production,  'This is not production environment.';
  ok !$env->staging,     'This is not the staging environment.';
  ok !$env->development, 'This is not the development environment.';
  ok $env->test,         'Detect as test environment.';
  ok !$env->unknown,     'This is not the unknown environment.';
};

done_testing;
