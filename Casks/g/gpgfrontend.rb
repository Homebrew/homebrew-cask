cask "gpgfrontend" do
  macos_version = nil

  on_arm do
    on_ventura :or_older do
      macos_version = "13"

      version "2.1.10"
      sha256 "f611956a9b3d7b8a2dfda11a93ebe10ef64100e144890df5efcbd61a4aeb5a37"

      livecheck do
        skip "Legacy version"
      end

      caveats do
        requires_rosetta
      end
    end
    on_sonoma do
      macos_version = "14"

      version "2.2.1"
      sha256 "b263c1e6576a3ec06e38379f433cbc1a86c99bcadd96214ba4ed96fd9f699873"

      livecheck do
        skip "Legacy version"
      end
    end
    on_sequoia :or_newer do
      version "2.3.0"

      on_sequoia do
        macos_version = "15"

        sha256 "2605861779f3ed29aff60ae81e3b07c712f764d592bfbc033321937d0edb33e5"
      end
      on_tahoe :or_newer do
        macos_version = "26"

        sha256 "d11179a8fbc10847d7828f435fbad03d3ff3969326d2438bfeec9a9ab36ddf3e"
      end
    end
  end
  on_intel do
    on_sonoma :or_older do
      macos_version = "13"

      version "2.1.10"
      sha256 "f611956a9b3d7b8a2dfda11a93ebe10ef64100e144890df5efcbd61a4aeb5a37"

      livecheck do
        skip "Legacy version"
      end
    end
    on_sequoia :or_newer do
      version "2.2.6"

      on_sequoia do
        macos_version = "15-intel"

        sha256 "a69e685eed03acacf8399f0b5b95fb3391340958286d1845fbc2d7b2fd4998b6"
      end
      on_tahoe :or_newer do
        macos_version = "26-intel"

        sha256 "070ef2665d534251a3579edc1ede829ff66ccecf12630f8502ddc8564cc9dfa7"
      end

      livecheck do
        skip "Legacy version"
      end
    end
  end

  url "https://github.com/saturneric/GpgFrontend/releases/download/v#{version}/GpgFrontend-#{version}-macos-#{macos_version}.dmg"
  name "GpgFrontend"
  desc "OpenPGP/GnuPG crypto, sign and key management tool"
  homepage "https://gpgfrontend.bktus.com/"

  depends_on formula: "gnupg"
  depends_on macos: :ventura

  app "GpgFrontend.app"

  uninstall quit: "com.bktus.gpgfrontend"

  zap trash: [
    "~/Library/Application Scripts/pub.gpgfrontend.gpgfrontend",
    "~/Library/Application Support/GpgFrontend",
    "~/Library/Containers/pub.gpgfrontend.gpgfrontend",
    "~/Library/Preferences/com.bktus.gpgfrontend.GpgFrontend.plist",
    "~/Library/Preferences/com.bktus.GpgFrontend.plist",
    "~/Library/Preferences/GpgFrontend",
    "~/Library/Preferences/GpgFrontend.plist",
    "~/Library/Preferences/pub.gpgfrontend.gpgfrontend.plist",
    "~/Library/Saved Application State/pub.gpgfrontend.gpgfrontend.savedState",
    "~/Library/WebKit/com.bktus.gpgfrontend",
  ]
end
