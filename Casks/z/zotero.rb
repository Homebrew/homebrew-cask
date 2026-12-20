cask "zotero" do
  arch arm: "arm64", intel: "x86_64"
  url_end = on_system_conditional macos: ".dmg", linux: "_linux-#{arch}.tar.xz"
  platform = on_system_conditional macos: "mac", linux: "linux-#{arch}"

  on_macos do
    version "10.0.11"
    sha256 "55664ccb566a649b0a8f572bd3f6aaee462c2b61c020707c370b8a6aa6181d5f"

    conflicts_with cask: "zotero@beta"

    app "Zotero.app"

    uninstall quit: "org.zotero.zotero"

    zap trash: [
          "~/Library/Application Scripts/org.zotero.SafariExtensionApp.SafariExtension",
          "~/Library/Application Scripts/org.zotero.zotero.SafariExtension",
          "~/Library/Application Scripts/org.zotero.zotero.SafariWebExtension",
          "~/Library/Application Support/Zotero",
          "~/Library/Caches/Zotero",
          "~/Library/Containers/org.zotero.SafariExtensionApp.SafariExtension",
          "~/Library/Containers/org.zotero.zotero.SafariExtension",
          "~/Library/Containers/org.zotero.zotero.SafariWebExtension",
          "~/Library/Preferences/org.zotero.zotero.plist",
          "~/Library/Saved Application State/org.zotero.zotero.savedState",
        ],
        rmdir: "~/Zotero"
  end
  on_linux do
    version "10.0.11"
    sha256 arm64_linux:  "9ab17d62765112abedeb5eb94dc0e90b149c02c34d25f4de4e7b54b640f18bc8",
           x86_64_linux: "5e86706d8e6f326d2d88e3f657f4a60012359b2d16f2aae1cd3e686320b2dc77"

    binary "Zotero_linux-#{arch}/zotero"
    artifact "Zotero_linux-#{arch}/zotero.desktop", target: "~/.local/share/applications/zotero.desktop"

    preflight_steps do
      inreplace "Zotero_linux-{{arch}}/zotero.desktop", /^Exec=.+$/,
                "Exec={{staged_path}}/Zotero_linux-{{arch}}/zotero -url %U"
      inreplace "Zotero_linux-{{arch}}/zotero.desktop", /^Icon=.+$/,
                "Icon={{staged_path}}/Zotero_linux-{{arch}}/icons/icon128.png"
    end

    zap trash: [
          "~/.cache/zotero",
          "~/.zotero",
        ],
        rmdir: "~/Zotero"
  end

  url "https://download.zotero.org/client/release/#{version}/Zotero-#{version}#{url_end}"
  name "Zotero"
  desc "Collect, organise, cite, and share research sources"
  homepage "https://www.zotero.org/"

  livecheck do
    url "https://www.zotero.org/download/client/dl?channel=release&platform=#{platform}"
    regex(/Zotero[._-]v?(\d+(?:\.\d+)+)/i)
    strategy :header_match
  end

  auto_updates true
end
