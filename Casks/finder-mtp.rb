cask "finder-mtp" do
  version "0.24.6"
  sha256 "cb5cf4daf0621c1c3080d248a1e566bb3c8660d2d039e5013d53f7c79ac9b5e9"

  url "https://github.com/zufolo441/FinderMTP/releases/download/v#{version}/FinderMTP-#{version}.dmg"
  name "Finder MTP"
  desc "Browse the files of an Android phone over USB (MTP) like in the Finder"
  homepage "https://github.com/zufolo441/FinderMTP"

  depends_on macos: :sonoma

  app "FinderMTP.app"

  zap trash: [
    "~/Library/Preferences/eu.zacware.FinderMTP.plist",
    "~/Library/Saved Application State/eu.zacware.FinderMTP.savedState",
  ]
end
