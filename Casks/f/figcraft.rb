cask "figcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.19.0"
  sha256 arm:          "42310e6653ed43124a167a566e43a0837897579f008276323eda62ab4a51448e",
         intel:        "42310e6653ed43124a167a566e43a0837897579f008276323eda62ab4a51448e",
         arm64_linux:  "eac02874f85cc8b4325948a3aa2d954be994d8c8cb594a58536f09f57ff8e716",
         x86_64_linux: "3bf567cdb376cca02ad813fe7b0bb7564e2d14eb94ffa9f87fed588e791d5b51"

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
