cask "font-shippori-mincho-b1" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/shipporiminchob1"
  name "Shippori Mincho B1"
  desc "Transitional serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Shippori+Mincho+B1"

  font "ShipporiMinchoB1-Bold.ttf"
  font "ShipporiMinchoB1-ExtraBold.ttf"
  font "ShipporiMinchoB1-Medium.ttf"
  font "ShipporiMinchoB1-Regular.ttf"
  font "ShipporiMinchoB1-SemiBold.ttf"

  zap :not_required
end
