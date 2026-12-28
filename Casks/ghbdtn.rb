cask "ghbdtn" do
  version "0.1.0-beta.1"
  sha256 "794f301b057a2215e678378c87d93153610a519217cd6ba10149d0b8e6845146"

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
