# frozen_string_literal: true

class AppleMusicToolbox < Formula
  include Language::Python::Virtualenv

  desc "Library stats, tag refresh, audits, and LaunchAgent runner for Apple Music"
  homepage "https://github.com/blink9cd/apple-music-toolbox"
  url "https://github.com/blink9cd/apple-music-toolbox/archive/refs/tags/v0.7.2.tar.gz"
  sha256 "df3fbd9fde610299a2a110536efbc82f2c73f68fedae547c8c791ba1bc0842a6"
  license "AGPL-3.0-or-later"

  depends_on "libimobiledevice"
  depends_on "python@3.12"

  def install
    libexec.install Dir["*"]
    virtualenv_create(libexec/"venv", "python3.12")
    (bin/"album-stats").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/album_stats/album_stats.py" "$@"
    EOS
    (bin/"apple-music-toolbox-menubar").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/menubar/menubar.py" "$@"
    EOS
    (bin/"apple-music-toolbox-runner").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/runner/runner.py" "$@"
    EOS
    (bin/"backup-check").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/backup_check/backup_check.py" "$@"
    EOS
    (bin/"curation-export").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/curation_export/curation_export.py" "$@"
    EOS
    (bin/"library-audit").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/library_audit/library_audit.py" "$@"
    EOS
    (bin/"phone-audit").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/phone_audit/phone_audit.py" "$@"
    EOS
    (bin/"play-count-baseline").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/play_count_baseline/play_count_baseline.py" "$@"
    EOS
    (bin/"tag-refresh").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/tag_refresh/tag_refresh.py" "$@"
    EOS
  end

  test do
    system bin/"album-stats", "--help"
  end
end
