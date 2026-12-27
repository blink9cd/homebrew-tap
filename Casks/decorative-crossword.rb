cask "decorative-crossword" do
  arch arm: "arm64"

  version "0.3.1"
  sha256 "cd1a1835f41134a9d4972c443ca6956c3b974f28dadb6a41b9dd82aa28d28d9a"

  url "https://github.com/blink9cd/decorative-crossword/releases/download/v#{version}/Decorative-Crossword-0.3.1-arm64.app.zip"
  name "Decorative Crossword"
  desc "Desktop app for decorative-crossword"
  homepage "https://github.com/blink9cd/decorative-crossword"

  depends_on arch: :arm64
  depends_on formula: "blink9cd/tap/decorative-crossword"
  depends_on macos: :sonoma

  app "Decorative Crossword.app"

  zap trash: [
    "~/Library/Application Support/Decorative Crossword",
    "~/Library/Preferences/local.pageappkit.decorative-crossword.plist",
  ]
end
