cask "lattice" do
  arch arm: "aarch64", intel: "x64"

  version "0.34.0"
  sha256 arm:   "9d9eb02e7a11ba680bcc66a6c4f22aff0951109139b8a81d9d7de8687b6da7ad",
         intel: "6f76cc2f18bafe9195ec16ac89c602c733fef7272000fa09ec6ef241731f8749"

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
