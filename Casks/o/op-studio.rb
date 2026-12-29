cask "op-studio" do
  arch arm: "arm64", intel: "x64"

  version "0.11.1"
  sha256 arm:   "d9d6f613796620f98820cdaca9625ce04ecd0a00d35e6581df8ee57b814a10e2",
         intel: "b43b496d311f5ecc7ca80d4bc083fd2e38015116ee5bdf3faeb57ca814e48c02"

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
