cask "greycard" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "#{arch}-macos.dmg", linux: "linux-#{arch}.AppImage"

  version "0.15.0"
  sha256 arm:          "3bddc84b9795d4acf4b213122b21c014acc96235efc3391ec2ed1824ab89cc46",
         intel:        "f599ef6270d935f94e9fae119ff0a7be07fd06602848d63ba69c7a27858e65d8",
         arm64_linux:  "ae37112d4cc65511a24a805a7c1515afaee55f25659bf1b061b398e967fec0ac",
         x86_64_linux: "d301e8703d48a7d42f798b445adcc071dcfa5daedee181109875518654c8c550"

  on_macos do
    depends_on macos: :ventura

    app "greycard.app"
    binary "#{appdir}/greycard.app/Contents/MacOS/greycard"

    # Only what the app manages is trashed. The presets, camera profiles and
    # looks beside these files are the user's own, and are left where they are.
    zap trash: [
      "~/Library/Application Support/greycard/export-queue.json",
      "~/Library/Application Support/greycard/install-id",
      "~/Library/Application Support/greycard/library.sqlite",
      "~/Library/Application Support/greycard/library.sqlite-shm",
      "~/Library/Application Support/greycard/library.sqlite-wal",
      "~/Library/Application Support/greycard/settings.json",
      "~/Library/Application Support/greycard/settings.json.bad",
      "~/Library/Caches/greycard",
      "~/Library/Logs/greycard",
      "~/Library/Preferences/org.greycard.greycard.plist",
      "~/Library/Saved Application State/org.greycard.greycard.savedState",
    ]
  end
  on_linux do
    app_image "greycard-#{version}-linux-#{arch}.AppImage", target: "greycard.AppImage"
    binary "greycard-#{version}-linux-#{arch}.AppImage", target: "greycard"

    # Only what the app manages is trashed. User presets, collections,
    # looks and camera profiles are left where they are.
    zap trash: [
      "~/.cache/greycard",
      "~/.config/greycard/export-queue.json",
      "~/.config/greycard/install-id",
      "~/.config/greycard/opening.lock",
      "~/.config/greycard/settings.json",
      "~/.config/greycard/settings.json.bad",
      "~/.local/share/greycard/library.sqlite",
      "~/.local/share/greycard/library.sqlite-shm",
      "~/.local/share/greycard/library.sqlite-wal",
      "~/.local/state/greycard",
    ]
  end

  url "https://github.com/jessolmstead/greycard/releases/download/v#{version}/greycard-#{version}-#{os}"
  name "greycard"
  desc "Raw photo editor"
  homepage "https://greycard.org/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
