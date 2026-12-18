cask "muse-code" do
  arch arm: "aarch64", intel: "x86"
  os macos: "macos", linux: "linux"

  version "1.5.1-R11278.1"
  sha256 arm:          "b412695ab374939b701bec2811f934e14effdcc2a784968e45aa044fcdd159f1",
         intel:        "e3445c328061aa7630991f522defea91f7e05f0c88f5e923e44fff4d64c0179f",
         arm64_linux:  "132420aa4fc4fc53adfea24443274bc62fe5648a44987854096803fc47e9f0de",
         x86_64_linux: "2b1058e2aff3ed9e5d80c07a9e293ba90f27409efae0b1d9dff728c32197fbec"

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
