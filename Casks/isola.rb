cask "isola" do
  version "0.4.1"
  sha256 "19522f5f8c4a3b97445d9e5b8cfa35279eedb893f29b309c7353e210bf38b376"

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
