cask "ghbdtn" do
  version "0.1.0-beta.1"
  sha256 "989c345b60e3de52bdf9cc4359356168efb007ae30349c1269ddd8277ac98294"

  url "https://github.com/PaulCoffe/Ghbdtn/releases/download/v#{version}/Ghbdtn-v#{version}-arm64.dmg"
  name "Ghbdtn"
  desc "Native lightweight RU/EN keyboard layout switcher for Apple Silicon (100% offline)"
  homepage "https://github.com/PaulCoffe/Ghbdtn"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Ghbdtn.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Ghbdtn.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Ghbdtn",
    "~/Library/Logs/Ghbdtn.log",
  ]

  caveats <<~EOS
    Ghbdtn requires Accessibility permission to monitor and replace keyboard input:
    System Settings -> Privacy & Security -> Accessibility -> enable Ghbdtn.
  EOS
end
