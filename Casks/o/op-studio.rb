cask "op-studio" do
  arch arm: "arm64", intel: "x64"

  version "0.11.2"
  sha256 arm:   "7925e167bd15ac3beebac4d750ae0a930b5b2333f4fec21c79dfc31772c3a18b",
         intel: "c45cb1e2c2b6aec6e46cdfff8f89aa263f9244ab4a025995ba7795da99f213bb"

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
