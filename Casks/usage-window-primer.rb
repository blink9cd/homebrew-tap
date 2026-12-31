cask "usage-window-primer" do
  arch arm: "arm64"

  version "0.8.2"
  sha256 "c32cdd9882c548fe9c44bb9c26333b30a1c25634b5f680bd44eb2cd1bdb5427b"

  url "https://github.com/blink9cd/agent-tools/releases/download/v#{version}/Usage-Window-Primer-0.8.2-arm64.app.zip"
  name "Usage Window Primer"
  desc "Menu-bar tray for usage-window-primer"
  homepage "https://github.com/blink9cd/agent-tools"

  depends_on arch: :arm64
  depends_on formula: "blink9cd/tap/agent-tools"
  depends_on macos: :sonoma

  app "Usage Window Primer.app"

  zap trash: "~/Library/Application Support/Usage Window Primer"
end
