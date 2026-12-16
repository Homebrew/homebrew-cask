cask "lattice" do
  arch arm: "aarch64", intel: "x64"

  version "0.31.0"
  sha256 arm:   "4068e6c85a565805a6a63bd18465bbed67e4d9788b394f8b30d4b5aff8833aac",
         intel: "fd1f52dc3abbbb9749b1ecd6a3113f011d1510adc50028c8e6c12d0c7ab8c7f8"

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
