class OuterproductCli < Formula
  desc "The OuterProduct Command Line Interface"
  homepage "https://outerproduct.com"
  version "0.9.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://release.outerproduct.com/v0.9.2/outerproduct-cli-aarch64-apple-darwin.tar.gz"
      sha256 "e07719c7e1858924537756d81ba2e3f2c1618c5f0adc9e9d28f36cc02ae422d0"
    end
    if Hardware::CPU.intel?
      url "https://release.outerproduct.com/v0.9.2/outerproduct-cli-x86_64-apple-darwin.tar.gz"
      sha256 "af074ad90bb438581a8656ef356855cbab3e571c311bec396d8cfb8e957d686c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://release.outerproduct.com/v0.9.2/outerproduct-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6ef51d9b9fd814fcab89875689779d0a55feba4c4b1b92da026e53736d536c0a"
    end
    if Hardware::CPU.intel?
      url "https://release.outerproduct.com/v0.9.2/outerproduct-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f23f9f7622de2fa77a6cddb9c5dd8026a2cddc80c22a2935916c92d8ac0c1933"
    end
  end
  license "LicenseRef-Proprietary"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "op"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "op"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "op"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "op"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
