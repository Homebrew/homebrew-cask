cask "font-noto-sans-modi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansmodi/NotoSansModi-Regular.ttf"
  name "Noto Sans Modi"
  desc "Sans serif typeface for Modi"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Modi"

  font "NotoSansModi-Regular.ttf"

  zap :not_required
end
