cask "pdfcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.23.0"
  sha256 arm:          "e84c017796a4cfd48b4a6392ce20fe18742b8ccb9789c73cabf56d50d4fcab9e",
         intel:        "e84c017796a4cfd48b4a6392ce20fe18742b8ccb9789c73cabf56d50d4fcab9e",
         arm64_linux:  "f6d431330c56c5e9f796810a0ee78fee4fc30b13256aeb41eea6fd57ecd13816",
         x86_64_linux: "c5d3474aa214213c480deab0f611670789317b22dc308c1778037455fa68dfaa"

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
end
