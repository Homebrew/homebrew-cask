cask "dusklight" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "zip", linux: "AppImage"

  version "2.0.4"
  sha256 arm:          "ce9c1115360dd233292b71fed156aea7b0f561c61e75be975db22fc39f2c2f0d",
         intel:        "97e3cd94a437d873ba919f1974ecfbe4e301c50f8a4a28162cb0b554611b7776",
         arm64_linux:  "67bda4c9705b8855625f48ae3e1443282113344bb60107f5ade36aaa2d18a67d",
         x86_64_linux: "63f677eb2514ac7763aca1d52618a7e991d939181f55781c7d433dd955d06cfd"

  on_macos do
    depends_on macos: :monterey

    app "Dusklight.app"

    zap trash: "~/Library/Application Support/TwilitRealm"
  end
  on_linux do
    app_image "Dusklight-v#{version}-linux-#{arch}.AppImage", target: "Dusklight.AppImage"

    zap trash: "~/.local/share/TwilitRealm"
  end

  url "https://github.com/TwilitRealm/dusklight/releases/download/v#{version}/Dusklight-v#{version}-#{os}-#{arch}.#{url_end}"
  name "Dusklight"
  desc "Reverse-engineered reimplementation of Twilight Princess"
  homepage "https://twilitrealm.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
