cask "micmute" do
  version "0.4.0"
  sha256 "3db9463f82abf6f55eb234e5faa7063545838b9aede3b75e48a54b94099cb68e"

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
