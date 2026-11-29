cask "font-noto-sans-nko" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansnko/NotoSansNKo-Regular.ttf"
  name "Noto Sans NKo"
  desc "Sans serif typeface for N’Ko"
  homepage "https://fonts.google.com/specimen/Noto+Sans+NKo"

  font "NotoSansNKo-Regular.ttf"

  zap :not_required
end
