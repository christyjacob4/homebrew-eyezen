cask "eyezen" do
  version "1.1.0"
  sha256 "987c23b1f9af85f2f04102735d87771039f13f78ad3574d49289d46424426d25"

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
