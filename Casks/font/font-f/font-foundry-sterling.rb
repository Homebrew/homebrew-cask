cask "font-foundry-sterling" do
  version "001.005"
  sha256 :no_check

  url "https://fontlot.com/wp-content/uploads/2017/09/foundrysterling.zip"
  name "Foundry Sterling"
  desc "Humanist sans serif typeface from The Foundry"
  homepage "https://fontlot.com/7134/foundry-sterling/"

  livecheck do
    skip "No version information available"
  end

  font "FoundrySterling-Book.otf"
  font "FoundrySterling-BookItalic.otf"
  font "FoundrySterling-Demi.otf"
  font "FoundrySterling-ExtraBold.otf"
  font "FoundrySterling-Light.otf"
  font "FoundrySterling-Medium.otf"
  font "FoundrySterlingOT2-BkItalic.otf"
  font "FoundrySterlingOT2-Bold.otf"
  font "FoundrySterlingOT2-Book.otf"
  font "FoundrySterlingOT2-Demi.otf"
  font "FoundrySterlingOT2-ExtraBold.otf"
  font "FoundrySterlingOT2-Light.otf"
  font "FoundrySterlingOT2-Medium.otf"
  font "FoundrySterlingOT3-BkItalic.otf"
  font "FoundrySterlingOT3-Bold.otf"
  font "FoundrySterlingOT3-Book.otf"
  font "FoundrySterlingOT3-Demi.otf"
  font "FoundrySterlingOT3-ExtraBold.otf"
  font "FoundrySterlingOT3-Light.otf"
  font "FoundrySterlingOT3-Medium.otf"
  font "zFoundrySterling-Bold.otf"

  zap :not_required
end
