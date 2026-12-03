cask "sentinel" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.41.1"
  sha256 arm:          "52bc7058e460d39abbb36b53f02bf5c75a847dc6f861294c962b57c95f8a47af",
         intel:        "d426d3b4b7b599505eaa8be2516e8fc016dbcdd9a4a51008c4b1fbf50a5b699b",
         arm64_linux:  "a2d609a59e051a57e7e335d8114a0adf035847d5a84853c4d8019407f75b5810",
         x86_64_linux: "c8b4e94aff4b9bcf62d2ede7f8f22829337b29ed9c8f52704e9d42d43a904822"

  url "https://releases.hashicorp.com/sentinel/#{version}/sentinel_#{version}_#{os}_#{arch}.zip"
  name "Sentinel"
  desc "Language and framework for policy as code"
  homepage "https://docs.hashicorp.com/sentinel"

  livecheck do
    url "https://releases.hashicorp.com/sentinel/"
    regex(%r{href=.*?/v?(\d+(?:\.\d+)+)/}i)
  end

  binary "sentinel"

  zap :not_required
end
