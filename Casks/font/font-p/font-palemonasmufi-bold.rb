cask "font-palemonasmufi-bold" do
  version "2.000"
  sha256 :no_check

  url "https://mufi.info/q.php?o=mufifontfiledownload&name=PalemMUFI-bd.ttf"
  name "PalemonasMUFI Bold"
  desc "Typeface for medieval European texts in bold"
  homepage "https://mufi.info/q.php?p=mufi/fonts/fontfamily/6"

  livecheck do
    url "https://mufi.info/q.php?p=mufi/fonts"
    regex(/PalemonasMUFI-Bold\s+v?(\d+(?:\.\d+)+)/i)
  end

  font "PalemMUFI-bd.ttf"

  zap :not_required
end
