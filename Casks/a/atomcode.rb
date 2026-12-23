cask "atomcode" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "5.3.0"
  sha256 arm:          "32f0e3aac838bd33ef1a8eede375468f355ac3f17ee1373bf32cfff70b5d615c",
         intel:        "cb874f21a87c473cd0f69c66e1489abf7beffc61dbd54ef3946a50efc765f58a",
         arm64_linux:  "eaef8eb7a65eb8917cc89513acaa589710acfb34778bb5c8544ab92d4e161b5f",
         x86_64_linux: "eb4775c78444c679433ef6d612dc622d37b4ca7fcdf09c6965c3a814f29e94a3"

  url "https://atomgit.com/atomgit_atomcode/atomcode/releases/download/v#{version}/atomcode-v#{version}-#{os}-#{arch}.tar.gz"
  name "AtomCode"
  desc "Open-source terminal AI coding agent"
  homepage "https://atomgit.com/atomgit_atomcode/atomcode"

  livecheck do
    url "https://api.atomgit.com/api/v5/repos/atomgit_atomcode/atomcode/releases/latest"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :json do |json, regex|
      match = json["tag_name"]&.match(regex)
      next if match.blank?

      match[1]
    end
  end

  binary "atomcode"

  zap rmdir: "~/.atomcode"
end
