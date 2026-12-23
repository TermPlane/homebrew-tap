# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.62.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.62.0/term-0.62.0-darwin-aarch64.tar.gz"
    sha256 "48a805e86dd42c2381750556a26d8b29947ebd1082d345e2808f45f7d234873a"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.62.0/term-0.62.0-darwin-x86_64.tar.gz"
    sha256 "10db2899d72b4922a61255736cceb00ca1cb7a8a5bd92694b485bed466fe1281"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.62.0/term-0.62.0-linux-aarch64.tar.gz"
    sha256 "da56560bf4b0d1e30862f632ecb82b2562f88436bc87d5c9199d00223c79ed15"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.62.0/term-0.62.0-linux-x86_64.tar.gz"
    sha256 "d1bf28f583ac0e45fc6f46cfebd120db7b01cab5b9d654b6fa9eecdb85dac71a"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
