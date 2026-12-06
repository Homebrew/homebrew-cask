cask "font-krona-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kronaone/KronaOne-Regular.ttf"
  name "Krona One"
  desc "Geometric sans serif typeface by Yvonne Schüttler"
  homepage "https://fonts.google.com/specimen/Krona+One"

  font "KronaOne-Regular.ttf"

  zap :not_required
end
