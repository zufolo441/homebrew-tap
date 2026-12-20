cask "finder-ssh" do
  version "0.43.9"
  sha256 "2b7c2e16c353a24c3630b98a6670e448d9c1dea77c042956abca489281ffd0f3"

  url "https://github.com/zufolo441/FinderSSH/releases/download/v#{version}/FinderSSH-#{version}.dmg"
  name "Finder SSH"
  desc "Browse remote file systems over SSH/SFTP like in the Finder"
  homepage "https://github.com/zufolo441/FinderSSH"

  depends_on macos: :sequoia

  app "FinderSSH.app"

  zap trash: [
    "~/Library/Application Support/FinderSSH",
    "~/Library/Preferences/eu.zacware.FinderSSH.plist",
  ]
end
