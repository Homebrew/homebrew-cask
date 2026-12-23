cask "godot" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos.#{arch}", linux: "linux.#{arch}"

  version "4.8"
  sha256 arm:          "dfeed8673bc0795672fd895cec7ec0b0a7fe11185b1bff75cfe9883af6f1868a",
         intel:        "257f25b6b488a922db01ada7bb417284d77b8655cde27bb7f52a2835db39fdde",
         arm64_linux:  "0d9b5588338eec74d190e0b48f2c5667a67dbfc6571be2ef1372a1363fdda8eb",
         x86_64_linux: "df6cc1aa1dab73ae61bfe9607a4cbcd8e9d8312f1c2792bc7234c2c3bb3b8893"

  on_macos do
    depends_on macos: :ventura

    app "Godot.app"
    binary "#{appdir}/Godot.app/Contents/MacOS/Godot", target: "godot"

    uninstall quit: "org.godotengine.godot"

    zap trash: [
      "~/Library/Application Support/Godot",
      "~/Library/Caches/Godot",
      "~/Library/Saved Application State/org.godotengine.godot.savedState",
    ]
  end
  on_linux do
    binary "Godot_v#{version}-stable_linux.#{arch}", target: "godot"

    zap trash: [
      "~/.cache/godot",
      "~/.config/godot",
      "~/.local/share/godot",
    ]
  end

  url "https://github.com/godotengine/godot/releases/download/#{version}-stable/Godot_v#{version}-stable_#{os}.zip"
  name "Godot Engine"
  desc "2D and 3D game engine"
  homepage "https://godotengine.org/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)[._-]stable$/i)
    strategy :github_latest
  end

  conflicts_with cask: "godot@3"
end
