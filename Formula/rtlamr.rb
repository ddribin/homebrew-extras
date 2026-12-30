class Rtlamr < Formula
  desc "Client for rtl_tcp that decodes utility meter readings (SCM, IDM, R900)"
  homepage "https://github.com/bemasher/rtlamr"
  url "https://github.com/bemasher/rtlamr/archive/refs/tags/v0.9.7.tar.gz"
  sha256 "7fadbfffa42e0814da30cfad078ebecff7925db5363e6499f9915eb4d77c1a16"
  license "AGPL-3.0-or-later"
  head "https://github.com/bemasher/rtlamr.git", branch: "master"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "go" => :build
  depends_on "librtlsdr"

  def install
    system "go", "build", *std_go_args
  end

  test do
    assert_match "msgtype", shell_output("#{bin}/rtlamr -h 2>&1")
  end
end
