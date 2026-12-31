cask "stencil-tern" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.8,20261231-034035-17a8e81"
  sha256 arm:   "cfb3a6a52e51c96da9fabf8165a9c38686bcdb1359b27c0461db961c3096a74a",
         intel: "55f7ca54ca5502e653807182a8d28044321d78bf86bd05c92315f7288f79bfea"

  url "https://build.stencil.so/d/tern/#{version.csv.second}/Tern-#{version.csv.first}-macos-#{arch}.zip"
  name "Tern"
  desc "Terminal emulator"
  homepage "https://stencil.so/tern"

  livecheck do
    url "https://build.stencil.so/api/products/tern/latest/macos-#{arch}?channel=stable"
    strategy :json do |json|
      build = json["build"]
      next if build["version"].blank? || build["id"].blank?

      "#{build["version"]},#{build["id"]}"
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Tern.app"
  binary "#{appdir}/Tern.app/Contents/MacOS/tern"

  uninstall launchctl: [
              "so.stencil.tern.daemon",
              "so.stencil.tern.login",
              "so.stencil.tern.sandbox",
            ],
            quit:      [
              "so.stencil.tern",
              "so.stencil.tern.tray",
            ]

  zap trash: [
    "~/Library/Application Support/Tern",
    "~/Library/Caches/Tern",
    "~/Library/Logs/Tern",
    "~/Library/Preferences/so.stencil.tern.plist",
  ]
end
