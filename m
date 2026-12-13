Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188248;
	b=bgNue16kjUe6CWgCoPSmzSheMDeiB9qUbEKjbxRB76uVsAe5TMN3AcBwE50bqr0UxrYy
	 ugwvjKr2EU9cC91qcYNHF+KPmme13PjplqzMsoy7OyD+cN+xdKPWMGv/DKKZCOyZC/1V8
	 UAuIjxhynYb2so8M6I+tSlRcSmqhH5HL5P548OEp53wTmImXja1NbA1x/4SjGS9VmHNA0
	 8EZdf6YprHlMuk7qAHXHMsqBPvC4n740cJLxXkhiQtB2WlPQEQIqRLcWUTG9a2RmFGici
	 R/HJ96WegLitSdpZo8zMxgz82HrKiBPUE2JQX+gZa3godUrnxjsWHBsADI9S5r75oNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FKJ/qqzpsjSvwTNyWhN+n0NmO/z7/t33Iqvp8CIu1Eg=;
	b=gTTNEK61BTLcvr7pHNkyXKmUBStCVsM5hwVl/T5aYYjGKbMY+KBFLPS+CMNtDksaCGeu
	 ADi9UMPQgx4gycvazP40PlEdAZUvG3wHaCY+4+Bp3MOe5+WgyaAF5SlBv0zKbQieKsrlK
	 bJWsnUdocDfb7PbvoHxzjDoR/ExQIUGVnKAnMBnRn9mi+ySPsiF8+LFq1H3qO7K8ngrBe
	 XldVZKXXn1Id8/ungCaiP/8uzQK1LPU3EQDWUwC72AtSmrdajANWCQqlZhSAZc7T1bf9Y
	 zTXA/xEtp/0ZJCQsFpGVlmXL6z7/4igmLPpkKr6280DhHDTqixY4f1lay2dGYEvysSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugX5Jui3;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9DC606A32F
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 18:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B9DC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugX5Jui3
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-574d803e863so1109969b6e.0
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 10:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188247; x=1797793047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FKJ/qqzpsjSvwTNyWhN+n0NmO/z7/t33Iqvp8CIu1Eg=;
        b=ugX5Jui3GnyfwCmdCHQ41SlKbr6802V8uwN1TwkBRuBeJAN+/eFgEz0TyaXyl3+A5R
         meKEUSrCudBhwQcpRVDYYhhd0Af3wCZG/wPo7HFGtu8+7EZUqO+EAtCPUHXhlAh3KShp
         lXoMcBGAbtve7JHaoWtBljHqSXFFY2lNEkMk4jhxTp3WoHcA6Wlj1zZ98BIiXUl8vCT3
         JlVSOMa5Gc8NE/g6akZY352Z77edKrSsniuWV9qyJdgxHsdpoBeaLVvTw2v6qkopGDhe
         2REPFzVsXm6dqRPcLAWVbskhXCou4uzRr/PhGH3ZG14qbr1gQcy0bkWwsSTNeqFSiPgK
         jpuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188247; x=1797793047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FKJ/qqzpsjSvwTNyWhN+n0NmO/z7/t33Iqvp8CIu1Eg=;
        b=TfI6ubjwRuB+HprjVr26KpRhIsECqZVS2mDT8YnpyufmGET13mcsksesz7ZSiEchl7
         csXYwn8/OaJDPdNYzwRDJ886zGoT2FpSxLonbwncpwjEMGV0kgpT+yGuVBR6/BiX8kuM
         lW3RrEPsFsUMXGFTQAYSRX1rhYXe2ELbtV0a8XywL49mH6jn5Egho5+LWOQG7vPi8k/K
         5yuXKvNj0eviQjgFGJF5lu6BIhnVV3pOFoOCUY/ljOJukAYL2Y0k8fOMTNWuVmVzFp9d
         EAkokejDm9I2xhKSxaNLc8SXAr2V0tkOkE8EhXCSbqAUbtwIkVD4BwLZtfF0kF7/0MEd
         c87A==
X-Forwarded-Encrypted: i=1; AL+hErG/Z4Kmo/wCe7wJs72eLfVVsvtv1wF3ozxlkIws2/lpTncYcVAr5kcsAERyMXDD31DQkC2WHpttMRrv@vger.kernel.org
X-Gm-Message-State: APuU4Z9VT/vaS4lgiZwzl5vX2PPMdF5NGT4zDHQmgsT/dkfuxKMsA+7x
	x44EofIxJh9UR2yq9WiWyOiHceZlJM/1w0ZEvomrYRrnlVS/p6GsmbPSaz4FAPquhXM=
