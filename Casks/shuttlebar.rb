cask "shuttlebar" do
  version "0.14.5"
  sha256 "fddde7eb5a781c706a237c4c34832768e8937b03a723bc4a7c1c1a46196494a1"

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
