cask "isola" do
  version "0.7.3"
  sha256 "cfb2163a6823ace16f2658904541c7c8c29a57e56414dd9278686f9e54c5ba99"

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
