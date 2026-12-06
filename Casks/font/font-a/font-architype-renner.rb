cask "font-architype-renner" do
  version "001.000"
  sha256 :no_check

  url "https://fontlot.com/wp-content/uploads/2017/08/archityperenner.zip"
  name "Architype Renner"
  desc "Geometric sans serif based on Paul Renner’s experimental letterforms"
  homepage "https://fontlot.com/4598/architype-renner/"

  livecheck do
    skip "No version information available"
  end

  font "ArchitypeRenner-Bold.otf"
  font "ArchitypeRenner-Demi.otf"
  font "ArchitypeRenner-Medium.otf"
  font "ArchitypeRenner-Regular.otf"

  zap :not_required
end
