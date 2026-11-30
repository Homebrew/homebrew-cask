cask "font-suse" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/suse"
  name "SUSE"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/SUSE"

  font "SUSE-Italic[wght].ttf"
  font "SUSE[wght].ttf"

  zap :not_required
end
