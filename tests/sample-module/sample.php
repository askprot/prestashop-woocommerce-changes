<?php
// Uses names that are gone in PrestaShop 9, and some that are fine.
$this->registerHook('actionAdminLoginControllerBefore');
$this->registerHook('actionObjectOrderUpdateAfter');
$text = Tools::displayPrice(10);
$discounts = $order->getDiscounts();
$price = Product::getPriceStatic(1);
