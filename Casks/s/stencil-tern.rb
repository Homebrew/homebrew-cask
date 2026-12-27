cask "stencil-tern" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.5,20261227-063741-84aa050"
  sha256 arm:   "af6bd9c4e22e52fb5ab62903578e4a916f47fec365586221b41ed2e373611523",
         intel: "f42bd002854fb6ec25d19ed7c058214f015b2f5098fd39b20ff240cc86a47824"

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
