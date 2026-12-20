cask "finder-mtp" do
  version "0.22.4"
  sha256 "64b5994c97cd4af37acd804b7d6001a7c25363ba1818101f9030c391564e1f45"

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
