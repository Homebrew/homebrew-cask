cask "stencil-tern" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.6,20261228-030442-d6485d8"
  sha256 arm:   "80d427a65dc0b1ed3717a0f040043d5da18e40c4a926d5a2285198f06b7d2484",
         intel: "c8b14ee4280fa5a84a84438bbf8148f091a5a1730ffcc76f268f92615dc662ca"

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
