#!/bin/sh
# The checker finds exactly the three names of the sample that PrestaShop 9 no longer has.
cd "$(dirname "$0")/.." || exit 1
out=$(php bin/check-module tests/sample-module prestashop-8-to-9)
expected='sample.php:3  hook    actionAdminLoginControllerBefore
sample.php:5  method  Tools::displayPrice
sample.php:6  maybe   getDiscounts() was removed from Order
3 to look at.'
[ "$out" = "$expected" ] && echo OK || { echo "$out"; echo FAILED; exit 1; }
