cask "font-noto-sans-khudawadi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanskhudawadi/NotoSansKhudawadi-Regular.ttf"
  name "Noto Sans Khudawadi"
  desc "Sans serif typeface for Khudawadi"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Khudawadi"

  font "NotoSansKhudawadi-Regular.ttf"

  zap :not_required
end
