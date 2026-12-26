cask "finder-ssh" do
  version "0.50.17"
  sha256 "5ce9c8841f6dc593cfe6fab5eb3520e2b977fb552c05975086533a99f0412d3b"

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
