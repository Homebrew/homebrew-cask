cask "font-noto-serif-khojki" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifkhojki/NotoSerifKhojki%5Bwght%5D.ttf"
  name "Noto Serif Khojki"
  desc "Serif typeface for Khojki"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Khojki"

  font "NotoSerifKhojki[wght].ttf"

  zap :not_required
end
