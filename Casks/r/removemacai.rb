cask "removemacai" do
  version "1.7.0"
  sha256 "2acde33797d1dd7b247fa6f849a4d43a726d736763a5d6b363cc8a8b1b762551"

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
