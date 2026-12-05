cask "tscr" do
  arch arm: "arm64", intel: "x86_64"

  version "3.0.0.3"
  sha256 arm64_linux:  "3494870ba732f52e70d1ebd8bad5dc36ad1182bd35d638d72513a08065f20774",
         x86_64_linux: "47ba67cc37e13fdb0e0d64a2ca6f39ddf1f5c98d7c45aa1767dc7930fd488c11"

  url "https://github.com/DMJV-Tech/TSCR-Releases/releases/download/v#{version}/TSCR-linux-#{arch}.zip"
  name "TSCR - Top Secret Chrono Crypt"
  desc "Cross-platform hybrid data, secrets & identity security platform"
  homepage "https://tscr.x10.mx/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :linux

  binary "TSCR", target: "tscr"

  zap trash: [
    "~/.cache/DMJV/TSCR",
    "~/.cache/TSCR",
  ]
end
