cask "muse-code" do
  arch arm: "aarch64", intel: "x86"
  os macos: "macos", linux: "linux"

  version "1.5.4-R11531.1"
  sha256 arm:          "2b8add1e769f5cd2366996ef17e08c7d6a7da4e9cace1dbb7bc9d14f00ac1e6f",
         intel:        "e250ecac584a95b8469a86a2be52532f76b7659cedccfe1bd74302642ab31140",
         arm64_linux:  "517597153eda8db27efa99b318e663b6e8efb7ea88f0c4131626a77ceda6c018",
         x86_64_linux: "1c0648c6ebae998b31b94e5ff9f5d6779332ec4cd6b61b0e68b273905bb7f8c8"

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
