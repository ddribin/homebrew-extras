cask "ciderpress2" do
  version "1.2.0"
  sha256 "a1b9d98adb7ca020d103a271eea67025e2eb03f7aa132907d5b8d4471ddc93c6"

  url "https://github.com/fadden/CiderPress2/releases/download/v#{version}/cp2_#{version}_osx-x64_sc.zip"
  name "CiderPress II"
  desc "Command-line utility for Apple II and classic Macintosh disk images and archives"
  homepage "https://ciderpress2.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The release is a self-contained .NET app: the cp2 executable must stay
  # next to its bundled runtime libraries, so link only the executable.
  binary "cp2"

  # The upstream binaries are not signed or notarized, so Gatekeeper refuses
  # to run them while they carry the quarantine attribute. Homebrew no longer
  # offers --no-quarantine, so strip the attribute after staging.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{staged_path}}"],
        writable_paths: ["{{staged_path}}"]
  end

  caveats do
    requires_rosetta
  end
end
