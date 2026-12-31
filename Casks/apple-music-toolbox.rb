cask "apple-music-toolbox" do
  arch arm: "arm64"

  version "0.7.2"
  sha256 "4b8153a0b06ceb8498f0e82d3a650f99f5872624c33089802526671ebeaa2265"

  url "https://github.com/blink9cd/apple-music-toolbox/releases/download/v#{version}/Apple-Music-Toolbox-0.7.2-arm64.app.zip"
  name "Apple Music Toolbox"
  desc "Menu-bar tray for apple-music-toolbox"
  homepage "https://github.com/blink9cd/apple-music-toolbox"

  depends_on arch: :arm64
  depends_on formula: "blink9cd/tap/apple-music-toolbox"
  depends_on macos: :sonoma

  app "Apple Music Toolbox.app"

  zap trash: "~/Library/Application Support/Apple Music Toolbox"
end
