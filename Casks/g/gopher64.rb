cask "gopher64" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: ".zip"

  version "1.2.8"
  sha256 arm:          "af2b57baf957b0fdd50c3f6ad4719f09e62f218060a35ddeb54af51852431668",
         arm64_linux:  "5615b9e2fde86e2b4b16179529d530091927e8f764c4b9f0acef10d80b349bce",
         x86_64_linux: "a9cc640edad804a361df519b2a95fdfd4ac47d0486ab4a49759d6c93b91f8551"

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
