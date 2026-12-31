# frozen_string_literal: true

class TimeMachineBypass < Formula
  include Language::Python::Virtualenv

  desc "Move a churning folder onto its own APFS volume excluded from Time Machine"
  homepage "https://github.com/blink9cd/time-machine-bypass"
  url "https://github.com/blink9cd/time-machine-bypass/archive/refs/tags/v0.3.3.tar.gz"
  sha256 "1a556a67659188c552431c9cd7441512a9c2601f59bf1c5af9a4204f4f48bf7a"
  license "AGPL-3.0-or-later"

  depends_on "python@3.12"

  def install
    libexec.install Dir["*"]
    virtualenv_create(libexec/"venv", "python3.12")
    (bin/"time-machine-bypass").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/time_machine_bypass.py" "$@"
    EOS
  end

  test do
    system bin/"time-machine-bypass", "--help"
  end
end
