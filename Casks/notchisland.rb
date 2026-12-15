cask "notchisland" do
  version "0.3.1"
  sha256 "28c7c19668ba00318d9a635d15f03f70f5d4c64277ee4a59249a3482f8af830b"

  url "https://github.com/kav-sw19/notch-island/releases/download/v#{version}/NotchIsland.dmg"
  name "NotchIsland"
  desc "Free, open-source notch app for music, meetings, files and timers"
  homepage "https://github.com/kav-sw19/notch-island"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "NotchIsland.app"

  uninstall quit: "com.kav.notchisland"

  zap trash: [
    "~/Library/Application Support/NotchIsland",
    "~/Library/Caches/com.kav.notchisland",
    "~/Library/HTTPStorages/com.kav.notchisland",
    "~/Library/Preferences/com.kav.notchisland.plist",
  ]

  caveats <<~EOS
    NotchIsland is ad-hoc signed and not notarised by Apple. If macOS can't verify it,
    open it once, then choose System Settings > Privacy & Security > Open Anyway.
    It updates itself; brew upgrade isn't needed.
  EOS
end
