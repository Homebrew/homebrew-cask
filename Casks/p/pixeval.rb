cask "pixeval" do
  arch arm: "arm64", intel: "x64"

  version "5.1.1"
  sha256 arm64_linux:  "542d31b6d8773a1968360d31682117b406f8d1a3e9e116af8640e24fee4ee897",
         x86_64_linux: "f45eec4300086bfa4bc0752e977931a55f058d1c7515acd189b59e06103f77fb"

  url "https://github.com/Pixeval/Pixeval/releases/download/#{version}/Pixeval-linux-#{arch}.AppImage"
  name "Pixeval"
  desc "Pixiv client"
  homepage "https://github.com/Pixeval/Pixeval"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :linux

  app_image "Pixeval-linux-#{arch}.AppImage", target: "Pixeval.AppImage"

  zap trash: "~/.local/share/Pixeval"
end
