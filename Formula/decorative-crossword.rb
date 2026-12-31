# frozen_string_literal: true

class DecorativeCrossword < Formula
  include Language::Python::Virtualenv

  desc "Offline crossword grid generator from a curated word bank"
  homepage "https://github.com/blink9cd/decorative-crossword"
  url "https://github.com/blink9cd/decorative-crossword/archive/refs/tags/v0.3.2.tar.gz"
  sha256 "e5ee5de0059a074bbe1a8578a44af1b58cbcf8d266a69a5b71a3dc330905a5ff"
  license "AGPL-3.0-or-later"

  depends_on "python@3.12"

  def install
    libexec.install Dir["*"]
    virtualenv_create(libexec/"venv", "python3.12")
    (bin/"decorative-crossword").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/decorative_crossword.py" "$@"
    EOS
  end

  test do
    system bin/"decorative-crossword", "--help"
  end
end
