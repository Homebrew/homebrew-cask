cask "font-gungsuh" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gungsuh/Gungsuh-Regular.ttf"
  name "Gungsuh"
  desc "Korean typeface based on traditional brush calligraphy"
  homepage "https://github.com/googlefonts/batang"

  font "Gungsuh-Regular.ttf"

  zap :not_required
end
