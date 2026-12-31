cask "otto-harness@rc" do
  version "3.1.0-beta.2"
  sha256 "22818f5512773cb53fd5d36a192ed301db59e3ab4fd933448f0e467fc4e3e78b"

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
