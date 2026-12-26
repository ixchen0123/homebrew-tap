cask "glyvox" do
  version "0.38.12,1736"
  sha256 "968460bd2e2ee2e290493336a4c12f0e713d8b95bf3b3f3c6097dd05c93b9472"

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
