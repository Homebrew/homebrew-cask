cask "font-lusitana" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/lusitana"
  name "Lusitana"
  desc "Transitional serif typeface by Ana Paula Megda"
  homepage "https://fonts.google.com/specimen/Lusitana"

  font "Lusitana-Bold.ttf"
  font "Lusitana-Regular.ttf"

  zap :not_required
end
