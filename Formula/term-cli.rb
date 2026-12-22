# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.61.1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.61.1/term-0.61.1-darwin-aarch64.tar.gz"
    sha256 "35e3968a571fbaf9264a952bc727284f428d126ea106fb651491c821bdaf0e0a"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.61.1/term-0.61.1-darwin-x86_64.tar.gz"
    sha256 "05dc32751c1d27616be5b3450a61ff505ba953236e0bc4ae3ca60d71426a1541"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.61.1/term-0.61.1-linux-aarch64.tar.gz"
    sha256 "16bdc17a1da4a46cc806ee34e9436c5b507c559995febfb11e72856f66b0f189"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.61.1/term-0.61.1-linux-x86_64.tar.gz"
    sha256 "6f164797e0977d94534ce49a617f5c0e11714ab0002e1015985bbc84303a353f"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
