cask "font-migu-1m" do
  version "2020.0307"
  sha256 "e4806d297e59a7f9c235b0079b2819f44b8620d4365a8955cb612c9ff5809321"

  url "https://github.com/itouhiro/mixfont-mplus-ipa/releases/download/v#{version}/migu-1m-#{version.no_dots}.zip"
  name "Migu 1M"
  desc "Monospaced Japanese typeface combining M+ and IPA Gothic"
  homepage "https://itouhiro.github.io/mixfont-mplus-ipa/migu/"

  livecheck do
    url :homepage
    regex(%r{href=.*?/download/v?(\d+(?:\.\d+)+)/migu-1m[._-]}i)
  end

  font "migu-1m-#{version.no_dots}/migu-1m-bold.ttf"
  font "migu-1m-#{version.no_dots}/migu-1m-regular.ttf"

  zap :not_required
end
