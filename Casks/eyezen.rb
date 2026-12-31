cask "eyezen" do
  version "1.2.0"
  sha256 "a57be0bdb83eae2cb68f4a49d44e24871340fb00a414bd18b98e7efd9c30693c"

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

  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Eyezen.app"]
  end

  uninstall quit: "orionlabs.work.eyezen"

  zap trash: [
    "~/Library/Application Support/Eyezen",
    "~/Library/Caches/orionlabs.work.eyezen",
    "~/Library/HTTPStorages/orionlabs.work.eyezen",
    "~/Library/Preferences/orionlabs.work.eyezen.plist",
    "~/Library/Saved Application State/orionlabs.work.eyezen.savedState",
  ]

  caveats <<~EOS
    Eyezen isn't notarized by Apple yet, so macOS would refuse to open it. This cask
    removes the mark macOS puts on downloads, so Eyezen opens without Apple's check.
  EOS
end
