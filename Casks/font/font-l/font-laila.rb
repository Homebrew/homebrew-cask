cask "font-laila" do
  version "2.000"
  sha256 "caa87cae373702288a7510c74881077aa15e3b5c94a4746b61f3f977d8499f73"

  url "https://github.com/itfoundry/laila/releases/download/v#{version}/laila-#{version.dots_to_underscores}.zip"
  name "Laila"
  desc "Serif typeface for Devanagari and Latin"
  homepage "https://github.com/itfoundry/laila"

  font "Laila-Bold.otf"
  font "Laila-Light.otf"
  font "Laila-Medium.otf"
  font "Laila-Regular.otf"
  font "Laila-SemiBold.otf"

  zap :not_required
end
