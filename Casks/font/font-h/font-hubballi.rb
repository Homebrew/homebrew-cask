cask "font-hubballi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/hubballi/Hubballi-Regular.ttf"
  name "Hubballi"
  desc "Rounded sans serif typeface for Kannada and Latin"
  homepage "https://fonts.google.com/specimen/Hubballi"

  font "Hubballi-Regular.ttf"

  zap :not_required
end
