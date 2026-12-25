cask "lattice" do
  arch arm: "aarch64", intel: "x64"

  version "0.39.0"
  sha256 arm:   "294c3749231bf8f3c9d562fe6e8fa77f08e59973c2b9b0d2a3993800fae7ffff",
         intel: "57a2a15214fd2705266a37fc9993f722058b202e78c3861d08123edf47dd8371"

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
