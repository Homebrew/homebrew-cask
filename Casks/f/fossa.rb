cask "fossa" do
  arch arm: "arm64", intel: "amd64"

  version "3.22.0"
  sha256 arm:   "da400acb87ed96898a7c4e693b9f5ab60c35b76106c9f7b06d5fe2cc72953363",
         intel: "4d2e67f183b53be1a7377be384e90c8a102289bf82e9ccac35c173ed18ad72ce"

  url "https://github.com/fossas/fossa-cli/releases/download/v#{version}/fossa_#{version}_darwin_#{arch}.zip"
  name "FOSSA"
  desc "Zero-configuration polyglot dependency analysis tool"
  homepage "https://fossa.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  binary "fossa"

  zap :not_required
end
