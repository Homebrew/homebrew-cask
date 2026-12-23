cask "http-toolkit" do
  arch arm: "arm64", intel: "x64"
  os macos: "dmg", linux: "AppImage"

  version "1.28.0"
  sha256 arm:          "1ea4fe0ce1d61a01c7687a60e3666160ba2af84a92d49b85c682705977b060c3",
         intel:        "057e743ad3a9f24e8034097ee75ec1c96821974edbc252c3e568832aec6ad1fd",
         arm64_linux:  "a7e2ff01082e286a33405de74a942d96aedfe30f167461d380d85b61cdd36b63",
         x86_64_linux: "2e8988468d86fb62cabb17f04b9c74ef5b4f34fa8750b0bb7cc5d5b546c58fcd"

  on_macos do
    depends_on macos: :monterey

    app "HTTP Toolkit.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/tech.httptoolkit.desktop.sfl*",
      "~/Library/Application Support/HTTP Toolkit",
      "~/Library/Caches/httptoolkit-server",
      "~/Library/Logs/HTTP Toolkit",
      "~/Library/Preferences/httptoolkit",
      "~/Library/Preferences/tech.httptoolkit.desktop.plist",
      "~/Library/Saved Application State/tech.httptoolkit.desktop.savedState",
    ]
  end
  on_linux do
    app_image "HttpToolkit-#{version}-#{arch}.AppImage", target: "HTTP Toolkit.AppImage"

    zap trash: [
      "~/.cache/httptoolkit-server",
      "~/.config/httptoolkit",
    ]
  end

  url "https://github.com/httptoolkit/httptoolkit-desktop/releases/download/v#{version}/HttpToolkit-#{version}-#{arch}.#{os}"
  name "HTTP Toolkit"
  desc "HTTP(S) debugging proxy, analyzer, and client"
  homepage "https://httptoolkit.tech/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
