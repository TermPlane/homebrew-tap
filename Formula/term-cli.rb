# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.67.2"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.67.2/term-0.67.2-darwin-aarch64.tar.gz"
    sha256 "8ce8bf354eb658f6a094e9d26fe6195ed2d5dca16e07dd02238925320f8c2835"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.67.2/term-0.67.2-darwin-x86_64.tar.gz"
    sha256 "353e7f4fb34868e577c3bf0364b725a627f2990d04febe2e27dfe708551485f0"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.67.2/term-0.67.2-linux-aarch64.tar.gz"
    sha256 "c85c17206b30e55b58cab36519d175a50c78e053990b9ea90ea4e30fdf3575f7"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.67.2/term-0.67.2-linux-x86_64.tar.gz"
    sha256 "0c19199ec0b788be445ade6b47a83c9e266a7f9d072152ddeef11127a2483486"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
