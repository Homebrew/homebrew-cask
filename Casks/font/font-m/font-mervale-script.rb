cask "font-mervale-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mervalescript/MervaleScript-Regular.ttf"
  name "Mervale Script"
  desc "Brush script inspired by lettering in 1940s Mary Marvel comics"
  homepage "https://fonts.google.com/specimen/Mervale+Script"

  font "MervaleScript-Regular.ttf"

  zap :not_required
end
