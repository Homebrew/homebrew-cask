cask "stencil-tern" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.4,20261224-172401-9f6b5a5"
  sha256 arm:   "b3df86e8678644b778616c81df1f5e759b4102a10275d721f3b8075552ef63bf",
         intel: "85bbbe365a75975bef1c0307f927c4d30dcf21a623f1c90b3fac381e2f09405d"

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
