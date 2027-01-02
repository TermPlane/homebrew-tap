# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.68.1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.68.1/term-0.68.1-darwin-aarch64.tar.gz"
    sha256 "40be0c21cbdeeb14edfaddd26185590ce0aa0034b13ca359c10d95f52ca742b2"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.68.1/term-0.68.1-darwin-x86_64.tar.gz"
    sha256 "9b283ee46dcc1e12dd633a2a7e2b7a5c85a6d6f7d654515f0b80c401096da100"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.68.1/term-0.68.1-linux-aarch64.tar.gz"
    sha256 "a625e5719216e2b404a03eee7eaba4d83af9b1d7ac071eeab1783fcee7ce9ebd"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.68.1/term-0.68.1-linux-x86_64.tar.gz"
    sha256 "6341c9a8d77d50724f276b8bc2b301484e9b54ab245622935434885ad7c7f0ac"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
