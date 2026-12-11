# Homebrew Cask draft. Submit as Casks/s/siderkit-break.rb to
# homebrew/homebrew-cask once the DMG is final. sha256 is the published
# v1.0.5 Siderkit-Break_macos_universal.dmg.
cask "siderkit-break" do
  version "1.0.5"
  sha256 "e975ffe935a4e9fc1a498c7f2f0a2562c34fdeb7a03acccd1c437cd74ddd3128"

  url "https://github.com/siderkit/siderkit-break/releases/download/v#{version}/Siderkit-Break_macos_universal.dmg"
  name "Siderkit Break"
  desc "A tiny, calm break reminder"
  homepage "https://siderkit.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :catalina"

  app "Siderkit Break.app"

  caveats do
    <<~EOS
      Siderkit Break is not notarized yet. If Gatekeeper blocks the first
      launch, allow it in System Settings -> Privacy & Security.
    EOS
  end
end
