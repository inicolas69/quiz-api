# frozen_string_literal: true

desc "Run RuboCop"
task :rubocop do
  sh "bin/rubocop"
end

namespace :rubocop do
  desc "Run RuboCop with auto-correct"
  task :auto_correct do
    sh "bin/rubocop -a"
  end

  desc "Run RuboCop with auto-correct (safe + unsafe)"
  task :auto_correct_all do
    sh "bin/rubocop -A"
  end

  desc "Generate .rubocop_todo.yml"
  task :auto_gen_config do
    sh "bin/rubocop --auto-gen-config"
  end

  desc "Run RuboCop on changed files only"
  task :changed do
    changed_files = `git diff --name-only --diff-filter=ACM | grep '\\.rb$'`.split("\n")
    if changed_files.any?
      sh "bin/rubocop #{changed_files.join(' ')}"
    else
      puts "No Ruby files changed"
    end
  end
end