X-Gm-Gg: AZFdTZdApIdaKkU13LtavLz0mJFRAhK0u81S7U5jBwHfCUTEJ3U0d2zvZBd8atV0UbA
	rqe62Kat56okXKE0jydURuLXZIX88im3aN2TSYjVG15wHJN2zOGPXRI+MnUjh4Y/eN8wGjuTZ/8
	AZ7+8pztB7IUeuCbHxjq1kaKebC774mCzi/Ti8emmweTW6kfJ7Ia5KZQN6BJit7gwWIuZ3uSVnm
	Ru4japONCfTyNXv2LGIhyAFr4x+8iIMQkPWN/pkzxR6kBerJ4kzR9cGZw2OeI/rzKGPqe07iwUF
	a+1vPlWPZHEFrT0dsRpfsglYLX0FdeQe1OdjF/fg03bwxdacfzu7YWn3ihpA3gcBLMbAvWWI/0e
	YQ4+NC2JMklU4u9ims+Pn4ja04Lpl5s6SfH5OAf2ZNVunNTqbrHYV2aN+VCBD3Zoi8Z4j5VjTNO
	D7HXmmOLy1HBK/NKIZPG/gEyurJqswlFPR+3BeY2RsieYvdopwZkuyyddiJoXrY3sDcdmMKx06D
	bUm7BnMjngiG88/2kDJfkA50BWjiRsLMDLtLrtxmpg+eBg0QstXeL899LaP9QqJZmwbcCaTcRzx
	QXY/exS14oQQF/wVJ7iXKEKHjg==
X-Received: by 2002:a05:6808:c1d1:b0:573:680:4bc3 with SMTP id 5614622812f47-57fea1f0616mr5667403b6e.58.1797188246921;
        Sun, 13 Dec 2026 10:57:26 -0800 (PST)
Received: from AERO17 ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7236f8fsm4356287b6e.17.2026.12.13.10.57.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:57:26 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 6/6] gpiolib: kunit: add tests for gpio_device_find_by_reference()
Date: Mon, 14 Dec 2026 02:56:56 +0800
Message-ID: <20261213185656.204894-7-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213185656.204894-1-cyan2254650260@gmail.com>
References: <20261213185656.204894-1-cyan2254650260@gmail.com>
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

Add KUnit test coverage in drivers/gpio/gpiolib-kunit.c for the new
gpio_device_find_by_reference() API and parent gpio_device preference in
swnode GPIO lookup:

- Basic software-node lookup returning gpio_device, reference arguments,
  hardware offset, and lookup flags.
- Optional NULL output pointers for args, offset, and lflags.
- Fallback to fwnode->secondary when the primary fwnode lacks the
  property.
- Error handling for NULL inputs (-EINVAL), missing property (-ENOENT),
  unregistered software node or provider (-EPROBE_DEFER), and
  out-of-range offset (-EINVAL).
- Parent gpio_device matching and -ENODEV after parent removal when
  multiple gpio_devices share one fwnode.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpiolib-kunit.c | 322 +++++++++++++++++++++++++++++++++++
 1 file changed, 322 insertions(+)

diff --git a/drivers/gpio/gpiolib-kunit.c b/drivers/gpio/gpiolib-kunit.c
index 4ebfaeaaa6..9e00417139 100644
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
@@ -277,9 +280,88 @@ static void gpio_swnode_lookup_by_secondary(struct kunit *test)
 	KUNIT_ASSERT_TRUE(test, pdata->gpio_ok);
 }
 
