# frozen_string_literal: true

class DevelopmentTools < Formula
  include Language::Python::Virtualenv

  desc "Verified daily backup of un-pushed git checkout work to iCloud Drive"
  homepage "https://github.com/blink9cd/development-tools"
  url "https://github.com/blink9cd/development-tools/archive/refs/tags/v0.6.2.tar.gz"
  sha256 "f58e60f1928251ffa5fdd870e10c3520bae181cbee2bf4b3a0270396a0e7c1b5"
  license "AGPL-3.0-or-later"

  depends_on "python@3.12"

  def install
    libexec.install Dir["*"]
    virtualenv_create(libexec/"venv", "python3.12")
    (bin/"git-workspace-backup").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/git_workspace_backup/git_workspace_backup.py" "$@"
    EOS
  end

  test do
    system bin/"git-workspace-backup", "--help"
  end
end
