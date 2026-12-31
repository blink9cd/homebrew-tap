# frozen_string_literal: true

class DocTether < Formula
  include Language::Python::Virtualenv

  desc "ShellCheck for fenced Markdown and CLI doc-to-argparse consistency checks"
  homepage "https://github.com/blink9cd/doc-tether"
  url "https://github.com/blink9cd/doc-tether/archive/refs/tags/v0.5.2.tar.gz"
  sha256 "85e889b1ac29be18150c50bba7ed528c9258a2bb2e82460f1c77e32d215d46d6"
  license "AGPL-3.0-or-later"

  depends_on "python@3.12"
  depends_on "shellcheck"

  def install
    libexec.install Dir["*"]
    virtualenv_create(libexec/"venv", "python3.12")
    (bin/"cli-doc-consistency").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/cli_doc_consistency/cli_doc_consistency.py" "$@"
    EOS
    (bin/"shellcheck-md").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/shellcheck_md/shellcheck_md.py" "$@"
    EOS
  end

  test do
    system bin/"shellcheck-md", "--help"
  end
end
