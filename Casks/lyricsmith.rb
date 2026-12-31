cask "lyricsmith" do
  arch arm: "arm64"

  version "0.9.2"
  sha256 "feda0c3a2d2df99f89f8bf064dcfeb291b420b5e5807582618625bbe0892d882"

  url "https://github.com/blink9cd/lyricsmith/releases/download/v#{version}/Lyricsmith-0.9.2-arm64.app.zip"
  name "Lyricsmith"
  desc "Desktop app for lyricsmith"
  homepage "https://github.com/blink9cd/lyricsmith"

  depends_on arch: :arm64
  depends_on formula: "blink9cd/tap/lyricsmith"
  depends_on macos: :sonoma

  app "Lyricsmith.app"

  zap trash: "~/Library/Application Support/Lyricsmith"
end
