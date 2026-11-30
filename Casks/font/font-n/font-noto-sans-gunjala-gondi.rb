cask "font-noto-sans-gunjala-gondi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansgunjalagondi/NotoSansGunjalaGondi%5Bwght%5D.ttf"
  name "Noto Sans Gunjala Gondi"
  desc "Sans serif typeface for Gunjala Gondi"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Gunjala+Gondi"

  font "NotoSansGunjalaGondi[wght].ttf"

  zap :not_required
end
