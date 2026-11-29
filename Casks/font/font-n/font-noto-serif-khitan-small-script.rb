cask "font-noto-serif-khitan-small-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifkhitansmallscript/NotoSerifKhitanSmallScript-Regular.ttf"
  name "Noto Serif Khitan Small Script"
  desc "Serif typeface for Khitan Small Script"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Khitan+Small+Script"

  font "NotoSerifKhitanSmallScript-Regular.ttf"

  zap :not_required
end
