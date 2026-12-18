cask "tauon" do
  version "15.2.0"
  sha256 "a7b49066eee0f7c6ad66f45f43d354609416fd4f5e065c68c108413ce4cf9192"

  url "https://github.com/Taiko2k/Tauon/releases/download/v#{version}/Tauon.dmg"
  name "tauon"
  desc "Music player from another galaxy"
  homepage "https://tauonmusicbox.rocks/"

  livecheck do
    url "https://github.com/Taiko2k/Tauon/releases"
    strategy :github_latest
    regex(/v(\d+(?:\.\d+)+)/i)
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Tauon.app"

  zap trash: [
    "~/.cache/TauonMusicBox",
    "~/.local/share/TauonMusicBox",
  ]
end
