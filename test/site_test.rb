require_relative "test_helper"

class SiteTest < Minitest::Test
  include BuiltSite

  def test_builds_the_home_page
    assert File.exist?(output_path("index.html"))
  end
end
