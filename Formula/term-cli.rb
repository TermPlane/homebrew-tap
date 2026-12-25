# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.65.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.65.0/term-0.65.0-darwin-aarch64.tar.gz"
    sha256 "daa79d6c5be8b424260225b67a5ebd70d2fb6044dc8533df658c7f7b50594f01"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.65.0/term-0.65.0-darwin-x86_64.tar.gz"
    sha256 "22acd1344dc7a21ff99f8e3db401a6e2c6306eede6cbeb5968cc318fe94b830d"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.65.0/term-0.65.0-linux-aarch64.tar.gz"
    sha256 "029b400d0ebe8ed4fe60be66baa850622266c2b4f39327cd5430f64b9a0fe2a2"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.65.0/term-0.65.0-linux-x86_64.tar.gz"
    sha256 "845f8461133e3d261bcd62a0a48a663405565a427929050486ac45989894c355"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
