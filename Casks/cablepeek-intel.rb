cask "cablepeek-intel" do
  version "0.16.1"
  sha256 "ea50cc09886160a584aa06144eb39021c85af979f09876e684e2aeecb5b81f76"

  url "https://github.com/zufolo441/cablepeek/releases/download/v#{version}/CablePeek-#{version}.dmg"
  name "CablePeek"
  desc "Shows USB-C link speed and charging power next to the port (Intel and Apple Silicon)"
  homepage "https://github.com/zufolo441/cablepeek"

  # L'app si aggiorna da sola dalle release di zufolo441/cablepeek.
  auto_updates true
  depends_on macos: ">= :sonoma"

  app "CablePeek.app"

  uninstall quit: "eu.zacware.CablePeek"

  zap trash: "~/Library/Preferences/eu.zacware.CablePeek.plist"

  caveats <<~EOS
    CablePeek is not signed with a Developer ID: if macOS blocks it on first launch, open
    System Settings › Privacy & Security and click Open Anyway.
  EOS
end
