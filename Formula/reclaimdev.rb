class Reclaimdev < Formula
  desc "Find and reclaim disk space used by WSL and Docker disks, package caches and node_modules"
  homepage "https://github.com/Mayanknishad9/reclaimdev"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Mayanknishad9/reclaimdev/releases/download/v0.1.1/reclaimdev_v0.1.1_darwin_arm64"
      sha256 "55987c69d9fedbd01bf6d703838fa6cb474a7aae9f9b990759e1bf1f9b1dccb0"

      def install
        bin.install "reclaimdev_v0.1.1_darwin_arm64" => "reclaimdev"
      end
    end
    on_intel do
      url "https://github.com/Mayanknishad9/reclaimdev/releases/download/v0.1.1/reclaimdev_v0.1.1_darwin_amd64"
      sha256 "a53bbfb9310c1748e1bb5c88abe877a8cf9aae035373078b413d6be74c0e4546"

      def install
        bin.install "reclaimdev_v0.1.1_darwin_amd64" => "reclaimdev"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mayanknishad9/reclaimdev/releases/download/v0.1.1/reclaimdev_v0.1.1_linux_arm64"
      sha256 "81d1cf5f8ca5a8964c831d58be6cebf420f77584bd2f3307026e57885f26fa92"

      def install
        bin.install "reclaimdev_v0.1.1_linux_arm64" => "reclaimdev"
      end
    end
    on_intel do
      url "https://github.com/Mayanknishad9/reclaimdev/releases/download/v0.1.1/reclaimdev_v0.1.1_linux_amd64"
      sha256 "41ec8cd2176a56b481234a4e3f254399b2fd8f50922a465d43d761f26c59a186"

      def install
        bin.install "reclaimdev_v0.1.1_linux_amd64" => "reclaimdev"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reclaimdev version")
  end
end
