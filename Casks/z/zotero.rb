cask "zotero" do
  arch arm: "arm64", intel: "x86_64"
  url_end = on_system_conditional macos: ".dmg", linux: "_linux-#{arch}.tar.xz"
  platform = on_system_conditional macos: "mac", linux: "linux-#{arch}"

  on_macos do
    version "10.0.10"
    sha256 "4685cbae88441639ed3f2a8dd598e631f3b4d9ec7cef4458f1a5725b916df4c1"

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
    version "10.0.10"
    sha256 arm64_linux:  "30911a71c9af995eb2cdf4730f965277e2f7dc90c67aa18d11e854eda4b243cf",
           x86_64_linux: "2b2fbf300b3264e62a8acb5d944696001c3ff6631934620ce5f0b9621e85354d"

    binary "Zotero_linux-#{arch}/zotero"
    artifact "Zotero_linux-#{arch}/zotero.desktop", target: "~/.local/share/applications/zotero.desktop"

    preflight_steps do
      inreplace "Zotero_linux-#{arch}/zotero.desktop", /^Exec=.+$/,
                "Exec={{staged_path}}/Zotero_linux-{{arch}}/zotero -url %U"
      inreplace "Zotero_linux-#{arch}/zotero.desktop", /^Icon=.+$/,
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
