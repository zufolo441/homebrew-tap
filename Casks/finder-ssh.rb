cask "finder-ssh" do
  version "0.44.10"
  sha256 "faa7599637b2d36e27e8c9310456fb3f42856ed96f07bee1eedc1b2a99ccf22e"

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
