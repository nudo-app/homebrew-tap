class Nudo < Formula
  desc "Task management for people, agents and software factories: a CLI, a terminal UI and a self-hosted server."
  homepage "https://github.com/nudo-app/nudo"
  version "0.4.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.1/nudo-aarch64-apple-darwin.tar.xz"
      sha256 "c43af5454f9a88af328ed9ef464d6ce6779cf28467e3ac63aa67df85cc4b5a86"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.1/nudo-x86_64-apple-darwin.tar.xz"
      sha256 "5a3bfdea8d2751a75d02e4dae6644d375737fd6ce096e54275516a6c8950664b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.1/nudo-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fb802111e45f976b1dcfcf9cf62cbec185f7731b45f9470224ae5ac7036a40e1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.1/nudo-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b63cfdd851b3d996faa3363c4055939174204e0c90f63a66f128775883227ae2"
    end
  end
  license "AGPL-3.0-or-later"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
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
      bin.install "nudo"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "nudo"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "nudo"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "nudo"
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
