cask "font-jua" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jua/Jua-Regular.ttf"
  name "Jua"
  desc "Rounded sans serif typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Jua"

  font "Jua-Regular.ttf"

  zap :not_required
end
