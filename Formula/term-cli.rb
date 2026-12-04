# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.48.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.48.0/term-0.48.0-darwin-aarch64.tar.gz"
    sha256 "600e3586c3ad736c44331d8d0417108d8614d42d8c1a99dac7087ddb00d63736"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.48.0/term-0.48.0-darwin-x86_64.tar.gz"
    sha256 "e8bdb787bca3ceb3ea329d09ac7893c9e356e602115ea9b70e037d01c03f3a42"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.48.0/term-0.48.0-linux-aarch64.tar.gz"
    sha256 "b593e5e2577ac713cdabb7ae9c7736ec8e233bcd602b4e424622aedcb8624d27"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.48.0/term-0.48.0-linux-x86_64.tar.gz"
    sha256 "f9b7164ef07a75fa6974d6e8bcc90662faa594e4fa3bc0f3f6c7c614bcb72ec8"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
