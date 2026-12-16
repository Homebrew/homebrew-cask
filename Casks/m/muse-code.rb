cask "muse-code" do
  arch arm: "aarch64", intel: "x86"
  os macos: "macos", linux: "linux"

  version "1.5.0-R11039.1"
  sha256 arm:          "16bd51c3ffbc175f60537a364c87a5277efa000e68703eaea32312c2d5fab223",
         intel:        "14e76c853b0ed18442eaa94ac6ea8e4682662cf8519ea53566bb8b3dfaed557c",
         arm64_linux:  "f93d50f77f28344fe3ca10d15cd31114088e41d269e5b03a89d5362af1698666",
         x86_64_linux: "7dba01d1065a465f30db9a2042cc257cfd754975f34313e26f4ae8ab5240428d"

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
