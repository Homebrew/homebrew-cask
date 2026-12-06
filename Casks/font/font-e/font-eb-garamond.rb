cask "font-eb-garamond" do
  version "0.016"
  sha256 "a0b77b405f55c10cff078787ef9d2389a9638e7604d53aa80207fe62e104c378"

  url "https://bitbucket.org/georgd/eb-garamond/downloads/EBGaramond-#{version}.zip"
  name "EB Garamond"
  desc "Old-style serif typeface for Latin, Greek and Cyrillic"
  homepage "https://github.com/georgd/EB-Garamond"

  # The Bitbucket downloads page no longer lists any files, so the `Bitbucket`
  # strategy doesn't work, so this checks the Git tags instead.
  livecheck do
    url "https://bitbucket.org/georgd/eb-garamond.git"
    regex(/^v?(\d+(?:\.\d+)+[a-z]?)$/i)
  end

  font "EBGaramond-#{version}/otf/EBGaramond-Initials.otf"
  font "EBGaramond-#{version}/otf/EBGaramond-InitialsF1.otf"
  font "EBGaramond-#{version}/otf/EBGaramond-InitialsF2.otf"
  font "EBGaramond-#{version}/otf/EBGaramond08-Italic.otf"
  font "EBGaramond-#{version}/otf/EBGaramond08-Regular.otf"
  font "EBGaramond-#{version}/otf/EBGaramond12-AllSC.otf"
  font "EBGaramond-#{version}/otf/EBGaramond12-Italic.otf"
  font "EBGaramond-#{version}/otf/EBGaramond12-Regular.otf"
  font "EBGaramond-#{version}/otf/EBGaramondSC08-Regular.otf"
  font "EBGaramond-#{version}/otf/EBGaramondSC12-Regular.otf"

  zap :not_required
end
