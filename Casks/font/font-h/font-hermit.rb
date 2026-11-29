cask "font-hermit" do
  version "2.0"
  sha256 "c04b432b088edabc8ff025049535077722869f842fb6f851864106b7f4f03527"

  url "https://pcaro.es/d/otf-hermit-#{version}.tar.gz"
  name "Hermit"
  desc "Monospaced typeface designed for programming"
  homepage "https://pcaro.es/hermit/"

  livecheck do
    url :homepage
    regex(/href=.*?hermit[._-]v?(\d+(?:\.\d+)+)\.t/i)
  end

  font "Hermit-Bold.otf"
  font "Hermit-BoldItalic.otf"
  font "Hermit-Light.otf"
  font "Hermit-LightItalic.otf"
  font "Hermit-Regular.otf"
  font "Hermit-RegularItalic.otf"

  zap :not_required
end
