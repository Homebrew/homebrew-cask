cask "consul" do
  arch arm: "arm64", intel: "amd64"

  version "2.1.1"
  sha256 arm:   "f8ab4b38edbabb4fe789491e007711122d47a4ef3c60f81cf1d82f3ce071bad2",
         intel: "35cc5605dfa97e796b6195944b0be1f7b39571a9b89f5159b36224a50d33c25e"

  url "https://releases.hashicorp.com/consul/#{version}/consul_#{version}_darwin_#{arch}.zip"
  name "Consul"
  desc "Tool for service discovery, monitoring and configuration"
  homepage "https://www.consul.io/"

  livecheck do
    url "https://releases.hashicorp.com/consul/"
    regex(%r{href=.*?/v?(\d+(?:\.\d+)+)/}i)
  end

  depends_on :macos

  binary "consul"

  zap :not_required
end
