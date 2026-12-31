cask "atomcode" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "5.3.2"
  sha256 arm:          "7f5a01be1e4b004f4250a49a4e8fb5835217d6f1ca4605bea4c6cbb76c5fea9f",
         intel:        "4cde7d528305e34c2e0a778fe263fba7fbe5bc21e071270db84a273e95ea6c42",
         arm64_linux:  "7cf2334697057a1cc6ef49e0511217b8b4b80eea1aa406b4d938dbe35e053f1b",
         x86_64_linux: "43e327aa82723fba23b6380f85b2912afc3d1521f9273cf9f1063259b305b344"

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
