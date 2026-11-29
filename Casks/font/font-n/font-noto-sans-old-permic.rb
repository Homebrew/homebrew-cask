cask "font-noto-sans-old-permic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansoldpermic/NotoSansOldPermic-Regular.ttf"
  name "Noto Sans Old Permic"
  desc "Sans serif typeface for Old Permic"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Old+Permic"

  font "NotoSansOldPermic-Regular.ttf"

  zap :not_required
end
