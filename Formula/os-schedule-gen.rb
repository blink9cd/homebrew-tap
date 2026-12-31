# frozen_string_literal: true

class OsScheduleGen < Formula
  include Language::Python::Virtualenv

  desc "Multi-OS scheduler generator for Windows, Linux, and macOS"
  homepage "https://github.com/blink9cd/os-schedule-gen"
  url "https://github.com/blink9cd/os-schedule-gen/archive/refs/tags/v0.5.2.tar.gz"
  sha256 "f5b25fc2b122403798bc59f45a948c681dcedba5d7e847bd8943c444b1478e43"
  license "AGPL-3.0-or-later"

  depends_on "python@3.12"

  def install
    venv = virtualenv_create(libexec/"venv", "python3.12")
    venv.pip_install_and_link buildpath
  end

  test do
    system bin/"os-schedule-gen", "--help"
  end
end
