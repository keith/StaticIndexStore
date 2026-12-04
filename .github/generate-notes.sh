#!/bin/bash

set -euo pipefail

readonly tag=$1
readonly swift_version=$2
readonly archive=$3

readonly upstream_url="https://github.com/apple/llvm-project/releases/tag/swift-$swift_version-RELEASE"
checksum=$(shasum -a 256 "$archive" | cut -d " " -f 1)

cat <<EOF
This release was built from [\`swift-$swift_version-RELEASE\`]($upstream_url) with \`example.patch\` applied.

Sha256:
\`\`\`
$checksum  $archive
\`\`\`

Swift Package Manager snippet:

\`\`\`swift
.binaryTarget(
    name: "libIndexStore",
    url: "https://github.com/keith/StaticIndexStore/releases/download/$tag/$archive",
    checksum: "$checksum"
),
\`\`\`
EOF
