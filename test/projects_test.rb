require_relative "test_helper"

class ProjectsTest < Minitest::Test
  include BuiltSite

  def setup
    @html = page("projects/index.html")
  end

  def test_has_a_projects_heading
    assert_match %r{<h1[^>]*>.*Projects.*</h1>}m, @html
  end

  def test_links_each_project_by_name
    assert_match %r{<a[^>]*href="https://whendidilast\.wellhellol\.com/?"[^>]*>[^<]*When Did I Last\?}, @html
    assert_match %r{<a[^>]*href="https://purplepockets\.app/?"[^>]*>[^<]*Purple Pockets}, @html
  end

  def test_groups_iphone_apps_before_web_projects
    groups = @html.scan(%r{<h2[^>]*>(.*?)</h2>}m).flatten.map { |heading| heading.gsub(/<[^>]+>/, "").strip }
    assert_equal ["iPhone apps", "On the web"], groups

    iphone_section, web_section = @html.split(%r{<h2}).drop(1)
    assert_includes iphone_section, "When Did I Last?"
    assert_includes web_section, "Purple Pockets"
  end

  def test_screenshots_are_described_sized_and_light
    images = @html.scan(%r{<img[^>]*>})
    assert_equal 2, images.size

    alts = images.map { |image| image[/alt="([^"]*)"/, 1].to_s.strip }
    assert alts.none?(&:empty?)
    assert_equal alts.uniq, alts

    images.each do |image|
      assert_match(/width="\d+"/, image)
      assert_match(/height="\d+"/, image)
      assert_match(/loading="lazy"/, image)

      file = output_path(image[/src="([^"]*)"/, 1])
      assert File.exist?(file), "#{file} is missing"
      assert_operator File.size(file), :<, 200 * 1024
      assert_equal jpeg_size(file), [image[/width="(\d+)"/, 1].to_i, image[/height="(\d+)"/, 1].to_i], "#{file} size attributes"
    end
  end

  def test_has_its_own_search_and_sharing_text
    title = @html[%r{<title>(.*?)</title>}, 1]
    description = @html[/<meta name="description" content="([^"]*)"/, 1]

    assert_includes title, "Projects"
    assert_includes description, "Purple Pockets"
    assert_includes description, "When Did I Last?"
    assert_includes @html, %(<meta property="og:title" content="#{title}" />)
    assert_includes @html, %(<meta property="og:description" content="#{description}" />)
  end

  def test_each_project_shows_its_name_tagline_and_body
    projects_data.flat_map { |group| group["items"] }.each do |project|
      assert_match %r{<h4><a href="#{Regexp.escape(project["url"])}">#{Regexp.escape(project["name"])}</a></h4>}, @html
      assert_includes @html, project["tagline"]
      assert_includes @html, project["body"]
    end
  end

  def test_stays_indexable
    refute_includes @html, %(name="robots")
  end
end
