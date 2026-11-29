cask "font-ephesis" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/ephesis/Ephesis-Regular.ttf"
  name "Ephesis"
  desc "Formal script typeface by Robert Leuschke"
  homepage "https://fonts.google.com/specimen/Ephesis"

  font "Ephesis-Regular.ttf"

  zap :not_required
end
