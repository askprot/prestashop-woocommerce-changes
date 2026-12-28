# What changed between PrestaShop and WooCommerce versions

Hooks, public methods, database tables and API resources that were added, removed or changed between major versions, read from the code of the released versions. For developers who upgrade a module or a plugin and want to know what will break.

| Upgrade | Read it | Data |
|---|---|---|
| PrestaShop 1.7.8.11 → 8.2.8 | [prestashop-1.7.8-to-8.md](prestashop-1.7.8-to-8.md) | [JSON](data/prestashop-1.7.8-to-8.json) |
| PrestaShop 8.2.8 → 9.2.0 | [prestashop-8-to-9.md](prestashop-8-to-9.md) | [JSON](data/prestashop-8-to-9.json) |
| WooCommerce 10.0.7 → 11.4.1 | [woocommerce-10-to-11.md](woocommerce-10-to-11.md) | [JSON](data/woocommerce-10-to-11.json) |

## Check your module

```
bin/check-module path/to/your-module prestashop-8-to-9
```

```
sample.php:3  hook    actionAdminLoginControllerBefore
sample.php:5  method  Tools::displayPrice
sample.php:6  maybe   getDiscounts() was removed from Order
3 to look at.
```

It needs PHP 7.1 or newer and nothing else. It only compares names and never runs your code. `maybe` means a call on an object whose class it cannot know. "Nothing found" is a good sign, not proof: test the module in a shop of the new version.

## Check on every push

```yaml
# .github/workflows/platform-changes.yml
name: Platform changes
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: askprot/prestashop-woocommerce-changes@v1
        with:
          changes: prestashop-8-to-9   # or prestashop-1.7.8-to-8, woocommerce-10-to-11
          path: .
```

Findings appear next to the lines in the pull request. A name that is gone fails the job; a `maybe` is only a notice. If your module supports both versions and guards the old call with a version check, the call is still reported: set `fail: false` to keep the warnings without a red build. The action runs on your runner and sends nothing anywhere.

We ran it on 18 public modules and plugins (December 2026). It named 6 calls or hooks in 3 of them that the new version no longer has. At least 2 of the 6 were behind a version check, so read the code before you change it. Most of the `maybe` lines were unrelated methods with the same name.

## How to read the lists

- **Hooks removed**: the name is gone from the hook list and from the core code of the new version.
- **Hooks no longer listed, but still fired**: PrestaShop builds many hook names at run time, for example `actionObject` + class + `UpdateAfter`. A plain comparison of two versions calls these removed. They are not, so they have their own section. A name counts as still fired only if the new version has code that can fire it.
- **Methods**: public methods of about 50 PrestaShop core classes that modules use most (`Product`, `Order`, `Cart`, `Tools`…), not of every class. For WooCommerce, public and protected methods of the classes plugins use.
- **Method signatures changed** (PrestaShop only): a different number of parameters, or static against not static. Changed types are not listed.
- **Tables and columns**: of a fresh installation, without the prefix. Tables of the modules shipped with PrestaShop are left out.

Changed behaviour behind an unchanged name is not here. Read the official notes too: [PrestaShop](https://devdocs.prestashop-project.org/9/modules/core-updates/), [WooCommerce](https://developer.woocommerce.com/).

## Found a mistake?

Open an issue with the name and the version. The lists are generated, so a correction goes into the generator and the files are built again.

## Who makes it

[AskProt](https://askprot.com/en/) builds and tests modules for online shops. We need these lists for our own modules, so we keep them current. PrestaShop and WooCommerce are trademarks of their owners; this project is not affiliated with them.

## License

[MIT](LICENSE). The lists hold names and signatures only, no code of either platform.
