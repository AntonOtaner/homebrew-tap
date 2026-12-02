# CleanShot X pinned at 4.8.11: the license held by its owner no longer receives updates, and 5.x will not
# activate with it. Homebrew's own "cleanshot" cask always installs the newest version, hence this one.
cask "cleanshot@4" do
  version "4.8.11"
  sha256 "298afb3d085ee6343dae954ba2a7429bd613e6ad9e942c8f79008688ceb11a81"

  url "https://updates.getcleanshot.com/v3/CleanShot-X-#{version}.dmg"
  name "CleanShot X"
  desc "Screen capture and recording tool, pinned to version 4"
  homepage "https://cleanshot.com/"

  conflicts_with cask: "cleanshot"
  depends_on macos: ">= :catalina"

  app "CleanShot X.app"

  uninstall quit: "pl.maketheweb.cleanshotx"

  zap trash: [
    "~/Library/Application Support/CleanShot",
    "~/Library/Caches/pl.maketheweb.cleanshotx",
    "~/Library/HTTPStorages/pl.maketheweb.cleanshotx",
    "~/Library/Preferences/pl.maketheweb.cleanshotx.plist",
  ]

  caveats "Keep CleanShot's own updates off (SUEnableAutomaticChecks and SUAutomaticallyUpdate false): 5.x will not activate with this license."
end
