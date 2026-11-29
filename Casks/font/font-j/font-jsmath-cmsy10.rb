cask "font-jsmath-cmsy10" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/jsmathcmsy10/jsMath-cmsy10.ttf"
  name "jsMath cmsy10"
  desc "Serif font"
  homepage "https://fonts.google.com/specimen/jsMath+cmsy10"

  font "jsMath-cmsy10.ttf"

  zap :not_required
end
