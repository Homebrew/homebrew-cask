cask "freelens" do
  arch arm: "arm64", intel: "amd64"
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.2.0"
  sha256 arm:          "276ae2e88ad16e8955401a8570b14a4e1a81fda961bd8ced443fa362e20b726f",
         intel:        "00bdc769d8143ee96e4286408a003ae07f4b431a7357e65885654a577787c6be",
         arm64_linux:  "2fdfe3e986f15416a558df823ac9268b1d64f66a95c2701088644e7fa166d307",
         x86_64_linux: "0bbaf3f3afe0ee4f4498e71ff77a762f89af7668d33a382830ef0343277372be"

  on_macos do
    depends_on macos: :ventura

    app "Freelens.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/app.freelens.freelens.sfl*",
      "~/Library/Application Support/Freelens",
      "~/Library/Logs/Freelens",
      "~/Library/Preferences/app.freelens.Freelens.plist",
    ]
  end
  on_linux do
    app_image "Freelens-#{version}-linux-#{arch}.AppImage", target: "Freelens.AppImage"

    zap trash: "~/.config/Freelens"
  end

  url "https://github.com/freelensapp/freelens/releases/download/v#{version}/Freelens-#{version}-#{os}-#{arch}.#{url_end}"
  name "Freelens"
  desc "Kubernetes IDE"
  homepage "https://freelens.app/"

  conflicts_with cask: "freelens@nightly"
end
