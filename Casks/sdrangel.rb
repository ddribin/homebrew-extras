cask "sdrangel" do
  version "8.4.0,15.8.3"
  sha256 "8d1383e46b512c00206febe8dc6a8ccb957ae84a19bf1537026a3d6157023585"

  url "https://github.com/f4exb/sdrangel/releases/download/v#{version.csv.first}/sdrangel-#{version.csv.first}_mac-#{version.csv.second}_arm64.dmg"
  name "SDRangel"
  desc "TX & RX Software Defined Radio"
  homepage "https://www.sdrangel.org/"

  livecheck do
    url :url
    regex(/^sdrangel[._-]v?(\d+(?:\.\d+)+)[._-]mac[._-](\d+(?:\.\d+)+)[._-]arm64\.dmg$/i)
    strategy :github_latest do |json, regex|
      json["assets"]&.map do |asset|
        match = asset["name"]&.match(regex)
        next if match.blank?

        "#{match[1]},#{match[2]}"
      end
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "SDRangel.app"

  # Remove quarantine
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/SDRangel.app"],
        writable_paths: ["{{appdir}}/SDRangel.app"]
  end
end
