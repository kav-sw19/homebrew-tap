cask "dokutsu" do
  version "0.9.1"
  sha256 "5720b7c09a386553ae60adde1f25048d29d43312c210785a541c6949dc469c2b"

  url "https://github.com/kav-sw19/dokutsu/releases/download/v#{version}/Dokutsu.dmg"
  name "Dōkutsu"
  name "Isola"
  desc "Free, open-source notch app for music, files, clipboard and timers"
  homepage "https://kav-sw19.github.io/dokutsu/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Dokutsu.app"

  uninstall quit: "com.kav.isola"

  zap trash: [
    "~/Library/Application Support/Dokutsu",
    "~/Library/Application Support/Isola",
    "~/Library/Caches/com.kav.isola",
    "~/Library/HTTPStorages/com.kav.isola",
    "~/Library/Preferences/com.kav.isola.plist",
  ]

  caveats <<~EOS
    Dōkutsu (formerly Isola) is signed with its own certificate, not notarised by Apple.
    If macOS can't verify it, open it once, then choose
    System Settings > Privacy & Security > Open Anyway.
    It updates itself; brew upgrade isn't needed.
  EOS
end
