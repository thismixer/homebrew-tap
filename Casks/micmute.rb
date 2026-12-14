cask "micmute" do
  version "0.1.0"
  sha256 "03301dece94662acb9b67f6d9a09d58028a2bba0aecb9ddad71edcbc7905a940"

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
