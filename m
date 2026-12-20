Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761738;
	b=hB2Xu0tZpMFl2NNvTbC75pcj8Sn6URsSXG+ZjiyKCxq1T0OJ0TDyWKkOzr/zLuSO86JX
	 U8nxW3Nc5FTE7NlBf/vUr+OnysbARNlEyO9VKGp1f6tZVazpJgaTvECXa8BhTF417FgTy
	 f/uX3BbsDbvJzwfpxJ/EvB00CsswlE/3wMaNmBEhfbDws4tKXVTpEQwtJeHfzB2+0IRJU
	 1aSm8jpb0eh08IUt1pKQqzbcD4SbAxPw21UlJ+ZuDPv3Ebor+HykA1E+9dMYq4kyvxUy2
	 Hrd6MvGcV+Z+/RZjrIP5bkRBkHm/lvo1GltGpPN9+/8IOGBFcuQ2dZkwbS3SMf+Z3kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JMImV8DDT+ShyKSPoB/RhCfgal91VpRQVuap3haqOTE=;
	b=aHKaKR6H6iA+X+BN0tiAcsIa1ajDYQuvfyf6vHQPioM6WPY4924wfGWu/IzkJVuyaRjk
	 5+73N4v+J8U3fl6X9nCsU1NJ+fUZn1dWV0L673cksxAjoapPR68mzNRRor6FMMvx2YNBN
	 KbHjgl7dF3CAUwxpNxXbcD0HGMaRbHzH4hjWiEKEmQrHBuwmA/sEucMT5pgki6avwwXfW
	 QyDLhLwImGTVD9YY3TeFXObQsLAkPgy7aQadYkBAgXCwcxDa8zhuiIy8jO+MXKJFQn0e2
	 PPIEByYWLBN2OMSrdZBPYhTkDe2uTnwbtHQYk/KPqYbVrwTw7jtlcKg8YP/LlFD7iKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pl0ycg+G;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495E7606A333
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 10:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 495E7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pl0ycg+G
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f59ea0afa4so3517995ad.0
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 02:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761737; x=1798366537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JMImV8DDT+ShyKSPoB/RhCfgal91VpRQVuap3haqOTE=;
        b=Pl0ycg+Gt49RURzGuPUgWKGzJialgCPo1rdWs2CrPORthScDzL4QtSfE4syq0csxj3
         qxMqstFIMTKWoaKt0Zs7LttAFbLy0zx/DwlPq+t8PyVaLRvrUFkASn1EjWUuFvvXNpbX
         cc8EEmOl9zEJAS6UHanbYjuzscl7qU/qaDLs723N6jgC75nPpa5ZaTkN3QlGRnchouhC
         vc57HBSB9upwHE2uUH+7S1MMiaPp2XAurGwwo1EmSQPVs1axRsh/eP9luFiEhEaN4Ysm
         i1dplrS8nm0MeoARox7hFaRkswkVNd6Tji5BKeG2BEzffwX02j75FTzVBrTTV1zt0BW1
         PC7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761737; x=1798366537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JMImV8DDT+ShyKSPoB/RhCfgal91VpRQVuap3haqOTE=;
        b=S0JQi9+L9NmGkdYNu72MS3J/JGFK1Jmp4XlhdXtZSJ9re71lAtc7gGqosld6dPgcW6
         D/cTY9ZFvo53vsdYsy5TUFUOdL/5X0KP4AdN9oO0XzgkckC5+B1eVz2xJzYCbx1zThFu
         IbWpDM5TM8twX/0q20iK2dMDKdL5JLZl0Zo80t0fM9fKEzL9lGIKK9S640XwG87wFQhk
         xS87sDDQw6+lfrGw4fWVxR9f82LUFHNZRU0aarWYFFK7EJiYrGDiHKPsOn7wfG7Uvurf
         EXvRHzbz07ES6uezHtRTNKikddG5EU6n+X/3fnFfJkfziS/GmdYpfsiN8cbyy+5kbCgv
         aZkg==
X-Forwarded-Encrypted: i=1; AL+hErEkb0392dhGltlVPo0QhcEkPSITm1556GtVCAuh4ffSJ9cjl6lGKjaOsvM+7X9kggjRIeo8OoXak2ca@vger.kernel.org
X-Gm-Message-State: AB4q+uGAthOdhKWVOFlgsVE1t8bIdiUVI2U882b87kN/6EvK7by+7e5b
	UOaTETQSHJdRMurqoxbxim7xFzERqpwq2fT5LWkglftZsjPV3tgYqgZg
