cask "flutter" do
  arch arm: on_system_conditional(macos: "_arm64")
  os macos: "macos", linux: "linux"
  archive_format = on_system_conditional macos: "zip", linux: "tar.xz"

  version "3.50.3"
  sha256 arm:          "2a6c9fef5472d4edf8ca56ac32ba9b09220146c10e07ca219cd4b7d65cb981ae",
         intel:        "f28ce50c8d1b6263bc9eba2f6e666e7d646a1d2d7e9260a8853e4c9618e38bde",
         x86_64_linux: "2e33e549e2dc61593bad95296ca55da2bae072c2d84e9c010d80a982037364ce"

  on_macos do
    suite "flutter", target: "#{HOMEBREW_PREFIX}/share/flutter"
  end
  on_linux do
    depends_on arch: :x86_64

    artifact "flutter", target: "#{HOMEBREW_PREFIX}/share/flutter"
  end

  url "https://storage.googleapis.com/flutter_infra_release/releases/stable/#{os}/flutter_#{os}#{arch}_#{version}-stable.#{archive_format}"
  name "Flutter SDK"
  desc "UI toolkit for building applications for mobile, web and desktop"
  homepage "https://flutter.dev/"

  livecheck do
    url "https://storage.googleapis.com/flutter_infra_release/releases/releases_#{os}.json"
    strategy :json do |json|
      json["releases"]&.map do |release|
        next if release["channel"] != "stable"

        release["version"]
      end
    end
  end

  auto_updates true

  binary "flutter/bin/dart"
  binary "flutter/bin/flutter"

  zap trash: "~/.flutter"
end
