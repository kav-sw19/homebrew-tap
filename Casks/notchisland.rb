cask "notchisland" do
  version "0.3.0"
  sha256 "6a3e20b7abeebaa4698bb56bb5804e7b5cba38d454ce6cac3f41aa0640d0099f"

  url "https://github.com/kav-sw19/notch-island/releases/download/v#{version}/NotchIsland.dmg"
  name "NotchIsland"
  desc "Free, open-source notch app for music, meetings, files and timers"
  homepage "https://github.com/kav-sw19/notch-island"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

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
