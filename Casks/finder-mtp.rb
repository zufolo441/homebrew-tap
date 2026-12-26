cask "finder-mtp" do
  version "0.23.5"
  sha256 "622138f8c05820649e31816809b829949033cc41b75e45d454f27c0cacebb3b3"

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
