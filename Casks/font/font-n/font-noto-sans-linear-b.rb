cask "font-noto-sans-linear-b" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanslinearb/NotoSansLinearB-Regular.ttf"
  name "Noto Sans Linear B"
  desc "Sans serif typeface for Linear B"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Linear+B"

  font "NotoSansLinearB-Regular.ttf"

  zap :not_required
end
