cask "wingtrill" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.11.34"
  sha256 arm:          "fa6e4b055e7db9f80c5117f949dff1f6e7cd640c21334b9774176a34950337ed",
         intel:        "bc283a77e4de9fbcdaf37e574bc156cf3df314a6244bdde8005c033df0c0c064",
         arm64_linux:  "05de2ed29a3ee46d4d891a4df0bec3e87a475f01f34a6ddb3105008d812eeae9",
         x86_64_linux: "96d7f86a7eefba14c000576e5acded620065e2703093c5efd4ada506dc310488"

  url "https://s3.wingtrill.com/downloads/cli/#{version}/wingtrill-#{os}-#{arch}"
  name "WingTrill"
  desc "Terminal client for workspace AI agents, channels and approvals"
  homepage "https://wingtrill.com/"

  livecheck do
    url "https://s3.wingtrill.com/downloads/cli/stable.txt"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  binary "wingtrill-#{os}-#{arch}", target: "wingtrill"

  zap trash: [
    "~/.config/wingtrill",
    "~/.wingtrill/voice",
  ]
end
