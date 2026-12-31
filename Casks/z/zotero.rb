cask "zotero" do
  arch arm: "arm64", intel: "x86_64"
  url_end = on_system_conditional macos: ".dmg", linux: "_linux-#{arch}.tar.xz"
  platform = on_system_conditional macos: "mac", linux: "linux-#{arch}"

  on_macos do
    version "11.0.1"
    sha256 "defcef3294f252205126d68114362404bcfa882cf9ffa81b5cc23578af8c1487"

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
    version "11.0.1"
    sha256 arm64_linux:  "f22d966782c0dfc492f33ddfbf366c30c3fd51873419708771c63f8d0745c311",
           x86_64_linux: "97afeecde99d333ead5ba62d2b6b6fe9cf691e2434ac936eb66ca134e8e7d4b7"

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
