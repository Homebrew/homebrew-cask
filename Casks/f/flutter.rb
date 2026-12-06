cask "flutter" do
  arch arm: on_system_conditional(macos: "_arm64")
  os macos: "macos", linux: "linux"
  archive_format = on_system_conditional macos: "zip", linux: "tar.xz"

  version "3.50.2"
  sha256 arm:          "b68ccf5b6632f71ab0c8c7071e9e5017880933a311c164a51c7d03719f7d9578",
         intel:        "8f88d13c530affd56b358f0ca81468e44c58c9ce74bfc5c1e691766a994227cb",
         x86_64_linux: "7a625ddf6a3370342e36e9a8b81092150f02455457ba81a17286e1ad0fd71462"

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
