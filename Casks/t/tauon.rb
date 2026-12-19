cask "tauon" do
  version "15.2.0"
  sha256 "a7b49066eee0f7c6ad66f45f43d354609416fd4f5e065c68c108413ce4cf9192"

  url "https://github.com/Taiko2k/Tauon/releases/download/v#{version}/Tauon.dmg"
  name "Tauon"
  desc "Music player"
  homepage "https://tauonmusicbox.rocks/"
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Tauon.app"

  zap trash: [
    "~/.cache/TauonMusicBox",
    "~/.local/share/TauonMusicBox",
  ]
end
