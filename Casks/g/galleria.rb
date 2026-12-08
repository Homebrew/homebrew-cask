cask "galleria" do
  version "0.27.9"

  on_arm do
    sha256 "903b53b05e76afb9120caa58ff45a74e2c761ddf0276af9c423462791bdf49f2"

    url "https://github.com/ARYAN007H/galleria/releases/download/v#{version}/Galleria.Expressive_#{version}_aarch64.dmg",
        verified: "github.com/ARYAN007H/galleria/"
  end
  on_intel do
    sha256 "165e704fe8d6ce5b49dfba59205fa7abeb920e13505a35a55ae578961071ef51"

    url "https://github.com/ARYAN007H/galleria/releases/download/v#{version}/Galleria.Expressive_#{version}_x64.dmg",
        verified: "github.com/ARYAN007H/galleria/"
  end

  name "Galleria Expressive"
  desc "Offline-first photo library, darkroom and print atelier"
  homepage "https://aryan007h.github.io/galleria/"

  livecheck do
    url "https://github.com/ARYAN007H/galleria/releases/latest"
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Galleria Expressive.app"

  zap trash: [
    "~/Library/Application Support/com.galleria.app",
    "~/Library/Caches/com.galleria.app",
    "~/Library/Preferences/com.galleria.app.plist",
    "~/Library/Saved Application State/com.galleria.app.savedState",
    "~/Library/WebKit/com.galleria.app",
  ]
end
