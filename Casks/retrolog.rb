cask "retrolog" do
  arch arm: "arm64"

  version "0.5.2"
  sha256 "1a906efc1a2888e77ca2439c26ee5889c574264cb5ee6b3b37b0ab223f3e0855"

  url "https://github.com/blink9cd/retrolog/releases/download/v#{version}/Retrolog-0.5.2-arm64.app.zip"
  name "Retrolog"
  desc "Desktop app for retrolog"
  homepage "https://github.com/blink9cd/retrolog"

  depends_on arch: :arm64
  depends_on formula: "blink9cd/tap/retrolog"
  depends_on macos: :sonoma

  app "Retrolog.app"

  zap trash: [
    "~/Library/Application Support/Retrolog",
    "~/Library/Preferences/local.pageappkit.retrolog.plist",
  ]
end
