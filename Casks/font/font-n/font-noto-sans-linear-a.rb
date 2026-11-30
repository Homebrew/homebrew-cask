cask "font-noto-sans-linear-a" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanslineara/NotoSansLinearA-Regular.ttf"
  name "Noto Sans Linear A"
  desc "Sans serif typeface for Linear A"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Linear+A"

  font "NotoSansLinearA-Regular.ttf"

  zap :not_required
end
