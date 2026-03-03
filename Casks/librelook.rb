cask "librelook" do
  version :latest
  sha256 :no_check

  url "https://github.com/christyjacob4/librelook/releases/latest/download/Librelook.dmg"
  name "Librelook"
  desc "Break reminder and wellness app that reduces eye strain and promotes healthy work habits"
  homepage "https://github.com/christyjacob4/librelook"

  app "librelook.app", target: "Librelook.app"

  uninstall quit: "orionlabs.work.librelook"

  zap trash: [
    "~/Library/Preferences/orionlabs.work.librelook.plist",
    "~/Library/Application Support/Librelook",
  ]
end
