cask "atomcode" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "5.3.1"
  sha256 arm:          "c17fe975771905072f9332e428ea38641d1ffd72c3aeaf497057f67b96bd9a5d",
         intel:        "5a38efe0462000315af090f09a46cfdff6f9ca3d46f253fe6aeb27738ee791ba",
         arm64_linux:  "260e4c0c41f7a0a3cd1c3a60ae5644d250dfbe2e8521dc101cfb2bbc0716dfbd",
         x86_64_linux: "9ecaeb581bd33b47081b94222caec182155fd8f27753fc2d1ad843ad16f1b87b"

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
