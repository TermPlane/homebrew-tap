# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.64.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.64.0/term-0.64.0-darwin-aarch64.tar.gz"
    sha256 "ee8c68ee0d62c72096a5313c3f7aeb2c98ef14bc0393eb592cf0808068bad8be"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.64.0/term-0.64.0-darwin-x86_64.tar.gz"
    sha256 "abc3f4b27a4bcf8a0d97d9966bb58084a4bb24b2df409cf52b0dca9809650a70"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.64.0/term-0.64.0-linux-aarch64.tar.gz"
    sha256 "afde893aa7c00426c7bd851df3819e215468de3843b44c19d279ecab5583d2dd"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.64.0/term-0.64.0-linux-x86_64.tar.gz"
    sha256 "5b642c48494928828b34e44ab1ec38010ee7de32612348f5fd880f767c46a256"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
