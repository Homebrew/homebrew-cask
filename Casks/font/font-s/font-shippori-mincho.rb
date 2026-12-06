cask "font-shippori-mincho" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/shipporimincho"
  name "Shippori Mincho"
  desc "Transitional serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Shippori+Mincho"

  font "ShipporiMincho-Bold.ttf"
  font "ShipporiMincho-ExtraBold.ttf"
  font "ShipporiMincho-Medium.ttf"
  font "ShipporiMincho-Regular.ttf"
  font "ShipporiMincho-SemiBold.ttf"

  zap :not_required
end
