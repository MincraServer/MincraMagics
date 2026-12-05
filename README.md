# MincraMagics
MincraMagics is a paper plugin that adds magic to your server.

## Requirement
* JDK 17

## Contributing
1. Fork MincraMagics on GitHub
   <details>
     <summary>HOW</summary>
     
     ![image](https://github.com/MincraServer/MincraMagics/assets/35805963/9e632a22-7c61-45a5-8d4f-982547d0bf10)
   </details>
3. Clone your forked repository (`git clone forked-repository-url`)
4. Prepare required libraries
   * Oraxen 1.171.0
     1. clone [this repository](https://github.com/oraxen/oraxen/tree/1.171.0)
     2. run `./gradlew build` inside the `Oraxen/` directory
     3. move `Oraxen/build/libs/oraxen-1.171.0.jar` to `MincraMagics/libs/` directory
   * CraftBukkit 1.20.4
     1. download from [here](https://getbukkit.org/download/craftbukkit)
     2. move the downloaded craftbukkit-1.20.4.jar to `MincraMagics/libs/`
5. Create your branch (`git checkout -b your-branch-name`)
6. Commit your changes (`git commit -am "your commit message"`)
7. Push (`git push origin HEAD`)
8. Create new Pull Request to dev branch

About detailed description about the code and how to add new feature (e.g. new material), please refer [Wiki](https://github.com/MincraServer/MincraMagics/wiki/)

## CI and releases
- Every push to `main` and every pull request from this repository runs `./gradlew build` (GitHub Actions, `Build`). The private plugin jars in `libs/` are fetched from MincraServer/registry with the `REGISTRY_SSH_KEY` secret, so pull requests from forks are not compiled.
- To release: set `pluginVersion` in `gradle.properties` and `version` in `src/main/resources/plugin.yml` to `X.Y.Z`, merge, then push tag `vX.Y.Z`. The `Release` workflow publishes `mincramagics-X.Y.Z.jar` (+ `.sha256`) as a GitHub Release. Production is updated from MincraServer/mc-server by running its `Bump MincraMagics` workflow, which opens a PR there; merging that PR deploys it.

## Author
- [Harineko0](https://twitter.com/Harineko0)

## Licence
[LICENSE](./LICENSE)
