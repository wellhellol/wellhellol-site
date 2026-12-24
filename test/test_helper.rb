require "minitest/autorun"
require "yaml"
require "cgi"
require "date"

# Reads pages from the built site, so every test checks what visitors get.
module BuiltSite
  OUTPUT = File.expand_path("../output", __dir__)

  def page(path)
    File.read(File.join(OUTPUT, path))
  end

  def output_path(path)
    File.join(OUTPUT, path)
  end
  
  def data(name)
    YAML.load_file(File.expand_path("../src/_data/#{name}.yml", __dir__))
  end

  def projects_data
    data("projects")
  end

  # Text as it appears in the built HTML, with &, <, > and quotes escaped.
  def html(text)
    CGI.escapeHTML(text)
  end

  # The outer HTML of the first element with this tag and class.
  def element(html, tag, css_class)
    html[%r{<#{tag}[^>]*class="[^"]*\b#{css_class}\b[^"]*"[^>]*>.*?</#{tag}>}m]
  end
  
  # Reads a JPEG's pixel size from its start-of-frame marker.
  def jpeg_size(path)
    File.open(path, "rb") do |file|
      file.read(2)
      loop do
        marker = file.read(2).unpack("CC")
        length = file.read(2).unpack1("n")
        if (0xC0..0xC3).cover?(marker[1])
          height, width = file.read(5).unpack("xnn")
          return [width, height]
        end
        file.seek(length - 2, IO::SEEK_CUR)
      end
    end
  end
end
