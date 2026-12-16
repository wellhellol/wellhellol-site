require_relative "test_helper"

# The hidden small-business page, sent to shops by direct link.
class ShopsTest < Minitest::Test
  include BuiltSite

  PATH = "for-shops-m2r6/index.html".freeze

  def setup
    @html = page(PATH)
    @copy = data("small_business")
    @packages = data("services")[1]["items"]
  end

  def test_stays_unlinked_from_the_home_page
    refute_includes page("index.html"), "for-shops-m2r6"
  end

  def test_hero_has_a_second_line_and_the_booking_button
    hero = element(@html, "section", "hero")

    assert_includes hero, html(@copy["intro"])
    assert_includes hero, html(@copy["subintro"])
    assert_match %r{<a class="cta" href="mailto:[^"]+">#{Regexp.escape(html(@copy["cta"]))}</a>}, hero
  end

  def test_promises_strip_sits_under_the_hero_with_every_promise
    sections = @html.scan(%r{<section class="([^"]*)"}).flatten
    assert_equal "promises", sections[1]

    strip = element(@html, "section", "promises")
    assert_equal 3, @copy["promises"].size
    @copy["promises"].each do |promise|
      assert_includes strip, html(promise["title"])
      assert_includes strip, html(promise["body"])
    end
  end

  def test_each_package_card_shows_label_title_price_timeline_and_body
    cards = @html.scan(%r{<article class="card package[^"]*">.*?</article>}m)
    assert_equal @packages.size + 1, cards.size

    @packages.zip(cards).each do |item, card|
      %w[label title price timeline body].each do |field|
        assert_includes card, html(item[field]), "#{item["title"]} #{field}"
      end
      refute_includes card, "<ul>", "#{item["title"]} keeps its includes for the pricing page"
    end
  end

  def test_packages_have_a_starting_prices_note
    assert_includes @html, html(@copy["packages_note"])
  end

  def test_smaller_one_offs_close_out_the_package_grid
    card = @html.scan(%r{<article class="card package[^"]*">.*?</article>}m).last

    assert_includes card, "package-also"
    assert_includes card, html(@copy["also_card"]["label"])
    assert_includes card, html(@copy["also_card"]["title"])
    @copy["also"].each do |item|
      assert_includes card, html(item["title"])
      assert_includes card, html(item["price"])
      assert_includes card, html(item["body"])
    end
  end

  def test_section_headings_drop_the_separate_bigger_builds_section
    headings = @html.scan(%r{<h2[^>]*>(.*?)</h2>}m).flatten.map { |heading| heading.gsub(/<[^>]+>/, "").strip }
    expected = [@copy["headings"]["packages"], @copy["headings"]["proof"], @copy["headings"]["steps"], @copy["closing"]["heading"]]

    assert_equal expected.map { |heading| html(heading) }, headings
  end

  def test_proof_lists_four_jobs_beside_a_quote
    proof = element(@html, "div", "proof")
    assert_equal 4, @copy["proof"].size
    assert_equal 4, proof.scan(%r{<li class="job">}).size

    quote = element(@html, "figure", "quote-card")
    assert_includes quote, html(@copy["quote"]["text"])
    assert_includes quote, html(@copy["quote"]["who"])
    assert_includes @html, html(@copy["tools"])
  end

  def test_working_together_shows_four_numbered_columns_and_payment_note
    process = element(@html, "ol", "process")
    assert_equal 4, process.scan(%r{<li class="job">}).size

    @copy["process"].each do |step|
      assert_includes process, html(step["title"])
      assert_includes process, html(step["body"])
    end
    assert_includes @html, html(@copy["process_note"])
    refute_includes @html, %(class="terms")
  end

  def test_closes_with_a_tinted_call_to_action_band
    band = element(@html, "section", "closing")

    assert_includes band, html(@copy["closing"]["heading"])
    assert_includes band, html(@copy["closing"]["body"])
    assert_includes band, %(class="cta")
    assert_includes band, html(@copy["cta"])
  end

  def test_home_and_pricing_pages_pick_up_the_new_packages
    home = page("index.html")
    rates = page("rates-q7m4/index.html")

    @packages.each do |item|
      assert_includes home, html(item["title"])
      assert_includes home, html(item["body"])
      assert_includes rates, html(item["title"])
      item["includes"].each { |line| assert_includes rates, html(line) }
    end
  end

  def test_pricing_terms_mention_the_free_check_up
    assert data("pricing_terms").any? { |term| term.include?(@packages.first["title"].downcase) }
  end
end
