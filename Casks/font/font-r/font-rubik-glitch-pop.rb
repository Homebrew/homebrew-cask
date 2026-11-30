cask "font-rubik-glitch-pop" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikglitchpop/RubikGlitchPop-Regular.ttf"
  name "Rubik Glitch Pop"
  desc "Distressed display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Glitch+Pop"

  font "RubikGlitchPop-Regular.ttf"

  zap :not_required
end
