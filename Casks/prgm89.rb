# Homebrew Cask definition for Prgm89.app.
cask "prgm89" do
  version "0.1.0"
  sha256 "493a6d31e78dcdc514053b62aa7115b62fbc776353ffc9c93df44a5b1fff258b"

  url "https://github.com/blink9cd/prgm89/releases/download/v#{version}/Prgm89-#{version}-macos.zip"
  name "Prgm89"
  desc "Native macOS Dock wrapper for the Prgm89 TI-89 (68k) TI-BASIC player"
  homepage "https://github.com/blink9cd/prgm89"

  depends_on macos: ">= :sonoma"

  app "Prgm89.app"

  zap trash: [
    "~/Library/Application Support/Prgm89",
  ]
end
