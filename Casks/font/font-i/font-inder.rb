cask "font-inder" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/inder/Inder-Regular.ttf"
  name "Inder"
  desc "Humanist sans serif typeface by Sorkin Type"
  homepage "https://fonts.google.com/specimen/Inder"

  font "Inder-Regular.ttf"

  zap :not_required
end
