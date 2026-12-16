cask "finder-mtp" do
  version "0.10.0"
  sha256 "bfd0a06dd7331fa57e18d6a2bb6150578b56abeb066179152774a65126e77319"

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
