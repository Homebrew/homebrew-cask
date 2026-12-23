cask "gopher64" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: ".zip"

  version "1.2.6"
  sha256 arm:          "5ccef5765580c52785df3d388d41a1f07aa805c18f1332ac7619c81077669074",
         arm64_linux:  "05f5ae8c60e1f5ca228defa1f9df64d5374287ec945e8f12a4a451c1b0e963c2",
         x86_64_linux: "e2664b91efaac4ea344a658426b7c84a4af35353b029b2d769679b6cd3318c85"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    app "Gopher64.app"

    zap trash: [
      "~/Library/Application Scripts/io.github.gopher64.gopher64",
      "~/Library/Containers/io.github.gopher64.gopher64",
    ]
  end
  on_linux do
    binary "gopher64-linux-#{arch}", target: "gopher64"

    zap trash: [
      "~/.cache/gopher64",
      "~/.config/gopher64",
      "~/.local/share/gopher64",
    ]
  end

  url "https://github.com/gopher64/gopher64/releases/download/v#{version}/gopher64-#{os}-#{arch}#{url_end}"
  name "Gopher64"
  desc "N64 emulator"
  homepage "https://github.com/gopher64/gopher64"

  livecheck do
    url :url
    strategy :github_latest
  end
end