X-Gm-Gg: AZFdTZdSfkt3m9CcG6NVo++wy7RIwF2Vyedx0dARf+L8sU6p/j28Lf3LyrB6OuuEJPQ
	3jbPZYEVnCr2i4anxpVUZz8jMBjy0snfjUHoEv17JR2B08UguAMjD5qLDDxctq9pjyF+tPWjLeE
	82wLYn9M4Gzd64dLEN3gxK807QvjSTbDbveQSxxymmbmWMb0YRZ4WQtt0bXzGyjgp2JRjpAEXjC
	nS1mfu9Tr51NdD48hC/yvTDNYpQbWta5Or1VNfuoOslB1aUoLVDB8NTGjibZog+1Q777Zvb8qhf
	UBasQ4XshusJRselm8CR98ee9Gk1hvEUBsgAymnWfp/VzDxvdTlCMugbaoHWOWRbwl6EmGnzqMh
	9fX2+kj7wuq1lwoUDOqzZB4tYOPXXLNshpNyF4af7OjqUXfpPO8zyGO+WVkD6/AsPOO4X40pjM5
	9zSdjFC3bEDfAguoMDHC5Ska84hB+qR5YCKhYrAO5Qep8Bravz7X5ixUr9qXs4pBMx8G1z3wg1+
	0TmIYoNvZcCVgOKYXHWrYIRPWR9ty+dxAjiMJAwB+2jI/Q7rQK3obtDl8P1Y5KVyALtFvo9fHwG
	TByrrXSMwqFR0ComsQ3kGMa+Q09lV9DD
X-Received: by 2002:a17:902:ec81:b0:2f5:3278:9cc with SMTP id d9443c01a7336-2f590ebdd1amr31811735ad.27.1797761736536;
        Sun, 20 Dec 2026 02:15:36 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.15.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:15:36 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 9/9] gpiolib: kunit: add tests for bank references and gpio_device_find_by_reference()
Date: Sun, 20 Dec 2026 18:14:10 +0800
Message-ID: <20261220101410.70485-10-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220101410.70485-1-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add KUnit test coverage in drivers/gpio/gpiolib-kunit.c for 3-cell
software-node bank references and gpio_device_find_by_reference():

- Multi-bank lookup via PROPERTY_ENTRY_GPIO_BANK() resolving bank 0 and
  bank 1 independently of consumer->parent, plus -EPROBE_DEFER until the
  target bank registers.
- 2-cell and 3-cell lookup via gpio_device_find_by_reference(),
  including optional NULL output pointers and fwnode->secondary
  fallback.
- Preservation of -EPROBE_DEFER when a primary software node references
  an unregistered provider while fwnode->secondary lacks the property.
- Error handling for NULL inputs, missing property, unregistered
  provider, out-of-range offset, and invalid reference argument count.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpiolib-kunit.c | 476 +++++++++++++++++++++++++++++++++++
 1 file changed, 476 insertions(+)

diff --git a/drivers/gpio/gpiolib-kunit.c b/drivers/gpio/gpiolib-kunit.c
index 4ebfaeaaa6..fe40f8e8b4 100644
--- a/drivers/gpio/gpiolib-kunit.c
+++ b/drivers/gpio/gpiolib-kunit.c
@@ -30,6 +30,9 @@
 #define GPIO_TEST_PROVIDER_NGPIO	4
 
 KUNIT_DEFINE_ACTION_WRAPPER(gpio_device_put_wrapper, gpio_device_put, struct gpio_device *);
+KUNIT_DEFINE_ACTION_WRAPPER(fwnode_handle_put_wrapper, fwnode_handle_put,
+			    struct fwnode_handle *);
+KUNIT_DEFINE_ACTION_WRAPPER(gpiochip_remove_wrapper, gpiochip_remove, struct gpio_chip *);
 
 static void gpio_test_device_check_bound(struct kunit *test,
 					 struct device *dev, bool expected)
@@ -277,9 +280,140 @@ static void gpio_swnode_lookup_by_secondary(struct kunit *test)
 	KUNIT_ASSERT_TRUE(test, pdata->gpio_ok);
 }
 
