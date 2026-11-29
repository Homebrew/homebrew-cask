cask "font-courier-prime-medium-and-semi-bold" do
  version :latest
  sha256 :no_check

  url "https://quoteunquoteapps.com/courierprime/downloads/courier-prime-medium-semi-bold.zip"
  name "Courier Prime Medium & Semi-Bold"
  desc "Medium and semibold weights of the Courier Prime screenplay typeface"
  homepage "https://quoteunquoteapps.com/courierprime/#cyrillic-semi-bold"

  font "CourierPrime-Medium.ttf"
  font "CourierPrime-SemiBold.ttf"

  zap :not_required
end
