cask "font-noto-sans-gothic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansgothic/NotoSansGothic-Regular.ttf"
  name "Noto Sans Gothic"
  desc "Sans serif typeface for Gothic"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Gothic"

  font "NotoSansGothic-Regular.ttf"

  zap :not_required
end
