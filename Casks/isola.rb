cask "isola" do
  version "0.4.0"
  sha256 "6b50d6209e0540ec19c45fbb97a058844e73f30fac1ac6a47874f786bc747296"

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
