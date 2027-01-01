# stopfrontierai.com

Landing page for the "צריך בלמים. חייבים להאט." ("We need brakes. We must slow down.") poster
campaign. Written in [Blood](https://blood-lang.org) with
[blood-web](https://github.com/anomalyco/blood-web), served from Cloudflare.

## Develop

```sh
sudo apt-get install -y clang lld   # Blood needs Clang 16+ and wasm-ld
sh scripts/install-blood.sh         # pinned Blood toolchain
nvm use && npm ci                   # wrangler (deploy tooling only)
make check                          # tests, lint, build, verify, deploy dry run
make dev                            # local preview
```

## Ship

Open a PR. CI runs `make check` and comments a preview URL. Merging to `main` deploys to
https://stopfrontierai.com.
