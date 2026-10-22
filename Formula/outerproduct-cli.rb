class OuterproductCli < Formula
  desc "The OuterProduct Command Line Interface"
  homepage "https://outerproduct.com"
  version "0.9.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://release.outerproduct.com/v0.9.3/outerproduct-cli-aarch64-apple-darwin.tar.gz"
      sha256 "8e05b1d5e168645f6160df57c091e1154c4d9699a5a19a3c110147558f363ec5"
    end
    if Hardware::CPU.intel?
      url "https://release.outerproduct.com/v0.9.3/outerproduct-cli-x86_64-apple-darwin.tar.gz"
      sha256 "0e6725424b503bd266055dab5a641ead7719ce14d076a28655ad2d176b3f24ab"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://release.outerproduct.com/v0.9.3/outerproduct-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "21e8e8b9172b71b56460f794af0078e1a5ede4982531c2e997fd7212d090bf26"
    end
    if Hardware::CPU.intel?
      url "https://release.outerproduct.com/v0.9.3/outerproduct-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9a8879364428bdf24009c4b1fd0a81dec5ecdeddcd6bc57e5e79db2ee899891"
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
