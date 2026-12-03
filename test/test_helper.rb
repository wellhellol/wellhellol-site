require "minitest/autorun"

# Reads pages from the built site, so every test checks what visitors get.
module BuiltSite
  OUTPUT = File.expand_path("../output", __dir__)

  def page(path)
    File.read(File.join(OUTPUT, path))
  end

  def output_path(path)
    File.join(OUTPUT, path)
  end
end
