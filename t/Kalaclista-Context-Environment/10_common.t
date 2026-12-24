#!/usr/bin/env perl

use v5.42;
use utf8;

use Test2::Util::Importer 'Test2::Tools::Subtest' => 'subtest_buffered' => { -as => 'subtest' };
use Test2::Tools::Basic   qw(ok done_testing);
use Test2::Tools::Compare qw(is);

use Kalaclista::Context::Environment;

subtest production => sub {
  local $ENV{'KALACLISTA_ENV'} = 'production';

  my $env = Kalaclista::Context::Environment->detect;

  ok $env->production,   'Detect as production environment.';
  ok !$env->staging,     'This is not the staging environment.';
  ok !$env->development, 'This is not the development environment.';
  ok !$env->test,        'This is not the test environment.';
  ok !$env->unknown,     'This is not the unknown environment.';

  is $env->env, 'production', 'The env accessor has the correct value.';
};

subtest staging => sub {
  local $ENV{'KALACLISTA_ENV'} = 'staging';

  my $env = Kalaclista::Context::Environment->detect;

  ok !$env->production,  'This is not production environment.';
  ok $env->staging,      'Detect as staging environment.';
  ok !$env->development, 'This is not the development environment.';
  ok !$env->test,        'This is not the test environment.';
  ok !$env->unknown,     'This is not the unknown environment.';

  is $env->env, 'staging', 'The env accessor has the correct value.';
};

subtest development => sub {
  local $ENV{'KALACLISTA_ENV'} = 'development';

  my $env = Kalaclista::Context::Environment->detect;

  ok !$env->production, 'This is not production environment.';
  ok !$env->staging,    'This is not the staging environment.';
  ok $env->development, 'Detect as development environment.';
  ok !$env->test,       'This is not the test environment.';
  ok !$env->unknown,    'This is not the unknown environment.';

  is $env->env, 'development', 'The env accessor has the correct value.';
};

subtest test => sub {
  local $ENV{'KALACLISTA_ENV'} = 'test';

  my $env = Kalaclista::Context::Environment->detect;

  ok !$env->production,  'This is not production environment.';
  ok !$env->staging,     'This is not the staging environment.';
  ok !$env->development, 'This is not the development environment.';
  ok $env->test,         'Detect as test environment.';
  ok !$env->unknown,     'This is not the unknown environment.';

  is $env->env, 'test', 'The env accessor has the correct value.';
};

subtest unknown => sub {
  local $ENV{'KALACLISTA_ENV'} = 'unsupported value';

  my $env = Kalaclista::Context::Environment->detect;

  ok !$env->production,  'This is not production environment.';
  ok !$env->staging,     'This is not the staging environment.';
  ok !$env->development, 'This is not the development environment.';
  ok !$env->test,        'This is not the test environment.';
  ok $env->unknown,      'Detect as unknown environment.';

  is $env->env, 'unknown', 'The env accessor has the correct value.';
};

subtest auto_detect => sub {
  my $env = Kalaclista::Context::Environment->detect;

  ok !$env->production,  'This is not production environment.';
  ok !$env->staging,     'This is not the staging environment.';
  ok !$env->development, 'This is not the development environment.';
  ok $env->test,         'Detect as test environment.';
  ok !$env->unknown,     'This is not the unknown environment.';

  is $env->env, 'test', 'The env accessor has the correct value.';
};

done_testing;
