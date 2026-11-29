cask "font-iceberg" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/iceberg/Iceberg-Regular.ttf"
  name "Iceberg"
  desc "Display typeface by Cyreal"
  homepage "https://fonts.google.com/specimen/Iceberg"

  font "Iceberg-Regular.ttf"

  zap :not_required
end
