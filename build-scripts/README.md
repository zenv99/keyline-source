# Official assemble wrapper

KeyLine 2.2.8 and 2.2.9 APKs were assembled on a build machine with Gradle, one ABI at a time, using `:android:assembleFossPcTest` and `-PkeylineAbi=<abi>`. KeyLine 2.2.10 and 2.2.11 were assembled in one run with `-PkeylineUniversal=true`, which writes arm64-v8a, armeabi-v7a and universal APKs (wrapper argument `all`).

`assemble-foss-pctest.sh` is a sanitized copy of that wrapper. Machine paths, lock files, and any secrets have been removed. Signing still follows the project: if `keys-local/release-keystore.properties` is present (the key is not published), the `pcTest` variant is signed; otherwise the APK is unsigned. See `BUILDING.md` for the complete corresponding-source build, including how to obtain and patch `libsimplex.so`.

`scripts/keyline-build-reproducible.sh` in this repository is the documented deterministic build. It runs the same Gradle task.

No GitHub Actions workflow published these official APKs. The `build` workflow in the private project can assemble and, only if repository secrets are set, sign; it does not create a GitHub release. Secret names only: `KEYLINE_KEYSTORE_B64`, `KEYLINE_STORE_PASSWORD`, `KEYLINE_KEY_ALIAS`, `KEYLINE_KEY_PASSWORD`.
