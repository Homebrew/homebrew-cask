cask "godot-mono" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos.#{arch}", linux: "linux_#{arch}"

  version "4.8"
  sha256 arm:          "71418f020fb7e90fdf87c8ff5c2dc9c260b650bde52fada4ba55d191cb9e6f22",
         intel:        "f3f4ef15a630ca09ab8fb10d33aa962e157e7a0db3b4ee4ed3131322905ea635",
         arm64_linux:  "6946f7e3d97385fac411b004b49c677f6b4ac3b8de569cb3f4cd597753dd277e",
         x86_64_linux: "f470bda737ca82c46049b8a94886f56242652b3d65e3dae40606a34a53d60324"

  on_macos do
    depends_on cask: "dotnet-sdk"
    depends_on macos: :ventura

    app "Godot_mono.app"
    command_wrapper "godot-mono",
                    executable: "#{appdir}/Godot_mono.app/Contents/MacOS/Godot"

    uninstall quit: "org.godotengine.godot"

    zap trash: [
      "~/Library/Application Support/Godot",
      "~/Library/Caches/Godot",
      "~/Library/Saved Application State/org.godotengine.godot.savedState",
    ]
  end
  on_linux do
    depends_on formula: "dotnet"

    # The editor must stay next to its `GodotSharp` directory, and needs to find
    # the .NET SDK when launched from outside a Homebrew-aware shell.
    command_wrapper "godot-mono",
                    executable: "#{staged_path}/Godot_v#{version}-stable_mono_linux_#{arch}/" \
                                "Godot_v#{version}-stable_mono_linux.#{arch}",
                    env:        {
                      "DOTNET_ROOT" => "#{HOMEBREW_PREFIX}/opt/dotnet/libexec",
                      "PATH"        => "#{HOMEBREW_PREFIX}/opt/dotnet/bin:$PATH",
                    }

    zap trash: [
      "~/.cache/godot",
      "~/.config/godot",
      "~/.local/share/godot",
    ]
  end

  url "https://github.com/godotengine/godot/releases/download/#{version}-stable/Godot_v#{version}-stable_mono_#{os}.zip"
  name "Godot Engine"
  desc "C# scripting capable version of Godot game engine"
  homepage "https://godotengine.org/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)[._-]stable$/i)
    strategy :github_latest
  end
end
