cask "font-hannari" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/hannari/Hannari-Regular.ttf"
  name "Hannari"
  desc "Japanese Mincho typeface with brush-style strokes"
  homepage "https://fonts.google.com/specimen/Hannari"

  font "Hannari-Regular.ttf"

  zap :not_required
end
