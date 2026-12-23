cask "font-noto-serif-ottoman-siyaq" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifottomansiyaq/NotoSerifOttomanSiyaq-Regular.ttf"
  name "Noto Serif Ottoman Siyaq"
  desc "Font for Ottoman Siyaq numbers used in historical account books"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Ottoman+Siyaq"

  font "NotoSerifOttomanSiyaq-Regular.ttf"

  zap :not_required
end
