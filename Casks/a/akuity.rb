cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261202075955-92d391491c66"
  sha256 arm:          "1503e3c4fd7eec0a29010b6287f7ace0b0d99658ce97c642dda30850b7152aa5",
         intel:        "3f1a567d6152ad6782d7bf341c5ae3875df30d73b341b17e184ccb2bfccaa728",
         arm64_linux:  "6f51a19114dcdcccab3b2b4321e3d37b4e3dfe7c4466df105d1f567495a9550e",
         x86_64_linux: "3e3c094f4c6896f5960fb386f705769a752345bf07cb6cf210b49e9665b70559"

  url "https://dl.akuity.io/akuity-cli/v#{version}/#{os}/#{arch}/akuity"
  name "Akuity"
  desc "Management tool for the Akuity Platform"
  homepage "https://akuity.io/"

  livecheck do
    url "https://dl.akuity.io/akuity-cli/stable.txt"
    regex(/^v?(\d+(?:\.\d+)+.*)$/i)
  end

  binary "akuity"

  zap trash: "~/.config/akuity"
end
