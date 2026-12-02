cask "sprites" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "2026-12-02"
  sha256 arm:          "9b09630ab38e50f2caa2a46214e10eacdb2a8810afb1af8e718d76838d9b32eb",
         arm64_linux:  "69047918e86346c3ea7e5dd78c7fd62aa89d8f547a89f575f907007fd25931e2",
         x86_64_linux: "81669fd39b92fccaceb4d4eeabc8812a4558f6709094da89a91264825c470f10"

  on_macos do
    depends_on arch: :arm64
  end

  url "https://sprites.dev/dl/client/#{version}/sprite-#{os}-#{arch}"
  name "Sprites CLI"
  desc "Command-line interface for Fly.io Sprites"
  homepage "https://sprites.dev/"

  livecheck do
    url "https://sprites.dev/dl/client/latest"
    regex(/^v?(\d+(?:[.-]\w+)+)$/i)
  end

  rename "*", "sprite"

  binary "sprite"
  generate_completions_from_executable "sprite", "completion"

  zap trash: "~/.sprites"
end
