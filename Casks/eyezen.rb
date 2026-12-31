cask "eyezen" do
  version "1.0.1"
  sha256 "55238ebdaaa2aed41b04e6af63be820f77483c07b7d7d11e0b7e4bbb5cafece9"

  url "https://github.com/christyjacob4/eyezen-releases/releases/download/v#{version}/Eyezen.dmg"
  name "Eyezen"
  desc "Menu bar break reminders with guided eye exercises and activity insights"
  homepage "https://eyezen.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Eyezen.app"

  uninstall quit: "orionlabs.work.eyezen"

  zap trash: [
    "~/Library/Application Support/Eyezen",
    "~/Library/Caches/orionlabs.work.eyezen",
    "~/Library/HTTPStorages/orionlabs.work.eyezen",
    "~/Library/Preferences/orionlabs.work.eyezen.plist",
    "~/Library/Saved Application State/orionlabs.work.eyezen.savedState",
  ]

  caveats <<~EOS
    This build of Eyezen isn't notarized by Apple yet. The first time you open it,
    macOS will refuse; open System Settings › Privacy & Security and click
    "Open Anyway" next to Eyezen. You only need to do this once.
  EOS
end
