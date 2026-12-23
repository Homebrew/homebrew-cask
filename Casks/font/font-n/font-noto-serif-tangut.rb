cask "font-noto-serif-tangut" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoseriftangut/NotoSerifTangut-Regular.ttf"
  name "Noto Serif Tangut"
  desc "Serif typeface for Tangut"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Tangut"

  font "NotoSerifTangut-Regular.ttf"

  zap :not_required
end