+static struct gpio_chip *
+gpio_test_add_bank_chip(struct kunit *test, struct fwnode_handle *fwnode,
+			const char *label, u16 bank_id)
+{
+	struct gpio_chip *gc;
+	int ret;
+
+	gc = kunit_kzalloc(test, sizeof(*gc), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, gc);
+
+	gc->label = label;
+	gc->base = -1;
+	gc->ngpio = GPIO_TEST_PROVIDER_NGPIO;
+	gc->fwnode = fwnode;
+	gc->owner = THIS_MODULE;
+	gpiochip_set_bank_id(gc, bank_id);
+
+	ret = gpiochip_add_data(gc, NULL);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ret = kunit_add_action_or_reset(test, gpiochip_remove_wrapper, gc);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	return gc;
+}
+
+static void gpio_swnode_lookup_by_bank(struct kunit *test)
+{
+	struct property_entry properties[3] = { };
+	struct platform_device_info pdevinfo;
+	struct platform_device *cons;
+	struct fwnode_handle *prov_fwnode;
+	struct gpio_device *gdev0, *gdev1;
+	struct gpio_desc *desc;
+	int ret;
+
+	prov_fwnode = kunit_software_node_register(test, &gpio_test_provider_swnode);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, prov_fwnode);
+
+	gpio_test_add_bank_chip(test, prov_fwnode, "gpio-test-bank0", 0);
+	gpio_test_add_bank_chip(test, prov_fwnode, "gpio-test-bank1", 1);
+
+	gdev0 = gpio_device_find_by_label("gpio-test-bank0");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, gdev0);
+	ret = kunit_add_action_or_reset(test, gpio_device_put_wrapper, gdev0);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	gdev1 = gpio_device_find_by_label("gpio-test-bank1");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, gdev1);
+	ret = kunit_add_action_or_reset(test, gpio_device_put_wrapper, gdev1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	KUNIT_EXPECT_EQ(test, gpio_device_get_bank_id(gdev0), 0);
+	KUNIT_EXPECT_EQ(test, gpio_device_get_bank_id(gdev1), 1);
+
+	properties[0] = PROPERTY_ENTRY_GPIO_BANK("bank0-gpios",
+						 &gpio_test_provider_swnode,
+						 0, 1, GPIO_ACTIVE_HIGH);
+	properties[1] = PROPERTY_ENTRY_GPIO_BANK("bank1-gpios",
+						 &gpio_test_provider_swnode,
+						 1, 2, GPIO_ACTIVE_LOW);
+
+	pdevinfo = (struct platform_device_info){
+		.name = "gpio-test-bank-consumer",
+		.id = PLATFORM_DEVID_NONE,
+		.properties = properties,
+	};
+
+	cons = kunit_platform_device_register_full(test, &pdevinfo);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, cons);
+
+	desc = gpiod_get(&cons->dev, "bank0", GPIOD_ASIS);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, desc);
+	KUNIT_EXPECT_PTR_EQ(test, gpiod_to_gpio_device(desc), gdev0);
+	KUNIT_EXPECT_FALSE(test, gpiod_is_active_low(desc));
+	gpiod_put(desc);
+
+	desc = gpiod_get(&cons->dev, "bank1", GPIOD_ASIS);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, desc);
+	KUNIT_EXPECT_PTR_EQ(test, gpiod_to_gpio_device(desc), gdev1);
+	KUNIT_EXPECT_TRUE(test, gpiod_is_active_low(desc));
+	gpiod_put(desc);
+}
+
+static void gpio_swnode_lookup_bank_defer(struct kunit *test)
+{
+	struct property_entry properties[2] = { };
+	struct platform_device_info pdevinfo;
+	struct platform_device *cons;
+	struct fwnode_handle *prov_fwnode;
+	struct gpio_device *gdev1;
+	struct gpio_desc *desc;
+	int ret;
+
+	prov_fwnode = kunit_software_node_register(test, &gpio_test_provider_swnode);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, prov_fwnode);
+
+	gpio_test_add_bank_chip(test, prov_fwnode, "gpio-test-bank0", 0);
+
+	properties[0] = PROPERTY_ENTRY_GPIO_BANK("foo-gpios",
+						 &gpio_test_provider_swnode,
+						 1, 0, GPIO_ACTIVE_HIGH);
+
+	pdevinfo = (struct platform_device_info){
+		.name = "gpio-test-bank-defer-consumer",
+		.id = PLATFORM_DEVID_NONE,
+		.properties = properties,
+	};
+
+	cons = kunit_platform_device_register_full(test, &pdevinfo);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, cons);
+
+	desc = gpiod_get(&cons->dev, "foo", GPIOD_ASIS);
+	KUNIT_EXPECT_TRUE(test, IS_ERR(desc));
+	KUNIT_EXPECT_EQ(test, PTR_ERR(desc), -EPROBE_DEFER);
+
+	gpio_test_add_bank_chip(test, prov_fwnode, "gpio-test-bank1", 1);
+
+	gdev1 = gpio_device_find_by_label("gpio-test-bank1");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, gdev1);
+	ret = kunit_add_action_or_reset(test, gpio_device_put_wrapper, gdev1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	desc = gpiod_get(&cons->dev, "foo", GPIOD_ASIS);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, desc);
+	KUNIT_EXPECT_PTR_EQ(test, gpiod_to_gpio_device(desc), gdev1);
+	gpiod_put(desc);
+}
+
 static struct kunit_case gpio_swnode_lookup_tests[] = {
 	KUNIT_CASE(gpio_swnode_lookup_by_primary),
 	KUNIT_CASE(gpio_swnode_lookup_by_secondary),
+	KUNIT_CASE(gpio_swnode_lookup_by_bank),
+	KUNIT_CASE(gpio_swnode_lookup_bank_defer),
 	{ }
 };
 
