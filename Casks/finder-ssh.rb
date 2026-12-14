cask "finder-ssh" do
  version "0.10.3"
  sha256 "f88fa58db7f7c8e579819d093b8983753c9c4ad2f6b22d2a7f3acb70507e7377"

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
