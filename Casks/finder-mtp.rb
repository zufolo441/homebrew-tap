cask "finder-mtp" do
  version "0.21.3"
  sha256 "26d5eedac855968825023928d18311d810b9ce80625200f706323ba76f01c674"

  url "https://github.com/zufolo441/FinderMTP/releases/download/v#{version}/FinderMTP-#{version}.dmg"
  name "Finder MTP"
  desc "Browse the files of an Android phone over USB (MTP) like in the Finder"
  homepage "https://github.com/zufolo441/FinderMTP"

  depends_on macos: :sequoia

  app "FinderMTP.app"

  zap trash: [
    "~/Library/Preferences/eu.zacware.FinderMTP.plist",
    "~/Library/Saved Application State/eu.zacware.FinderMTP.savedState",
  ]
end
