cask "removemacai" do
  version "1.5.2"
  sha256 "89897c0ba5fe73fbadb91fb063e0067b6f9df9b9b9db8fbe74b50e700059952d"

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
