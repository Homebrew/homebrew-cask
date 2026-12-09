cask "muse-code" do
  arch arm: "aarch64", intel: "x86"
  os macos: "macos", linux: "linux"

  version "1.4.28-R10562.1"
  sha256 arm:          "b1d3a4032de4adceb19e247e1a423d1c4b0edaf425b1627333413382411a956e",
         intel:        "1325a2dc30e34766dd0306e3fa90a4b3155af677861cbaa59e021289c4ad4497",
         arm64_linux:  "393b3b966506ea0d6576ac3e7dc0327873d1c1fb2845561033061a631b708246",
         x86_64_linux: "987080744b3928c3dd9b6ad1165632991b089c044609af7daec1efcd303d4202"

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
