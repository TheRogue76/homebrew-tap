cask "otto-harness@rc" do
  version "3.1.0-alpha.3"
  sha256 "f652dfec251ac9951e6d45d49b65cf17d4cba9d3cb46218ec945805c1a477153"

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
    Run `otto doctor`, grant the two permissions from the menu bar icon, then
    connect your agent with `otto setup claude` (or codex, cursor, gemini,
    opencode or pi).
  EOS
end
