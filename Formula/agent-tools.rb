# frozen_string_literal: true

class AgentTools < Formula
  include Language::Python::Virtualenv

  desc "Local usage window primer, menu-bar tray, and session reviver"
  homepage "https://github.com/blink9cd/agent-tools"
  url "https://github.com/blink9cd/agent-tools/archive/refs/tags/v0.8.2.tar.gz"
  sha256 "f1614f7348f8fee8de20131d7d2f43a8a3c4bfef149fd06404c64eeaa854c417"
  license "AGPL-3.0-or-later"

  depends_on "python@3.12"

  def install
    libexec.install Dir["*"]
    virtualenv_create(libexec/"venv", "python3.12")
    (bin/"remote-session-reviver").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/remote_session_reviver/remote_session_reviver.py" "$@"
    EOS
    (bin/"usage-window-primer").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/usage_window_primer/usage_window_primer.py" "$@"
    EOS
    (bin/"usage-window-primer-menubar").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/usage_window_primer_menubar/menubar.py" "$@"
    EOS
  end

  test do
    system bin/"usage-window-primer", "--help"
  end
end
