require_relative "test_helper"

class ResumeTest < Minitest::Test
  include BuiltSite

  def setup
    @html = page("resume/index.html")
    @resume = data("resume")
  end

  def test_leads_with_stripe_github_and_recast
    companies = @html.scan(%r{<h4>(.*?)</h4>}m).flatten
    assert_equal %w[Stripe GitHub Recast], companies.first(3)
  end

  def test_shows_every_job
    (@resume["selected"] + @resume["more"]).each do |job|
      assert_includes @html, html(job["company"])
      assert_includes @html, html(job["years"])
      assert_includes @html, html(job["body"])
    end
  end

  def test_leaves_no_year_without_a_job
    covered = (@resume["selected"] + @resume["more"]).flat_map do |job|
      first, last = job["years"].scan(/\d{4}/).map(&:to_i)
      last ||= job["years"].end_with?("now") ? Date.today.year : first
      (first..last).to_a
    end

    assert_empty (2013..Date.today.year).to_a - covered
  end

  def test_has_an_email_button_and_its_own_title
    assert_match %r{<a class="cta" href="mailto:l@wellhellol\.com">}, @html
    assert_includes @html, "<title>#{html("L Abinante's resume")}</title>"
  end

  def test_every_page_header_links_to_it
    %w[index.html projects/index.html resume/index.html].each do |path|
      assert_includes element(page(path), "header", "top"), %(href="/resume/"), path
    end
    assert_match %r{<a href="/resume/" aria-current="page">}, @html
  end

  def test_stays_indexable
    refute_includes @html, %(name="robots")
  end
end
