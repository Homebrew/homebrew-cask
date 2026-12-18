cask "konica-minolta-bizhub-c759-c658-c368-c287-c3851-driver" do
  version "11.11.0A,5d8364ba483b275c23d5f8774ecdedfc,150361"
  sha256 "283621ba89d729b68c213d2a6c35bf65c185235560d42af755bb100b98ce5966"

  url "https://dl.konicaminolta.eu/en?tx_kmdownloadproxy_downloadproxy[fileId]=#{version.csv.second}&tx_kmdownloadproxy_downloadproxy[documentId]=#{version.csv.third}&tx_kmdownloadproxy_downloadproxy[system]=KonicaMinolta&tx_kmdownloadproxy_downloadproxy[language]=EN&type=1558521685"
  name "Konica Minolta Bizhub C759/C658/C368/C287/C3851 Series Printer"
  desc "Drivers for Konica Monolta Bizhub printers"
  homepage "https://www.konicaminolta.eu/eu-en/support/download-centre"

  livecheck do
    url "https://dl.konicaminolta.eu/en?tx_kmdownloadcenter_dlajaxservice[action]=getDocuments&tx_kmdownloadcenter_dlajaxservice[controller]=AjaxService&tx_kmdownloadcenter_dlajaxservice[productId]=102314&tx_kmdownloadcenter_dlajaxservice[system]=KonicaMinolta&cHash=dd72618a38434b6cb3edfc20595d58c5&type=1527583889"
    strategy :json do |json|
      json.map do |item|
        next if item["TypeOfApplicationId_textS"] != "1"
        next unless item["OperatingSystemsNames_textM"]&.any? { |os| os =~ /macOS/i }

        version = item["Version_textS"]
        document_id = item["AnacondaId_textS"]
        next if version.blank? || document_id.blank?

        files = item["DownloadFiles_textS"]&.split("\n")&.map { |file| file.split("|") }
        dmg_file = files.find { |file| file.first.end_with?(".dmg") } if files
        next if dmg_file.blank?

        "#{version},#{Digest::MD5.hexdigest(dmg_file[2])},#{document_id}"
      end
    end
  end

  depends_on :macos

  pkg "C759_C658_C368_C287_C3851_#{version.major}.pkg"

  uninstall_preflight_steps do
    set_ownership "/Library/Printers/KONICAMINOLTA/Preferences"
  end

  uninstall pkgutil: "jp.konicaminolta.print.package.C759"

  zap trash: [
        "/Library/Printers/KONICAMINOLTA/Preferences/jp.konicaminolta.printers.C759",
        "/Library/Printers/KONICAMINOLTA/Preferences/jp.konicaminolta.printers.C759.plist",
      ],
      rmdir: "/Library/Printers/KONICAMINOLTA"
end
