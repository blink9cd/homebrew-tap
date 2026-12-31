# frozen_string_literal: true

class Retrolog < Formula
  include Language::Python::Virtualenv

  desc "Convert hand-kept book and film lists into Letterboxd and Goodreads imports"
  homepage "https://github.com/blink9cd/retrolog"
  url "https://github.com/blink9cd/retrolog/archive/refs/tags/v0.5.2.tar.gz"
  sha256 "9a729bb09fcc3427d41025f73f1d4ad21c1c71c6cb3913e745245f42e5c61a42"
  license "AGPL-3.0-or-later"

  depends_on "python@3.12"

  resource "lxml" do
    url "https://files.pythonhosted.org/packages/ad/a9/970b8fa0ecc4fbf1dfaed0d89bbc1fc1421b25ec26a2038c91e872dc6c8e/lxml-6.1.2.tar.gz"
    sha256 "1055241852f2b02068af4a625a5d32c087db193c12251928af2562ecd2239f18"
  end

  resource "python-docx" do
    url "https://files.pythonhosted.org/packages/a9/f7/eddfe33871520adab45aaa1a71f0402a2252050c14c7e3009446c8f4701c/python_docx-1.2.0.tar.gz"
    sha256 "7bc9d7b7d8a69c9c02ca09216118c86552704edc23bac179283f2e38f86220ce"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/f6/cc/6253133b5bb138fc3306cebfbda2c520f545d36b5be2c7255cc528bb45d6/typing_extensions-4.16.0.tar.gz"
    sha256 "dc983d19a509c94dba722ee6abd33940f7c05a89e243c47e907eb4db6f1a43e5"
  end

  def install
    libexec.install Dir["*"]
    venv = virtualenv_create(libexec/"venv", "python3.12")
    venv.pip_install resources
    (bin/"retrolog-export").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/retrolog_export/retrolog_export.py" "$@"
    EOS
    (bin/"retrolog-init").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/retrolog_init/retrolog_init.py" "$@"
    EOS
    (bin/"retrolog-parse").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/retrolog_parse/retrolog_parse.py" "$@"
    EOS
    (bin/"retrolog-probe").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/retrolog_probe/retrolog_probe.py" "$@"
    EOS
    (bin/"retrolog-resolve").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/retrolog_resolve/retrolog_resolve.py" "$@"
    EOS
    (bin/"retrolog-restore").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/retrolog_restore/retrolog_restore.py" "$@"
    EOS
    (bin/"retrolog-review").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/retrolog_review/retrolog_review.py" "$@"
    EOS
    (bin/"retrolog-survey").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/retrolog_survey/retrolog_survey.py" "$@"
    EOS
  end

  test do
    system bin/"retrolog-init", "--help"
  end
end
