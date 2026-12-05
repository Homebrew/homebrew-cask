cask "pdfcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.23.2"
  sha256 arm:          "26aefff5acf556411ba715586a4e299290466a6e45c9950c98b2806b977ac564",
         intel:        "26aefff5acf556411ba715586a4e299290466a6e45c9950c98b2806b977ac564",
         arm64_linux:  "65cd30ba0e635cbeffb3a212e2012aa53e76d6a35bc71bbddd7dfc134a45d1e6",
         x86_64_linux: "8d92fda7d2f6d0c61cb753f025454197a5f4b6d0fe90fa6ce887fd2a0a7a5459"

  on_macos do
    app "PdfCraft.app"

    zap trash: "~/Library/Application Support/PdfCraft"
  end
  on_linux do
    app_image "pdfcraft-#{version}-linux-#{arch}.AppImage", target: "PdfCraft.AppImage"

    zap trash: "~/.local/share/pdfcraft"
  end

  url "https://github.com/storytold/pdfcraft/releases/download/v#{version}/pdfcraft-#{version}-#{url_end}"
  name "PdfCraft"
  desc "PDF editor"
  homepage "https://getartcraft.com/apps/pdfcraft"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
