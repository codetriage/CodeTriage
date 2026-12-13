# frozen_string_literal: true

require "test_helper"

class LabelTest < ActiveSupport::TestCase
  test "#repos returns the repos that have the label" do
    repo = repos(:rails_rails)
    label = Label.create!(name: "hacktoberfest")
    RepoLabel.create!(repo: repo, label: label)

    assert_equal [repo], label.repos.to_a
  end
end
