cask "lattice" do
  arch arm: "aarch64", intel: "x64"

  version "0.32.1"
  sha256 arm:   "8509179d2783b1e5027617833a59242e626729c2b14f774805cc6352366064dc",
         intel: "14f25862b67633ab1245dae4bfcfa226a364ae29b0ec92dc7f6f82793d9bc162"

  url "https://github.com/lattice-writer/lattice/releases/download/v#{version}/Lattice-native_#{version}_#{arch}.dmg"
  name "Lattice"
  desc "LaTeX editor"
  homepage "https://lattice-writer.github.io/lattice/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Lattice.app"

  zap trash: [
        "~/Library/Application Support/app.leo1oel.lattice",
        "~/Library/Application Support/app.leo1oel.researchwriter",
        "~/Library/Caches/app.leo1oel.researchwriter",
        "~/Library/Logs/app.leo1oel.researchwriter",
        "~/Library/Preferences/app.leo1oel.researchwriter.plist",
        "~/Library/WebKit/app.leo1oel.researchwriter",
      ],
      rmdir: "~/Documents/Lattice Tutorials"
end
