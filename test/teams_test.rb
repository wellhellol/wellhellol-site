require_relative "test_helper"

# The tech page shares the audience layout, so it keeps its own sections.
class TeamsTest < Minitest::Test
  include BuiltSite

  def setup
    @html = page("for-teams-x4k8/index.html")
    @copy = data("tech")
  end

  def test_keeps_its_steps_terms_and_more_ways_section
    assert_includes @html, %(<ol class="steps">)
    assert_includes @html, %(class="terms")
    assert_includes @html, html(@copy["headings"]["also"])
  end

  def test_package_cards_keep_their_includes
    @copy["packages"].each do |item|
      item["includes"].each { |line| assert_includes @html, html(line) }
    end
  end

  def test_skips_the_shops_only_sections
    %w[promises closing process quote-card].each do |css_class|
      refute_includes @html, %(class="#{css_class})
    end
  end
end
