cask "tnefs-enough" do
  version "3.9"
  sha256 "804446dc55bfecf014b54562f193850aff922dfcf51bcb4b58ee12e133aad3cc"

  url "https://www.joshjacob.com/mac-development/TNEF#{version}.dmg"
  name "TNEF's Enough"
  desc "Read and extract files from Microsoft TNEF files"
  homepage "https://www.joshjacob.com/mac-development/tnef.php"

  livecheck do
    url :homepage
    regex(%r{href=.*?/TNEF(\d+(?:\.\d+)+)\.dmg}i)
  end

  depends_on :macos

  app "TNEF's Enough.app"

  zap trash: [
    "~/Library/Application Scripts/com.joshjacob.TNEFsEnough",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.joshjacob.tnefsenough.sfl*",
    "~/Library/Containers/com.joshjacob.TNEFsEnough",
  ]
end
