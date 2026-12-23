cask "font-noto-sans-khojki" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanskhojki/NotoSansKhojki-Regular.ttf"
  name "Noto Sans Khojki"
  desc "Sans serif typeface for Khojki"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Khojki"

  font "NotoSansKhojki-Regular.ttf"

  zap :not_required
end
