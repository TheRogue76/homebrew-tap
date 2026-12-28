cask "otto-harness@rc" do
  version "3.1.0-alpha.11"
  sha256 "617f3c9ad5932b241d958404df72a0563e9732b8aef1a06c305f03fa84ef88ba"

  url "https://github.com/TheRogue76/otto-harness/releases/download/v#{version}/Otto-#{version}.zip"
  name "Otto"
  desc "Lets coding agents see and operate Mac apps, simulators and Android devices"
  homepage "https://github.com/TheRogue76/otto-harness"

  conflicts_with cask: "otto-harness"
  depends_on macos: :sequoia

  app "Otto.app"
  binary "#{appdir}/Otto.app/Contents/MacOS/otto"

  uninstall quit: "io.github.therogue76.macos-harness"

  zap trash: [
    "~/.config/otto",
    "~/Library/Application Support/otto",
    "~/Library/Logs/otto",
    "~/Library/Preferences/io.github.therogue76.macos-harness.plist",
  ]

  caveats <<~EOS
    Open Otto once and choose Open when macOS asks, then grant the two permissions
    from its menu bar icon. `otto doctor` checks them. Connect your agent with
    `otto setup claude` (or codex, cursor, gemini, opencode or pi).
  EOS
end
