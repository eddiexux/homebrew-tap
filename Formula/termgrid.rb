class Termgrid < Formula
  desc "Terminal multiplexer with Git context awareness"
  homepage "https://github.com/eddiexux/termgrid"
  url "https://github.com/eddiexux/termgrid/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "af5c2b8f45fa3eb2dd43451b0587b4b8da2de08b76be2a581288d0e167168598"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build
  depends_on "libgit2"
  depends_on "openssl"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "termgrid", shell_output("#{bin}/termgrid --help")
  end
end
