# frozen_string_literal: true

class MediaFeeds < Formula
  include Language::Python::Virtualenv

  desc "Feed adapters turning media RSS and local music libraries into JSON"
  homepage "https://github.com/blink9cd/media-feeds"
  url "https://github.com/blink9cd/media-feeds/archive/refs/tags/v0.5.2.tar.gz"
  sha256 "31da2523a01b7ce181875444d2fa88d41cef4112ffa3dd7644a98dcccba955a6"
  license "AGPL-3.0-or-later"

  depends_on "python@3.12"

  resource "mutagen" do
    url "https://files.pythonhosted.org/packages/df/70/1675da133ea92227da41bf5b24e1c66be597ff736a1533ade41da986852f/mutagen-1.48.1.tar.gz"
    sha256 "8f95637ab9f6f305cec6bd1294e197debe207998e3e068596563c74f86b0a173"
  end

  def install
    libexec.install Dir["*"]
    venv = virtualenv_create(libexec/"venv", "python3.12")
    venv.pip_install resources
    (bin/"album-scan").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/album_scan/album_scan.py" "$@"
    EOS
    (bin/"book-scan").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/book_scan/book_scan.py" "$@"
    EOS
    (bin/"film-scan").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/film_scan/film_scan.py" "$@"
    EOS
    (bin/"media-feeds-setup").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/media_feeds_setup/media_feeds_setup.py" "$@"
    EOS
    (bin/"wikidata-director").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/wikidata_director/wikidata_director.py" "$@"
    EOS
  end

  test do
    system bin/"film-scan", "--help"
  end
end
