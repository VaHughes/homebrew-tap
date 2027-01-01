class Carrel < Formula
  desc "A quiet place to read your markdown."
  homepage "https://github.com/VaHughes/carrel"
  version "2027.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/VaHughes/carrel/releases/download/v2027.1.1/carrel-aarch64-apple-darwin.tar.xz"
      sha256 "f59893ef86db869bc96d853ee185cd28ae6cf5e6b1a2d4cd5ad727e179920c52"
    end
    if Hardware::CPU.intel?
      url "https://github.com/VaHughes/carrel/releases/download/v2027.1.1/carrel-x86_64-apple-darwin.tar.xz"
      sha256 "92b7cd4fb4b6567bf420ca9e38d7ba415e919454ff53a704168452f6f5c01572"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/VaHughes/carrel/releases/download/v2027.1.1/carrel-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "86b8a7fcbb836ce5d7eea94671f3876c1bcd8abe29a81ad42add52c1866807e7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/VaHughes/carrel/releases/download/v2027.1.1/carrel-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c3cc5e4a71d1405e66d8700f5888930338fd195b0acf37b8c926d04c978d73b4"
    end
  end
  license all_of: [{ any_of: ["MIT", "Apache-2.0"] }, "MIT", "Apache-2.0", "BSD-3-Clause", "Unicode-3.0", "Unicode-DFS-2016", "FSFAP-no-warranty-disclaimer", "Knuth-CTAN"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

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
      bin.install "carrel"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "carrel"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "carrel"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "carrel"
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
