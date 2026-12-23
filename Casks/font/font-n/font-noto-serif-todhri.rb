cask "font-noto-serif-todhri" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoseriftodhri/NotoSerifTodhri-Regular.ttf"
  name "Noto Serif Todhri"
  desc "Serif typeface for Todhri"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Todhri"

  font "NotoSerifTodhri-Regular.ttf"

  zap :not_required
end
