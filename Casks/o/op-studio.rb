cask "op-studio" do
  arch arm: "arm64", intel: "x64"

  version "0.11.0"
  sha256 arm:   "387e64a3c26c2900d49730e2ee577a67ea00a06c5585b04c57bef77abb4c17c7",
         intel: "7096d3dceffc114c8a6be3d8366ad7fd4c922c362f55caec67045f18d6ad9b54"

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
