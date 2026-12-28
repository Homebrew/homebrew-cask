cask "removemacai" do
  version "1.6.0"
  sha256 "a8d4eddf88e4f9e1c5df21c5d874b86f7f806f05a43519bd4b15354d2c3860be"

  url "https://github.com/omlahore/RemoveMacAI/releases/download/v#{version}/RemoveMacAI.zip"
  name "RemoveMacAI"
  desc "Turns off Apple Intelligence and removes its models"
  homepage "https://github.com/omlahore/RemoveMacAI"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "RemoveMacAI.app"
  binary "#{appdir}/RemoveMacAI.app/Contents/MacOS/RemoveMacAI", target: "removemacai"

  uninstall quit: "io.github.omlahore.removemacai.app"

  zap launchctl: [
        "io.github.omlahore.removemacai.clean",
        "io.github.omlahore.removemacai.updates",
        "io.github.omlahore.removemacai.watch",
      ],
      trash:     [
        "~/Library/Application Support/RemoveMacAI",
        "~/Library/Preferences/io.github.omlahore.removemacai.app.plist",
      ]
end
