# frozen_string_literal: true

class DecorativeCrossword < Formula
  include Language::Python::Virtualenv

  desc "Offline decorative crossword grid generator from a curated word bank"
  homepage "https://github.com/blink9cd/decorative-crossword"
  url "https://github.com/blink9cd/decorative-crossword/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "392bbdf13544915750773398724467f009393e1099ce8be67f19cbfdf02e7dff"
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
