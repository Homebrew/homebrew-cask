cask "font-ghanachocolate" do
  version :latest
  sha256 :no_check

  url "https://www.lottewellfood.com/download/content/gana/Ghanachocolate/otf",
      referer: "https://www.lottewellfood.com/prcenter/gana"
  name "Ghana Chocolate"
  desc "Korean display typeface based on Ghana Chocolate packaging"
  homepage "https://www.lottewellfood.com/prcenter/gana"

  rename "otf", "Ghanachocolate.otf"

  font "Ghanachocolate.otf"

  zap :not_required
end
