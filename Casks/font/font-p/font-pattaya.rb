cask "font-pattaya" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/pattaya/Pattaya-Regular.ttf"
  name "Pattaya"
  desc "Sans serif typeface for Thai and Latin"
  homepage "https://fonts.google.com/specimen/Pattaya"

  font "Pattaya-Regular.ttf"

  zap :not_required
end
