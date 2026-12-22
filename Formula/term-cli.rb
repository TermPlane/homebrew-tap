# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.61.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.61.0/term-0.61.0-darwin-aarch64.tar.gz"
    sha256 "4f2518a55875075fbc6439dfb36ab5c62ee915f3ee9cde6530541d0496ce5661"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.61.0/term-0.61.0-darwin-x86_64.tar.gz"
    sha256 "91de769256acf83e6d213bb9bd5e564b44e03dc9d693c56f26be935268e95d42"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.61.0/term-0.61.0-linux-aarch64.tar.gz"
    sha256 "b70c14eaa9f28091a19543ecd6b7c64b56a6413a88491ec3a9cf1a58135b65b8"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.61.0/term-0.61.0-linux-x86_64.tar.gz"
    sha256 "a443d88986f3820d632f5f720899f94b290f46e4593f84d6c230d43a5e5abb6e"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
