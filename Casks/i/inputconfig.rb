cask "inputconfig" do
  version "1.12,48"
  sha256 "6b733953a94b5f70627ca25c912e06e98e6f7b683e838164d88c81f133666637"

  url "https://github.com/ryleighnewman/InputConfig/releases/download/#{version.csv.first}-#{version.csv.second}/InputConfig-#{version.csv.first}.zip"
  name "InputConfig"
  desc "Input mapper for game controllers, keyboards, mice and MIDI devices"
  homepage "https://inputconfig.com/"

  # Tags use a `version-build` format (e.g. `1.12-48`) and the build number is
  # part of the URL, so we include it in the version.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)[._-](\d+)$/i)
    strategy :git do |tags, regex|
      tags.filter_map do |tag|
        match = tag.match(regex)
        next if match.blank?

        "#{match[1]},#{match[2]}"
      end
    end
  end

  depends_on macos: :sonoma

  app "InputConfig.app"

  zap trash: [
    "~/Library/Application Scripts/com.inputconfig.app",
    "~/Library/Containers/com.inputconfig.app",
    "~/Library/Preferences/com.inputconfig.app.plist",
  ]
end
