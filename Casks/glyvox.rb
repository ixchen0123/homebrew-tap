cask "glyvox" do
  version "0.38.15,1794"
  sha256 "0fb1a4c9cff8197eee718f09fe7524326844a51ce6a17ff918c4796bedd64391"

  url "https://github.com/ixchen0123/glyvox/releases/download/v#{version.csv.first}-build.#{version.csv.second}/Glyvox-#{version.csv.first}-#{version.csv.second}-arm64.dmg"
  name "Glyvox"
  desc "Dictation and transcription with local or cloud speech models"
  homepage "https://glyvox.com/"

  livecheck do
    url "https://github.com/ixchen0123/glyvox/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "glyvox.app"
  binary "#{appdir}/glyvox.app/Contents/Helpers/glyvox"

  uninstall quit: "com.ixchen.glyvox"

  zap trash: [
    "~/Library/Application Support/Glyvox",
    "~/Library/Caches/com.ixchen.glyvox",
    "~/Library/HTTPStorages/com.ixchen.glyvox",
    "~/Library/HTTPStorages/com.ixchen.glyvox.binarycookies",
    "~/Library/Preferences/com.ixchen.glyvox.plist",
    "~/Library/Saved Application State/com.ixchen.glyvox.savedState",
  ]
end
