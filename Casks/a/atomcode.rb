cask "atomcode" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "5.2.10"
  sha256 arm:          "366f25b517bb66647fe0d721f5d98e3acc01cd05f981e8136d8770f73d395b84",
         intel:        "6154c0136346af1fda00b92ea270f75b0acd9b4f1da58741f815ccff91da3398",
         arm64_linux:  "faf34eb8210a03e108fbae19150fe60a34083a930314e02f60675c0961d982b5",
         x86_64_linux: "666b49ea4e950f6cd93a6f2ab15ba6273aab0500cbef65e439fe10d651c833aa"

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
