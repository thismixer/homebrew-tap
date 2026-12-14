cask "micmute" do
  version "0.3.0"
  sha256 "0a42ef54ff52f19b3be972cce017d04c367222621a88f6f9212dba8b176993af"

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
