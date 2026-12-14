cask "micmute" do
  version "0.4.1"
  sha256 "3593125ed724fe8ff9f3316f7bf180d9de3b86ed7be4f607b8bd44f41246abae"

  url "https://github.com/thismixer/MicMute/releases/download/v#{version}/MicMute-macOS-universal.zip"
  name "MicMute"
  desc "Microphone mute and push-to-talk with global shortcuts and a menu bar indicator"
  homepage "https://github.com/thismixer/MicMute"

  depends_on macos: :monterey

  app "MicMute.app"
  binary "#{appdir}/MicMute.app/Contents/MacOS/micmute"

  uninstall quit: "io.micmute.desktop"

  zap trash: [
    "~/Library/Application Support/MicMute",
    "~/Library/Caches/MicMute",
    "~/Library/LaunchAgents/io.micmute.desktop.plist",
    "~/Library/Preferences/io.micmute.desktop.plist",
  ]
end
