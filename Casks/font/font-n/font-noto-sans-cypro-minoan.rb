cask "font-noto-sans-cypro-minoan" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanscyprominoan/NotoSansCyproMinoan-Regular.ttf"
  name "Noto Sans Cypro Minoan"
  desc "Sans serif typeface for Cypro Minoan"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Cypro+Minoan"

  font "NotoSansCyproMinoan-Regular.ttf"

  zap :not_required
end
