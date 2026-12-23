cask "stencil-tern" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.3,20261223-151650-8055aad"
  sha256 arm:   "7beb34493531825ff0dc9ac22446bf8112b3f10e4acb3cb3fe09b233d989be4b",
         intel: "93965ff80034b948fd2b77ddbbddf82065e8f998500d5bdb80fc4dcbb3306ae0"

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
