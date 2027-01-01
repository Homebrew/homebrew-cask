cask "boubou" do
  version "0.1.0"
  sha256 "5923b7cb3c0ab2a6263a2625790fb9a3b4db678ef4f24abaf8d09a541e05b427"

  url "https://dl.runboubou.com/macos/#{version}/BouBou.dmg"
  name "BouBou"
  desc "Local voice AI for apps"
  homepage "https://runboubou.com/"

  livecheck do
    url "https://runboubou.com/download/macos/"
    regex(%r{/macos/(\d+(?:\.\d+)+)/BouBou\.dmg}i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "BouBou.app"
  # Activate a separate signed copy so macOS can protect it immediately while
  # Homebrew finishes setting permissions and CLI metadata on the unlaunched app.
  installer script: {
    executable: "/bin/sh",
    args:       ["-ec", <<~EOS, staged_path.to_s, "#{appdir}/BouBou.app"],
      cd "$0"
      /bin/mkdir Activation.app
      trap '/bin/rm -r ./Activation.app' EXIT
      /usr/bin/ditto BouBou.app Activation.app
      ./Activation.app/Contents/MacOS/BouBou --activate "$1"
    EOS
  }
  binary "#{appdir}/BouBou.app/Contents/MacOS/boubou-cli", target: "boubou"

  uninstall script: {
    executable: "/bin/sh",
    args:       ["-c", '[ ! -e "$0" ] || exec "$0" --stop', "#{appdir}/BouBou.app/Contents/MacOS/BouBou"],
  }

  zap trash: "~/Library/Caches/ai.entropy.boubou"
end