@@ -995,12 +1129,354 @@ static struct kunit_suite gpio_lookup_tables_suite = {
 	.init = gpio_test_register_drivers,
 };
 
+static int gpio_find_by_reference_init(struct kunit *test)
+{
+	int ret;
+
+	ret = kunit_platform_driver_register(test, &gpio_test_provider_driver);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	return 0;
+}
+
+static struct platform_device *
+gpio_find_by_reference_register_provider(struct kunit *test)
+{
+	struct platform_device_info pdevinfo = {
+		.name = GPIO_TEST_PROVIDER,
+		.id = PLATFORM_DEVID_NONE,
+		.swnode = &gpio_test_provider_swnode,
+	};
+	struct platform_device *pdev;
+
+	pdev = kunit_platform_device_register_full(test, &pdevinfo);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, pdev);
+
+	gpio_test_device_check_bound(test, &pdev->dev, true);
+
+	return pdev;
+}
+
+static void gpio_find_by_reference_swnode(struct kunit *test)
+{
+	struct property_entry properties[2] = { };
+	struct fwnode_reference_args args = { };
+	struct fwnode_handle *cons_fwnode;
+	struct platform_device *prvd;
+	struct gpio_device *gdev;
+	unsigned long lflags = 0;
+	unsigned int offset = 0;
+	int ret;
+
+	prvd = gpio_find_by_reference_register_provider(test);
+
+	properties[0] = PROPERTY_ENTRY_GPIO("reset-gpios",
+					    &gpio_test_provider_swnode,
+					    2, GPIO_ACTIVE_LOW | GPIO_OPEN_DRAIN);
+
+	cons_fwnode = kunit_fwnode_create_software_node(test, properties, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, cons_fwnode);
+
+	gdev = gpio_device_find_by_reference(cons_fwnode, "reset-gpios",
+					     &args, &offset, &lflags);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, gdev);
+
+	ret = kunit_add_action_or_reset(test, gpio_device_put_wrapper, gdev);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ret = kunit_add_action_or_reset(test, fwnode_handle_put_wrapper, args.fwnode);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	KUNIT_EXPECT_STREQ(test, gpio_device_get_label(gdev), GPIO_TEST_PROVIDER);
+	KUNIT_EXPECT_EQ(test, gpio_device_get_bank_id(gdev), -ENOENT);
+	KUNIT_EXPECT_EQ(test, offset, 2);
+	KUNIT_EXPECT_EQ(test, lflags, GPIO_ACTIVE_LOW | GPIO_OPEN_DRAIN);
+	KUNIT_EXPECT_PTR_EQ(test, args.fwnode, dev_fwnode(&prvd->dev));
+	KUNIT_EXPECT_EQ(test, args.nargs, 2);
+	KUNIT_EXPECT_EQ(test, args.args[0], 2);
+	KUNIT_EXPECT_EQ(test, args.args[1], GPIO_ACTIVE_LOW | GPIO_OPEN_DRAIN);
+}
+
+static void gpio_find_by_reference_swnode_bank(struct kunit *test)
+{
+	struct property_entry properties[2] = { };
+	struct fwnode_reference_args args = { };
+	struct fwnode_handle *prov_fwnode, *cons_fwnode;
+	struct gpio_device *gdev, *gdev1;
+	unsigned long lflags = 0;
+	unsigned int offset = 0;
+	int ret;
+
+	prov_fwnode = kunit_software_node_register(test, &gpio_test_provider_swnode);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, prov_fwnode);
+
+	gpio_test_add_bank_chip(test, prov_fwnode, "gpio-test-bank0", 0);
+	gpio_test_add_bank_chip(test, prov_fwnode, "gpio-test-bank1", 1);
+
+	gdev1 = gpio_device_find_by_label("gpio-test-bank1");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, gdev1);
+	ret = kunit_add_action_or_reset(test, gpio_device_put_wrapper, gdev1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	properties[0] = PROPERTY_ENTRY_GPIO_BANK("reset-gpios",
+						 &gpio_test_provider_swnode,
+						 1, 2, GPIO_ACTIVE_LOW);
+
+	cons_fwnode = kunit_fwnode_create_software_node(test, properties, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, cons_fwnode);
+
+	gdev = gpio_device_find_by_reference(cons_fwnode, "reset-gpios",
+					     &args, &offset, &lflags);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, gdev);
+
+	ret = kunit_add_action_or_reset(test, gpio_device_put_wrapper, gdev);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ret = kunit_add_action_or_reset(test, fwnode_handle_put_wrapper, args.fwnode);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	KUNIT_EXPECT_PTR_EQ(test, gdev, gdev1);
+	KUNIT_EXPECT_EQ(test, gpio_device_get_bank_id(gdev), 1);
+	KUNIT_EXPECT_EQ(test, offset, 2);
+	KUNIT_EXPECT_EQ(test, lflags, GPIO_ACTIVE_LOW);
+	KUNIT_EXPECT_PTR_EQ(test, args.fwnode, prov_fwnode);
+	KUNIT_EXPECT_EQ(test, args.nargs, 3);
+	KUNIT_EXPECT_EQ(test, args.args[0], 1);
+	KUNIT_EXPECT_EQ(test, args.args[1], 2);
+	KUNIT_EXPECT_EQ(test, args.args[2], GPIO_ACTIVE_LOW);
+}
+
+static void gpio_find_by_reference_optional_outputs(struct kunit *test)
+{
+	struct property_entry properties[2] = { };
+	struct fwnode_handle *cons_fwnode;
+	struct gpio_device *gdev;
+	int ret;
+
+	gpio_find_by_reference_register_provider(test);
+
+	properties[0] = PROPERTY_ENTRY_GPIO("reset-gpios",
+					    &gpio_test_provider_swnode,
+					    1, GPIO_ACTIVE_HIGH);
+
+	cons_fwnode = kunit_fwnode_create_software_node(test, properties, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, cons_fwnode);
+
+	gdev = gpio_device_find_by_reference(cons_fwnode, "reset-gpios",
+					     NULL, NULL, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, gdev);
+
+	ret = kunit_add_action_or_reset(test, gpio_device_put_wrapper, gdev);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	KUNIT_EXPECT_STREQ(test, gpio_device_get_label(gdev), GPIO_TEST_PROVIDER);
+}
+
+static void gpio_find_by_reference_secondary_fwnode(struct kunit *test)
+{
+	struct property_entry properties[2] = { };
+	struct fwnode_reference_args args = { };
+	struct fwnode_handle *primary, *secondary;
+	struct platform_device *prvd;
+	struct gpio_device *gdev;
+	unsigned long lflags = 0;
+	unsigned int offset = 0;
+	int ret;
+
+	prvd = gpio_find_by_reference_register_provider(test);
+
+	properties[0] = PROPERTY_ENTRY_GPIO("reset-gpios",
+					    &gpio_test_provider_swnode,
+					    3, GPIO_ACTIVE_LOW);
+
+	secondary = kunit_fwnode_create_software_node(test, properties, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, secondary);
+
+	primary = kunit_kzalloc(test, sizeof(*primary), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, primary);
+
+	fwnode_init(primary, NULL);
+	primary->secondary = secondary;
+
+	gdev = gpio_device_find_by_reference(primary, "reset-gpios",
+					     &args, &offset, &lflags);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, gdev);
+
+	ret = kunit_add_action_or_reset(test, gpio_device_put_wrapper, gdev);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ret = kunit_add_action_or_reset(test, fwnode_handle_put_wrapper, args.fwnode);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	KUNIT_EXPECT_EQ(test, offset, 3);
+	KUNIT_EXPECT_EQ(test, lflags, GPIO_ACTIVE_LOW);
+	KUNIT_EXPECT_PTR_EQ(test, args.fwnode, dev_fwnode(&prvd->dev));
+}
+
+static void gpio_find_by_reference_primary_defer_with_secondary(struct kunit *test)
+{
+	static const struct software_node unreg_swnode = {
+		.name = "gpio-test-unreg-primary-defer",
+	};
+	struct property_entry primary_props[2] = { };
+	struct property_entry empty_props[1] = { };
+	struct fwnode_handle *primary, *secondary;
+	struct gpio_device *gdev;
+
+	primary_props[0] = PROPERTY_ENTRY_GPIO("reset-gpios", &unreg_swnode,
+					       0, GPIO_ACTIVE_HIGH);
+
+	primary = kunit_fwnode_create_software_node(test, primary_props, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, primary);
+
+	secondary = kunit_fwnode_create_software_node(test, empty_props, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, secondary);
+
+	primary->secondary = secondary;
+
+	gdev = gpio_device_find_by_reference(primary, "reset-gpios",
+					     NULL, NULL, NULL);
+	KUNIT_EXPECT_TRUE(test, IS_ERR(gdev));
+	KUNIT_EXPECT_EQ(test, PTR_ERR(gdev), -EPROBE_DEFER);
+
+	primary->secondary = NULL;
+}
+
+static void gpio_find_by_reference_invalid_args(struct kunit *test)
+{
+	struct property_entry properties[1] = { };
+	struct fwnode_handle *cons_fwnode;
+	struct gpio_device *gdev;
+
+	cons_fwnode = kunit_fwnode_create_software_node(test, properties, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, cons_fwnode);
+
+	gdev = gpio_device_find_by_reference(NULL, "reset-gpios",
+					     NULL, NULL, NULL);
+	KUNIT_EXPECT_TRUE(test, IS_ERR(gdev));
+	KUNIT_EXPECT_EQ(test, PTR_ERR(gdev), -EINVAL);
+
+	gdev = gpio_device_find_by_reference(cons_fwnode, NULL,
+					     NULL, NULL, NULL);
+	KUNIT_EXPECT_TRUE(test, IS_ERR(gdev));
+	KUNIT_EXPECT_EQ(test, PTR_ERR(gdev), -EINVAL);
+}
+
+static void gpio_find_by_reference_missing_property(struct kunit *test)
+{
+	struct property_entry properties[1] = { };
+	struct fwnode_handle *cons_fwnode;
+	struct gpio_device *gdev;
+
+	cons_fwnode = kunit_fwnode_create_software_node(test, properties, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, cons_fwnode);
+
+	gdev = gpio_device_find_by_reference(cons_fwnode, "reset-gpios",
+					     NULL, NULL, NULL);
+	KUNIT_EXPECT_TRUE(test, IS_ERR(gdev));
+	KUNIT_EXPECT_EQ(test, PTR_ERR(gdev), -ENOENT);
+}
+
+static void gpio_find_by_reference_unregistered_provider(struct kunit *test)
+{
+	static const struct software_node unreg_swnode = {
+		.name = "gpio-test-unregistered-provider",
+	};
+	struct property_entry properties[2] = { };
+	struct fwnode_handle *cons_fwnode, *prov_fwnode;
+	struct gpio_device *gdev;
+
+	properties[0] = PROPERTY_ENTRY_GPIO("reset-gpios", &unreg_swnode,
+					    0, GPIO_ACTIVE_HIGH);
+
+	cons_fwnode = kunit_fwnode_create_software_node(test, properties, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, cons_fwnode);
+
+	/* Referenced software_node is not registered with fwnode yet. */
+	gdev = gpio_device_find_by_reference(cons_fwnode, "reset-gpios",
+					     NULL, NULL, NULL);
+	KUNIT_EXPECT_TRUE(test, IS_ERR(gdev));
+	KUNIT_EXPECT_EQ(test, PTR_ERR(gdev), -EPROBE_DEFER);
+
+	/* Software node registered, but no gpio_device bound to it yet. */
+	prov_fwnode = kunit_software_node_register(test, &unreg_swnode);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, prov_fwnode);
+
+	gdev = gpio_device_find_by_reference(cons_fwnode, "reset-gpios",
+					     NULL, NULL, NULL);
+	KUNIT_EXPECT_TRUE(test, IS_ERR(gdev));
+	KUNIT_EXPECT_EQ(test, PTR_ERR(gdev), -EPROBE_DEFER);
+}
+
+static void gpio_find_by_reference_offset_out_of_range(struct kunit *test)
+{
+	struct property_entry properties[2] = { };
+	struct fwnode_handle *cons_fwnode;
+	struct gpio_device *gdev;
+
+	gpio_find_by_reference_register_provider(test);
+
+	properties[0] = PROPERTY_ENTRY_GPIO("reset-gpios",
+					    &gpio_test_provider_swnode,
+					    GPIO_TEST_PROVIDER_NGPIO,
+					    GPIO_ACTIVE_HIGH);
+
+	cons_fwnode = kunit_fwnode_create_software_node(test, properties, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, cons_fwnode);
+
+	gdev = gpio_device_find_by_reference(cons_fwnode, "reset-gpios",
+					     NULL, NULL, NULL);
+	KUNIT_EXPECT_TRUE(test, IS_ERR(gdev));
+	KUNIT_EXPECT_EQ(test, PTR_ERR(gdev), -EINVAL);
+}
+
+static void gpio_find_by_reference_invalid_nargs(struct kunit *test)
+{
+	struct property_entry properties[2] = { };
+	struct fwnode_handle *cons_fwnode;
+	struct gpio_device *gdev;
+
+	gpio_find_by_reference_register_provider(test);
+
+	properties[0] = PROPERTY_ENTRY_REF("reset-gpios",
+					   &gpio_test_provider_swnode, 0);
+
+	cons_fwnode = kunit_fwnode_create_software_node(test, properties, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, cons_fwnode);
+
+	gdev = gpio_device_find_by_reference(cons_fwnode, "reset-gpios",
+					     NULL, NULL, NULL);
+	KUNIT_EXPECT_TRUE(test, IS_ERR(gdev));
+	KUNIT_EXPECT_EQ(test, PTR_ERR(gdev), -EINVAL);
+}
+
+static struct kunit_case gpio_find_by_reference_tests[] = {
+	KUNIT_CASE(gpio_find_by_reference_swnode),
+	KUNIT_CASE(gpio_find_by_reference_swnode_bank),
+	KUNIT_CASE(gpio_find_by_reference_optional_outputs),
+	KUNIT_CASE(gpio_find_by_reference_secondary_fwnode),
+	KUNIT_CASE(gpio_find_by_reference_primary_defer_with_secondary),
+	KUNIT_CASE(gpio_find_by_reference_invalid_args),
+	KUNIT_CASE(gpio_find_by_reference_missing_property),
+	KUNIT_CASE(gpio_find_by_reference_unregistered_provider),
+	KUNIT_CASE(gpio_find_by_reference_offset_out_of_range),
+	KUNIT_CASE(gpio_find_by_reference_invalid_nargs),
+	{ }
+};
+
+static struct kunit_suite gpio_find_by_reference_test_suite = {
+	.name = "gpio-find-by-reference",
+	.test_cases = gpio_find_by_reference_tests,
+	.init = gpio_find_by_reference_init,
+};
+
 kunit_test_suites(
 	&gpio_swnode_lookup_test_suite,
 	&gpio_swnode_probe_order_test_suite,
 	&gpio_unbind_with_consumers_test_suite,
 	&gpio_swnode_hog_test_suite,
 	&gpio_lookup_tables_suite,
+	&gpio_find_by_reference_test_suite,
 );
 
 MODULE_DESCRIPTION("Test module for the GPIO subsystem");
-- 
2.56.1

