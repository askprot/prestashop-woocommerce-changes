#!/bin/sh
# The checker finds exactly the three names of the sample that PrestaShop 9 no longer has.
cd "$(dirname "$0")/.." || exit 1
check() {
    [ "$2" = "$3" ] && echo "OK $1" || { echo "$2"; echo "FAILED $1"; exit 1; }
}
check text "$(php bin/check-module tests/sample-module prestashop-8-to-9; echo "exit $?")" 'sample.php:3  hook    actionAdminLoginControllerBefore
sample.php:5  method  Tools::displayPrice
sample.php:6  maybe   getDiscounts() was removed from Order
3 to look at.
exit 1'
check github "$(php bin/check-module ./tests/sample-module prestashop-8-to-9 --github; echo "exit $?")" '::warning file=tests/sample-module/sample.php,line=3::hook actionAdminLoginControllerBefore
::warning file=tests/sample-module/sample.php,line=5::method Tools::displayPrice
::notice file=tests/sample-module/sample.php,line=6::maybe getDiscounts() was removed from Order
3 to look at.
exit 1'
maybe=$(mktemp -d)
echo '<?php $order->getDiscounts();' > "$maybe/a.php"
php bin/check-module "$maybe" prestashop-8-to-9 --github > /dev/null
check maybe-only "$?" 0
rm -r "$maybe"
php bin/check-module tests/sample-module prestashop-8-to-9 --wrong 2> /dev/null
check wrong-option "$?" 2
