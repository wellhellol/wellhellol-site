require_relative "test_helper"

class HeaderTest < Minitest::Test
  include BuiltSite

  LAYOUT_PAGES = %w[
    index.html projects/index.html rates-q7m4/index.html
    for-shops-m2r6/index.html for-teams-x4k8/index.html 404.html 500.html
  ].freeze

  HOME_TITLE = "L Abinante, software engineer in Portland, Oregon".freeze
  HIDDEN_PAGES = %w[rates-q7m4/index.html for-shops-m2r6/index.html for-teams-x4k8/index.html].freeze

  def header(path)
    page(path)[%r{<header class="top">.*?</header>}m]
  end

  def test_every_page_links_to_projects_from_its_nav
    LAYOUT_PAGES.each do |path|
      assert_match %r{<nav[^>]*aria-label="[^"]+"[^>]*>.*<a[^>]*href="/projects/"}m, header(path), path
    end
  end

  def test_header_keeps_the_name_and_email_beside_projects
    nav = header("index.html")
    assert_match %r{<a class="name" href="/">L Abinante</a>}, nav
    assert_match %r{<a href="/projects/">Projects</a>}, nav
    assert_match %r{<nav[^>]*>.*<a href="mailto:l@wellhellol\.com">l@wellhellol\.com</a>}m, nav
  end

  def test_marks_projects_as_current_only_on_the_projects_page
    assert_match %r{<a[^>]*href="/projects/"[^>]*aria-current="page"}, header("projects/index.html")
    refute_includes header("index.html"), "aria-current"
  end

  def test_other_pages_keep_their_titles_and_noindex
    (["index.html"] + HIDDEN_PAGES).each do |path|
      assert_includes page(path), "<title>#{HOME_TITLE}</title>", path
      assert_includes page(path), %(<meta property="og:title" content="L Abinante, software engineer" />), path
    end

    HIDDEN_PAGES.each do |path|
      assert_includes page(path), %(<meta name="robots" content="noindex, nofollow" />), path
    end
  end
end
