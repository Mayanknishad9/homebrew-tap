class Agentleak < Formula
  desc "Find the API keys and passwords AI coding agents saved in their session logs, and redact them"
  homepage "https://github.com/Mayanknishad9/agentleak"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Mayanknishad9/agentleak/releases/download/v0.5.0/agentleak_darwin_arm64"
      sha256 "bc3044dc98c09ba44806a52a3da6484592f8c0b2255c707173e57f8da9963991"

      def install
        bin.install "agentleak_darwin_arm64" => "agentleak"
      end
    end
    on_intel do
      url "https://github.com/Mayanknishad9/agentleak/releases/download/v0.5.0/agentleak_darwin_amd64"
      sha256 "fc4150767b3b542505efffc37bfd989f619c67cb396001f2b3b9181d73ffaddb"

      def install
        bin.install "agentleak_darwin_amd64" => "agentleak"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mayanknishad9/agentleak/releases/download/v0.5.0/agentleak_linux_arm64"
      sha256 "70a0cfef72f189aaeaf20435e589d512afb1f8eb86082fb42a8100aedbce8927"

      def install
        bin.install "agentleak_linux_arm64" => "agentleak"
      end
    end
    on_intel do
      url "https://github.com/Mayanknishad9/agentleak/releases/download/v0.5.0/agentleak_linux_amd64"
      sha256 "dca53052b47dc648ac0b4c27dcbc78295c81e878ec4be3d7754cfd266a09b9c0"

      def install
        bin.install "agentleak_linux_amd64" => "agentleak"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentleak version")
  end
end
