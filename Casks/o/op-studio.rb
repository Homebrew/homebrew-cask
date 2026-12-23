cask "op-studio" do
  arch arm: "arm64", intel: "x64"

  version "0.10.1"
  sha256 arm:   "8a0bcc2027f2c3ae28ba533ec52398ced3dcfe47ee6e1207b758bb4e553fa161",
         intel: "67a720ce0840a23d3720cd04e1664ff1045a3235b6c02534673dc60f3502b2a1"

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