+static void gpio_swnode_lookup_prefer_parent(struct kunit *test)
+{
+	struct property_entry properties[2] = { };
+	struct platform_device_info pdevinfo;
+	struct platform_device *child;
+	struct fwnode_handle *prov_fwnode;
+	struct gpio_device *gdev0, *gdev1;
+	struct gpio_chip *gc0, *gc1;
+	struct gpio_desc *desc;
+	int ret;
+
+	prov_fwnode = kunit_software_node_register(test, &gpio_test_provider_swnode);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, prov_fwnode);
+
+	gc0 = kunit_kzalloc(test, sizeof(*gc0), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, gc0);
+	gc0->label = "gpio-test-bank0";
+	gc0->base = -1;
+	gc0->ngpio = GPIO_TEST_PROVIDER_NGPIO;
+	gc0->fwnode = prov_fwnode;
+	gc0->owner = THIS_MODULE;
+
+	ret = gpiochip_add_data(gc0, NULL);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	ret = kunit_add_action_or_reset(test, gpiochip_remove_wrapper, gc0);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	gc1 = kunit_kzalloc(test, sizeof(*gc1), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, gc1);
+	gc1->label = "gpio-test-bank1";
+	gc1->base = -1;
+	gc1->ngpio = GPIO_TEST_PROVIDER_NGPIO;
+	gc1->fwnode = prov_fwnode;
+	gc1->owner = THIS_MODULE;
+
+	ret = gpiochip_add_data(gc1, NULL);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	ret = kunit_add_action_or_reset(test, gpiochip_remove_wrapper, gc1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	gdev0 = gpio_device_find_by_fwnode(prov_fwnode);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, gdev0);
+	ret = kunit_add_action_or_reset(test, gpio_device_put_wrapper, gdev0);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	gdev1 = gpio_device_find_by_label("gpio-test-bank1");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, gdev1);
+	ret = kunit_add_action_or_reset(test, gpio_device_put_wrapper, gdev1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	KUNIT_ASSERT_PTR_NE(test, gdev0, gdev1);
+
+	properties[0] = PROPERTY_ENTRY_GPIO("foo-gpios",
+					    &gpio_test_provider_swnode,
+					    0, GPIO_ACTIVE_HIGH);
+
+	pdevinfo = (struct platform_device_info){
+		.name = "gpio-test-parent-child",
+		.id = PLATFORM_DEVID_NONE,
+		.parent = gpio_device_to_device(gdev1),
+		.properties = properties,
+	};
+
+	child = kunit_platform_device_register_full(test, &pdevinfo);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	desc = gpiod_get(&child->dev, "foo", GPIOD_ASIS);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, desc);
+	KUNIT_EXPECT_PTR_EQ(test, gpiod_to_gpio_device(desc), gdev1);
+	gpiod_put(desc);
+
+	kunit_release_action(test, gpiochip_remove_wrapper, gc1);
+
+	desc = gpiod_get(&child->dev, "foo", GPIOD_ASIS);
+	KUNIT_EXPECT_TRUE(test, IS_ERR(desc));
+	KUNIT_EXPECT_EQ(test, PTR_ERR(desc), -ENODEV);
+}
+
 static struct kunit_case gpio_swnode_lookup_tests[] = {
 	KUNIT_CASE(gpio_swnode_lookup_by_primary),
 	KUNIT_CASE(gpio_swnode_lookup_by_secondary),
+	KUNIT_CASE(gpio_swnode_lookup_prefer_parent),
 	{ }
 };
 
@@ -995,12 +1077,252 @@ static struct kunit_suite gpio_lookup_tables_suite = {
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
+	KUNIT_EXPECT_EQ(test, offset, 2);
+	KUNIT_EXPECT_EQ(test, lflags, GPIO_ACTIVE_LOW | GPIO_OPEN_DRAIN);
+	KUNIT_EXPECT_PTR_EQ(test, args.fwnode, dev_fwnode(&prvd->dev));
+	KUNIT_EXPECT_EQ(test, args.nargs, 2);
+	KUNIT_EXPECT_EQ(test, args.args[0], 2);
+	KUNIT_EXPECT_EQ(test, args.args[1], GPIO_ACTIVE_LOW | GPIO_OPEN_DRAIN);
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
+static struct kunit_case gpio_find_by_reference_tests[] = {
+	KUNIT_CASE(gpio_find_by_reference_swnode),
+	KUNIT_CASE(gpio_find_by_reference_optional_outputs),
+	KUNIT_CASE(gpio_find_by_reference_secondary_fwnode),
+	KUNIT_CASE(gpio_find_by_reference_invalid_args),
+	KUNIT_CASE(gpio_find_by_reference_missing_property),
+	KUNIT_CASE(gpio_find_by_reference_unregistered_provider),
+	KUNIT_CASE(gpio_find_by_reference_offset_out_of_range),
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

