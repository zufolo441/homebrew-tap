cask "finder-ssh" do
  version "0.60.19"
  sha256 "03c2d7123babd693b5471a1eb91cd5987a0fd23da71348d06197bad66cbac810"

  url "https://github.com/zufolo441/FinderSSH/releases/download/v#{version}/FinderSSH-#{version}.dmg"
  name "Finder SSH"
  desc "Browse remote file systems over SSH/SFTP like in the Finder"
  homepage "https://github.com/zufolo441/FinderSSH"

  depends_on macos: :sonoma

  app "FinderSSH.app"

  zap trash: [
    "~/Library/Application Support/FinderSSH",
    "~/Library/Preferences/eu.zacware.FinderSSH.plist",
  ]
end
