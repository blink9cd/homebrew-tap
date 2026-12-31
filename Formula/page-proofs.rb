# frozen_string_literal: true

class PageProofs < Formula
  include Language::Python::Virtualenv

  desc "Static site checks with pinned Lighthouse, browser engines, and PDF proofs"
  homepage "https://github.com/blink9cd/page-proofs"
  url "https://github.com/blink9cd/page-proofs/archive/refs/tags/v0.7.2.tar.gz"
  sha256 "1cf7f7be31b364e6a155131f7bce1ba5806b00a7ddce6ccf7cc30feb2435568e"
  license "AGPL-3.0-or-later"

  depends_on "node"
  depends_on "poppler"
  depends_on "python@3.12"

  def install
    libexec.install Dir["*"]
    virtualenv_create(libexec/"venv", "python3.12")
    (bin/"browser-pass").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/browser_pass/browser_pass.py" "$@"
    EOS
    (bin/"lighthouse-run").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/lighthouse_run/lighthouse_run.py" "$@"
    EOS
    (bin/"print-pass").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/print_pass/print_pass.py" "$@"
    EOS
    (bin/"proofs-setup").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/proofs_setup/proofs_setup.py" "$@"
    EOS
  end

  test do
    system bin/"lighthouse-run", "--help"
  end
end
