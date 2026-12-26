cask "flutter" do
  arch arm: on_system_conditional(macos: "_arm64")
  os macos: "macos", linux: "linux"
  archive_format = on_system_conditional macos: "zip", linux: "tar.xz"

  version "3.50.4"
  sha256 arm:          "1a2b7f8d79929ac65234d9e779f88be6f7ef94b1244abd694637c371ed72f8ed",
         intel:        "e8bda45ddb055a6358e5d466f98390a713e52de3703980fd248e9660be03a539",
         x86_64_linux: "42e2c5ae1fb14b1653570b17d5f7b30d11cc3fb412d03e695ef8150bb8abf468"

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
