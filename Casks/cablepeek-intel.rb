cask "cablepeek-intel" do
  version "0.16.1"
  sha256 "f9d944246933f2299b2c45d01d8ba74539f6088a7f34513f9391d0a3f74c1341"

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
