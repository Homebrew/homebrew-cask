cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.77.0"
  sha256 arm:          "a6735fb7a1fbed711c60ec84dfb06eb4657d546bd41a877352b25da06e62e3f6",
         intel:        "a6735fb7a1fbed711c60ec84dfb06eb4657d546bd41a877352b25da06e62e3f6",
         arm64_linux:  "6e3fcca7775e41ae8fab38da65cbfb39aab87d51f2fd39499b65742a0052aaf8",
         x86_64_linux: "b66d8aca21e0e469cdc34311ca06dd1de2ccf9372fd8b3d77d0ffbab34f8535d"

  on_macos do
    app "SolidCraft.app"

    zap trash: [
      "~/Library/Application Support/SolidCraft",
      "~/Library/Caches/SolidCraft",
      "~/Library/Preferences/ai.storyteller.solidcraft.plist",
      "~/Library/Preferences/io.tangencylabs.solidcraft.plist",
    ]
  end
  on_linux do
    app_image "solidcraft-#{version}-linux-#{arch}.AppImage", target: "SolidCraft.AppImage"

    zap trash: "~/.local/share/solidcraft"
  end

  url "https://github.com/tangency-labs/solidcraft/releases/download/v#{version}/solidcraft-#{version}-#{url_end}"
  name "SolidCraft"
  desc "Parametric 3D CAD modeller"
  homepage "https://solidcraft.io/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
