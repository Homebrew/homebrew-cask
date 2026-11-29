cask "font-ocr" do
  version "0.3.1"
  sha256 "58136fccfdee0923cc83a20996a067b98bae054570ee41bf896d7ca8224399bf"

  url "https://tsukurimashou.org/files/ocr-#{version}.zip"
  name "OCR"
  desc "OCR-A and OCR-B typefaces for optical character recognition"
  homepage "https://tsukurimashou.org/ocr.php.en"

  livecheck do
    url :homepage
    regex(/href=.*?ocr[._-]v?(\d+(?:\.\d+)*)\.zip/i)
  end

  font "ocr-#{version}/OCRA.otf"
  font "ocr-#{version}/OCRB.otf"
  font "ocr-#{version}/OCRBE.otf"
  font "ocr-#{version}/OCRBF.otf"
  font "ocr-#{version}/OCRBL.otf"
  font "ocr-#{version}/OCRBS.otf"
  font "ocr-#{version}/OCRBX.otf"

  zap :not_required
end
