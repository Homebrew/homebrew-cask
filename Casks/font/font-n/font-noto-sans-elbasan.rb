cask "font-noto-sans-elbasan" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanselbasan/NotoSansElbasan-Regular.ttf"
  name "Noto Sans Elbasan"
  desc "Sans serif typeface for Elbasan"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Elbasan"

  font "NotoSansElbasan-Regular.ttf"

  zap :not_required
end
