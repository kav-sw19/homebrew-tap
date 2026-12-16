cask "isola" do
  version "0.5.0"
  sha256 "4d04fbb77cc5f3defde91b7b71d0388811a2768f1ceefbc2bcda68a8d244b952"

  url "https://github.com/kav-sw19/isola/releases/download/v#{version}/Isola.dmg"
  name "Isola"
  desc "Free, open-source notch app for music, meetings, files and timers"
  homepage "https://github.com/kav-sw19/isola"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Isola.app"

  uninstall quit: "com.kav.isola"

  zap trash: [
    "~/Library/Application Support/Isola",
    "~/Library/Caches/com.kav.isola",
    "~/Library/HTTPStorages/com.kav.isola",
    "~/Library/Preferences/com.kav.isola.plist",
  ]

  caveats <<~EOS
    Isola is ad-hoc signed and not notarised by Apple. If macOS can't verify it,
    open it once, then choose System Settings > Privacy & Security > Open Anyway.
    It updates itself; brew upgrade isn't needed.
  EOS
end
