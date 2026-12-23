cask "muse-code" do
  arch arm: "aarch64", intel: "x86"
  os macos: "macos", linux: "linux"

  version "1.5.5-R11585.1"
  sha256 arm:          "5912277c370f588216b182d2df9b747cf0cfe019cb68d4b3ea5b4a4642bde272",
         intel:        "090887eea7ddd74cad650fb4974d35492e21fcb2daabfda57f93570dcdfec41e",
         arm64_linux:  "ca1f71034563d1542d8a0d3a78cf1f2ecc1aa9342fa2976de66de3f04e102a13",
         x86_64_linux: "cd34211ca3e22a1847108c0ea2631a54f5e682b5c4ccda2312443685cde409af"

  on_macos do
    depends_on macos: :monterey
  end

  url "https://lookaside.facebook.com/lookaside/muse/download/?channel=muse&version=#{version}&file=muse-#{arch}-#{os}"
  name "Muse Code"
  desc "Interactive terminal coding agent"
  homepage "https://dev.meta.ai/"

  livecheck do
    url "https://api.meta.ai/muse-code/channels/muse-stable"
    strategy :json do |json|
      json["version"]
    end
  end

  binary "muse-#{arch}-#{os}", target: "muse"

  zap trash: [
    "~/.config/muse",
    "~/.local/share/muse",
  ]
end
