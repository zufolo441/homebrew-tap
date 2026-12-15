cask "shuttlebar" do
  version "0.10.1"
  sha256 "2a691daef0f18a1da820310b4343a951c01e9843e25fff101a66b40e99e36d3c"

  url "https://github.com/zufolo441/ShuttleBar/releases/download/v#{version}/ShuttleBar-#{version}.dmg"
  name "ShuttleBar"
  desc "Menu bar app to manage sshuttle VPN tunnels"
  homepage "https://github.com/zufolo441/ShuttleBar"

  depends_on formula: "sshuttle"
  depends_on macos: :sequoia

  app "ShuttleBar.app"

  # Chiude l'app (e quindi i tunnel) prima di aggiornarla o disinstallarla.
  uninstall quit: "eu.zacware.ShuttleBar"

  # La regola sudoers si rimuove solo con --zap: un normale upgrade la deve conservare.
  zap delete: "/etc/sudoers.d/shuttlebar",
      trash:  "~/Library/Preferences/eu.zacware.ShuttleBar.plist"

  caveats <<~EOS
    Al primo avvio apri Impostazioni › Configura permesso… per installare
    la regola sudoers che permette a sshuttle di modificare il firewall.
    On first launch open Settings › Set Up Permission… to install the
    sudoers rule that lets sshuttle change the firewall.
  EOS
end
