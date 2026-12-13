cask "lattice" do
  arch arm: "aarch64", intel: "x64"

  version "0.30.0"
  sha256 arm:   "31c935e00a12911f402bc005b0f3aad27a8b7db560894b40367d9f3b1dfc538a",
         intel: "977b33a001746f0dbcee5969dccb4fb1b1dfb38e40d61f96a09d10b922493b9b"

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
