cask "shuttlebar" do
  version "0.15.6"
  sha256 "a616bee161eff320e86a6683c4ad903193f79b05032c9f5fa7bf7b7ec1407152"

  url "https://github.com/zufolo441/ShuttleBar/releases/download/v#{version}/ShuttleBar-#{version}.dmg"
  name "ShuttleBar"
  desc "Menu bar app to manage sshuttle VPN tunnels"
  homepage "https://github.com/zufolo441/ShuttleBar"

  depends_on formula: "sshuttle"
  depends_on macos: :ventura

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
