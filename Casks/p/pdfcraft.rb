cask "pdfcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.23.1"
  sha256 arm:          "291fea632b2f1acecc9e8830ad6807a47a014f626c78aed5f06d99cbfad60fe1",
         intel:        "291fea632b2f1acecc9e8830ad6807a47a014f626c78aed5f06d99cbfad60fe1",
         arm64_linux:  "a3c579907ce0fae247d1073c2256e8874b1115d131ff5bb15c9c8f48e9866777",
         x86_64_linux: "381dbb3e499b137d08707fa57aa62c95ef8ef53ca286a4a408cb07a0c09de233"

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
