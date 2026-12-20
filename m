Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763049;
	b=2jc0gHskeagR4hKMGEbUkOamYksYx0TPcKUcr2sPjm+ZYl0yViIQZfGAsgqEJIBKje8P
	 MSqCSfVmMZhmHCb79Q4tVe1Pq1gYejtdV4qUfrWjCPNGy/fpafMLqe2MgkBuiVF5sW06L
	 l2dmdGzXPD5ZHcZxo5jCn4SFzoll3LGeV3C+0IUWWPBxGHLarwz0N3PqGTlpIXhTLoQEa
	 jw6G5HCnnkAnXux4aNX3z/kMGN7zZVkN0Csj9O3H0e+Nuj8pitsrzfj0b8XlJvnQACC9N
	 AftDSHf1tUp6HBLqtG80vAO3WcYYAz74G0kLyzAvnHiDpr18MYoDEaw8WauuiNY4QnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/iynmD1uNPFzwaJPfmRuywJ29sLdNDFqnhDCWBJQYMI=;
	b=USytY4Etsfyh8ah/9F4Ovnku4ywi/zVWtAk8ukYK7b+mWWHBQaWrLMH6NahSS5HpOudC
	 F3fIQZ3CtFv9QDKYB+z630ViFCaiJn9owLtHis7JLFoBeMtRA6wpBIAy6EiZqE6EvR42G
	 rYes8F59HTa2HsY3g/VBNwa6Utb2Hc/SEofAf9+fUzkMBJuSpg70froK1z2lgjMABpo7O
	 SvQYvB0YQXtZ1fJu9LnQMq8L+LczV4nAtq79MiLpNsXVipFCMwThmiP0DBdaH6eggGMq0
	 jnrQVljUSJMnI42nBb2mqlCyrNapBNkwsNA63/CiYsnXC6BJDGtu+FmHPzIlWDPKiOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3yMaWmJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA723606A31A
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 10:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3yMaWmJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63D471F000D9;
	Sun, 20 Dec 2026 10:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797763048;
	bh=/iynmD1uNPFzwaJPfmRuywJ29sLdNDFqnhDCWBJQYMI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n3yMaWmJeZLssB25rXezceTW0UlhTocGlmOc5ricFdY2YcVB43Wba8ue11xXQOXpE
	 oYLm+UdMG1F9MukE6EAEx1SkMvI+TRtW+SYIXi5hEa42i4inYxCes/6GsAhPAI3KCY
	 ofjY5DAftYAfy7QlXxfZsM5GcvlLHASdfyzOO3UUwF+H4lJravV/h4aFoZitNE94K8
	 kMuYMGuKaKqbussWnY9tD/6KcLStbLzPPOiY7lRVyhbuY/13O+/fJZ9T/bIFHAeh4w
	 damesbtBtzokK/b3Ija4rsnBkp8iLG9ltab4kfXQ47Va9MfOQiweiENIdYGRjcipcy
	 kCGoD8IdgSA+A==
Message-ID: <sashiko-outbox-280267@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 9/9] gpiolib: kunit: add tests for bank references
 and gpio_device_find_by_reference()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pufan Jin" <cyan2254650260@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261220101410.70485-10-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com>
 <20261220101410.70485-10-cyan2254650260@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 10:37:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpiolib: kunit: missing device_link_wait_removal() before
  swnode register
- [Low] gpiolib: kunit: leak args.fwnode if gdev cleanup action
  registration fails
--

commit 3610d2bf050e679ebb8acad2bc00284b060d74be
Author: Pufan Jin <cyan2254650260@gmail.com>

gpiolib: kunit: add tests for bank references and gpio_device_find_by_refer=
ence()

This commit adds KUnit test cases in drivers/gpio/gpiolib-kunit.c for
3-cell software-node bank references and gpio_device_find_by_reference().

> diff --git a/drivers/gpio/gpiolib-kunit.c b/drivers/gpio/gpiolib-kunit.c
> index 4ebfaeaaa6a12..fe40f8e8b4157 100644
> --- a/drivers/gpio/gpiolib-kunit.c
> +++ b/drivers/gpio/gpiolib-kunit.c

[ ... ]

> @@ -277,9 +280,140 @@ static void gpio_swnode_lookup_by_secondary(struct =
kunit *test)

[ ... ]

> +static void gpio_swnode_lookup_by_bank(struct kunit *test)
> +{
> +	struct property_entry properties[3] =3D { };
> +	struct platform_device_info pdevinfo;
> +	struct platform_device *cons;
> +	struct fwnode_handle *prov_fwnode;
> +	struct gpio_device *gdev0, *gdev1;
> +	struct gpio_desc *desc;
> +	int ret;
> +
> +	prov_fwnode =3D kunit_software_node_register(test, &gpio_test_provider_=
swnode);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, prov_fwnode);

[Severity: Medium]
Can kunit_software_node_register() fail with -EEXIST here due to an
asynchronous device link teardown from gpio_swnode_lookup_by_secondary()?

gpio_swnode_lookup_by_secondary() creates a managed device link referencing
the provider device.  During teardown, devlink_dev_release() queues
device_link_release_fn() on device_link_wq, so the provider's software node
is not removed until an SRCU grace period completes:

CPU0                              kworker (device_link_wq)
gpio_swnode_lookup_by_secondary()
  platform_device_unregister(...)
    devlink_dev_release()
      queue_work(..., &link->rm_work)
gpio_swnode_lookup_by_bank()
  kunit_software_node_register(...)
    software_node_register()
      software_node_to_swnode()   <-- returns -EEXIST
                                  device_link_release_fn()
                                    device_link_synchronize_removal()
                                    put_device(link->supplier)
                                      device_remove_software_node()

Because gpio_test_register_drivers() does not call
device_link_wait_removal() (unlike gpio_swnode_probe_order_test_init()),
this test can fail spuriously.  gpio_find_by_reference_init() has the
same omission for gpio_find_by_reference_swnode_bank().

[ ... ]

> @@ -995,12 +1129,354 @@ static struct kunit_suite gpio_lookup_tables_suit=
e =3D {

[ ... ]

> +static void gpio_find_by_reference_swnode(struct kunit *test)

[ ... ]

> +	gdev =3D gpio_device_find_by_reference(cons_fwnode, "reset-gpios",
> +					     &args, &offset, &lflags);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, gdev);
> +
> +	ret =3D kunit_add_action_or_reset(test, gpio_device_put_wrapper, gdev);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +	ret =3D kunit_add_action_or_reset(test, fwnode_handle_put_wrapper, args=
.fwnode);
> +	KUNIT_ASSERT_EQ(test, ret, 0);

[Severity: Low]
Does this leak the args.fwnode reference if the first
kunit_add_action_or_reset() call fails?

gpio_device_find_by_reference() transfers references to both gdev and
args.fwnode.  If registering gpio_device_put_wrapper fails,
KUNIT_ASSERT_EQ() aborts without releasing args.fwnode, leaving
gpio_test_provider_swnode pinned so later tests fail with -EEXIST.

Registering both cleanup actions before asserting on their return values
avoids the leak.  The same pattern appears in
gpio_find_by_reference_swnode_bank() and
gpio_find_by_reference_secondary_fwnode().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220101410.7048=
5-1-cyan2254650260@gmail.com?part=3D9
