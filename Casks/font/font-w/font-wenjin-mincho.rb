cask "font-wenjin-mincho" do
  version "2.102"
  sha256 "0993296f217f8bc46c8c18381f689749684bb96910618ceb7da20f55ad0b3dad"

  url "https://github.com/takushun-wu/WenJinMincho/releases/download/v#{version}/WenJinMincho-OTC.7z"
  name "WenJin Mincho"
  desc "可免费商用的大字符集宋体字库"
  homepage "https://github.com/takushun-wu/WenJinMincho"

  font "ttc/WenJinMincho-OTF.ttc"

  zap :not_required
end
