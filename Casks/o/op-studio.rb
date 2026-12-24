cask "op-studio" do
  arch arm: "arm64", intel: "x64"

  version "0.10.2"
  sha256 arm:   "3bb3149367d84e8edd505cfdd0146422db835acd3e3616a17af4c6657859e059",
         intel: "1aec541d67590fb6665e8d837855d7771272600bb4455211a1fc0817cda6e45d"

  url "https://github.com/ZSeven-W/op-studio/releases/download/v#{version}/OpenPencil-#{version}-#{arch}-mac.dmg"
  name "OP Studio"
  desc "Vector design, prototyping and 3D modelling tool"
  homepage "https://op.zseven.tech/"

  # This repository also tags agent plugins, such as codex-v0.3.14.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :macos

  app "OP Studio.app"

  zap trash: [
        "~/.openpencil/agents.json",
        "~/.openpencil/ui.json",
        "~/Library/Application Support/openpencil/{settings,window}.json*",
        "~/Library/Caches/openpencil",
        "~/Library/Preferences/com.zseven-w.openpencil.plist",
      ],
      rmdir: "~/Library/Application Support/openpencil"
end
