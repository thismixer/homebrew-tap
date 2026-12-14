cask "micmute" do
  version "0.2.0"
  sha256 "b3f995503cfb55c1befeff769c2ca796fa8c0a55627784215383501cf54fb438"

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
    "~/Library/Preferences/io.micmute.desktop.plist",
  ]
end
