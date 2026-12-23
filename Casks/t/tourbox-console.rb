cask "tourbox-console" do
  arch arm: "arm64", intel: "intel"

  on_arm do
    version "5.14.1,261216192153"
    sha256 "353d895d0a92b80114fb1f57e3691d0ec298f4e38c5b61887210b7cd6ebc0252"
  end
  on_intel do
    version "5.14.1,261216192300"
    sha256 "b0389d4709ae72e88b74b115594e15f276b3a411e644bfd9cccbced5c0413be6"
  end

  url "https://cdn.tourboxtech.com/prod/console/TourBoxInstall#{version.csv.first}_#{arch}_#{version.csv.second}.zip"
  name "TourBox Console"
  desc "Configuration app for TourBox devices"
  homepage "https://www.tourboxtech.com/"

  livecheck do
    url "https://www.tourboxtech.com/en/downloads/macos/"
    regex(/TourBoxInstall(\d+(?:\.\d+)+)_#{arch}_(\d+)\.zip/i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| "#{match[0]},#{match[1]}" }
    end
  end

  depends_on :macos

  pkg "TourBoxInstall#{version.csv.first}_#{arch}/TourBoxInstall#{version.csv.first}_#{arch}.pkg"

  uninstall quit:    "com.tourbox.ui.launch",
            pkgutil: "com.tourbox.ui.launch"

  zap trash: [
    "~/Library/Application Support/TourBox Console BAK",
    "~/Library/Application Support/TourBox Console",
  ]
end
