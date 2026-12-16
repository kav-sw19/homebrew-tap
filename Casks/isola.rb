cask "isola" do
  version "0.7.2"
  sha256 "7d66a5eba9dc98baa249a50aaf8b0f4baf162f0e96ed8253a39d9a4d20e42c7c"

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
