cask "font-noto-sans-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/notosansdisplay"
  name "Noto Sans Display"
  desc "Multilingual sans serif designed for display sizes"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Display"

  font "NotoSansDisplay-Italic[wdth,wght].ttf"
  font "NotoSansDisplay[wdth,wght].ttf"

  zap :not_required
end
