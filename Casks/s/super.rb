cask "super" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.6.0"
  sha256 arm:          "8ca3419baac311f5d0d8197b418766a0cd4466ce24e654aca0e8285fe3de0b97",
         intel:        "03c287ed0b8192cfae74ce4d2e77b4d3f1ca678798f95a11eff256877beb51a9",
         arm64_linux:  "0b256a11b21a69ecb46cf6075874d3e5bd7adf5e148d1ddc069d23ebc0ff1714",
         x86_64_linux: "67d0ffae51a095d0c85bf3cd70ea06cd5656b296463d319df4106c4291b63044"

  url "https://github.com/superdb/super/releases/download/v#{version}/super-v#{version}.#{os}-#{arch}.tar.gz"
  name "SuperDB"
  desc "Analytics database that fuses structured and semi-structured data"
  homepage "https://superdb.org/"

  binary "super"

  zap :not_required
end
