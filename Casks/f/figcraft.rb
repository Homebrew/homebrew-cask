cask "figcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.20.0"
  sha256 arm:          "862249c3c6b1a814bd901e6d57275029324b84aa10175e4ed9b040e75d73887e",
         intel:        "862249c3c6b1a814bd901e6d57275029324b84aa10175e4ed9b040e75d73887e",
         arm64_linux:  "518829d197902e59a4f76ac6da1b12e78a2fb28793c1c995214412b3ce8bc7d9",
         x86_64_linux: "eea8dcd11f767ec2ac9a302721cb88228fd3341d855c978e2b88ff197d444c08"

  on_macos do
    app "FigCraft.app"

    zap trash: "~/Library/Application Support/FigCraft"
  end
  on_linux do
    app_image "figcraft-#{version}-linux-#{arch}.AppImage", target: "FigCraft.AppImage"

    zap trash: "~/.config/FigCraft"
  end

  url "https://github.com/storytold/figcraft/releases/download/v#{version}/figcraft-#{version}-#{os}-#{arch}.#{url_end}"
  name "FigCraft"
  desc "Interface design and prototyping tool"
  homepage "https://getartcraft.com/apps/figcraft"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
