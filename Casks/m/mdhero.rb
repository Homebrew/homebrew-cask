cask "mdhero" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "dmg", linux: "AppImage"

  version "0.2.13"
  sha256 arm:          "ec7195a51300ddb6339c8a9c014a294752f87a35849ce2600012d10c89b78855",
         arm64_linux:  "d70d9183da6980037d19da1a7aa6464e2690c07b614f2ad2075dc4e101db5515",
         x86_64_linux: "06a72c1a09cc5c2ccabbbb95efe07368995aa35288212cbbd7bb821df5df01ab"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :monterey

    app "MDHero.app"

    zap trash: [
      "~/Library/Application Scripts/com.mdhero.app.quicklook",
      "~/Library/Application Support/com.mdhero.app",
      "~/Library/Caches/com.mdhero.app",
      "~/Library/Containers/com.mdhero.app.quicklook",
      "~/Library/WebKit/com.mdhero.app",
    ]
  end
  on_linux do
    app_image "MDHero_#{version}_#{arch}.#{os}", target: "MDHero.AppImage"

    zap trash: [
      "~/.config/com.mdhero.app",
      "~/.local/share/com.mdhero.app",
    ]
  end

  url "https://github.com/vaibhav-kakde-in/mdhero/releases/download/v#{version}/MDHero_#{version}_#{arch}.#{os}"
  name "MDHero"
  desc "Markdown viewer and editor"
  homepage "https://mdhero.app/"
end
