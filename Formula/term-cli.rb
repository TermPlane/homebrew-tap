# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.43.5"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.43.5/term-0.43.5-darwin-aarch64.tar.gz"
    sha256 "b09408a186d443d4bcea47f82709cfc3ecb135f33cfa82c98d804d2fd282b59b"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.43.5/term-0.43.5-darwin-x86_64.tar.gz"
    sha256 "9f18b2b450520a6ba3c5b518f41ba66cfb207c4b602d2ee3ee0bea4cabad5a5d"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.43.5/term-0.43.5-linux-aarch64.tar.gz"
    sha256 "ee9e6c1e8448731043c2d2e4419c2a8b21260bacc8243f0cbfaf6230f8682aa8"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.43.5/term-0.43.5-linux-x86_64.tar.gz"
    sha256 "5b9fa848a1ce1de9729006005189ebb0ba09a125e121c6075f3409f47affb8e9"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
