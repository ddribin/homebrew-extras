cask "ciderpress2@dev" do
  arch arm: "arm64", intel: "x64"

  version "2.0.0-dev4"
  sha256 arm:   "176fa8bcb1b7714766a6a8c26631202b579e4d02ed8e106e1b5755b9f26b20fa",
         intel: "c6372111e92082d7a74dd1f6d48a3079def7d22533b0f52afc33ab35d0d9883c"

  url "https://github.com/fadden/CiderPress2/releases/download/v#{version}/cp2_#{version}_osx-#{arch}.zip"
  name "CiderPress II"
  desc "Utility for Apple II and classic Macintosh disk images and archives"
  homepage "https://ciderpress2.com/"

  # Development builds are published as GitHub pre-releases, which the
  # default strategy skips, so match the tags with a block instead.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-dev\d+)?)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        release["tag_name"]&.[](regex, 1)
      end
    end
  end

  depends_on :macos

  app "CiderPress II.app"
  # Link as cp2-dev so this can be installed alongside the stable cask.
  binary "#{appdir}/CiderPress II.app/Contents/MacOS/cp2", target: "cp2-dev"

  # The app is only ad-hoc signed, not notarized, so Gatekeeper refuses to
  # run it while it carries the quarantine attribute. Homebrew no longer
  # offers --no-quarantine, so strip the attribute after installing.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/CiderPress II.app"],
        writable_paths: ["{{appdir}}/CiderPress II.app"]
  end

  zap trash: "~/.cp2rc"
end
