cask "decorative-crossword" do
  arch arm: "arm64"

  version "0.3.2"
  sha256 "ea2149f9e94da328dbde6f2a12ba02009294bfb3a460c04d04991d1af04df09b"

  url "https://github.com/blink9cd/decorative-crossword/releases/download/v#{version}/Decorative-Crossword-0.3.2-arm64.app.zip"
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
