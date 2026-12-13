Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188813;
	b=RXa66Goeq4OmJTLI6vDUmb730NPCS9a4uZyHhvcmQiqrqxk2ttwbJIR0jXGDdv3x44rI
	 Jneu3UUjReu+LlAGsGR2JjuWSaXa987EMD6Peujh+xpu1AIhjhDJ9+Dit4CsdR7G3vjX+
	 tLyAlESjx9cCtdZPRIgjSi2Y9V8cpppV10yy9mgEkcPZnC+NQ6o+NVTk2ei0yK0csCgMP
	 dSkJR9AbDuWJga8qqBc/Gj3pYhxn4BBycB7ukVCJ9c3xUAdbewUvZxhuyjOZ0uHF1aFke
	 SbyDWb6gjaMF3JgX+Pt9qNwyu6lyuTqZk5IiArRGpJQUV1JmelypIic/jfcbwmgDiQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188813;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/KD7+aFrdfdIgUf48V1gxCh0RrWjWSWAw0wWJ7x8QpI=;
	b=x8Erj1nFsEtdyN6X/9qZlXwMKxl+B7CQCNR+HD2BYJ5PvC/oiqLaNTYHxUiWA2A00+64
	 zdQ4/S6Y186abWO6HS0vQDm94Vun9kUBKNC6wIl7CbudmH1gHeP03YKfMHud69ufJ57ax
	 jkNZS1WsEu47p6zJ7GBUIgetCns2xPb4oF571zxtVf4frm3Ch0amM/1nst2QXHZzBmoof
	 HEqjkaHz9DbyBmGSdpQFWNoIx8vyMd2uibXwUGVAEyXm8ZLs2yox3z8F6R6Zf4G/ZH4c7
	 YHOpTLelWsp7gOUTUBLT8ZEGOX72t19eUEU5h8ouodg7/6ZMdA2SNaXJ8lR3S4t875w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yq1JMHxh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2256606A31D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 19:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yq1JMHxh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D58F1F00936;
	Sun, 13 Dec 2026 19:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797188812;
	bh=/KD7+aFrdfdIgUf48V1gxCh0RrWjWSWAw0wWJ7x8QpI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yq1JMHxhlioyvCHXt3m6bY9HzCl8DoSIzMrNhKA55NjCEQw62Eis/Qy6pux0frY9N
	 /0YgkGyg9GJbKGnJY8tQqkgtHD3L0kx6aL0jG3U6QkFUQ3tnvqnOw/CK/8hJ9m7cmC
	 m/hDqbES3J5Qm36fy73PLI0c3tLFD0bHzG1jaJzB3wUis4YIp1NFSBeCY+sZl5Kb8J
	 0UzUyRjwGdA1JWV6zrlFOxa7OJnk/Dqmsm3imbccUOQTns1V3onLYk5s79eNj2XlGI
	 tAQnxdoLfIwkrP9DPWGb5BQOPupTz2EudKR+4LzqlFsmiNeHZtjB1oVY6UApBIzGc3
	 XUYD37tJl8GUw==
Message-ID: <sashiko-outbox-267162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/6] gpiolib: kunit: add tests for
 gpio_device_find_by_reference()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pufan Jin" <cyan2254650260@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261213185656.204894-7-cyan2254650260@gmail.com>
References: <20261213185656.204894-1-cyan2254650260@gmail.com>
 <20261213185656.204894-7-cyan2254650260@gmail.com>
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
Date: Sun, 13 Dec 2026 19:06:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpiolib: kunit: missing device_link_wait_removal() before
  swnode register
- [Low] gpiolib: kunit: leak args.fwnode if gdev action registration
  fails
--

commit 07b19ad11891afbb407d76d61ecc19724d7a23eb
Author: Pufan Jin <cyan2254650260@gmail.com>

gpiolib: kunit: add tests for gpio_device_find_by_reference()

This commit adds KUnit test cases in drivers/gpio/gpiolib-kunit.c covering
gpio_device_find_by_reference() and parent gpio_device preference during
software-node GPIO lookup.

> diff --git a/drivers/gpio/gpiolib-kunit.c b/drivers/gpio/gpiolib-kunit.c
> index 4ebfaeaaa6a12..9e0041713959c 100644
> --- a/drivers/gpio/gpiolib-kunit.c
> +++ b/drivers/gpio/gpiolib-kunit.c

[ ... ]

> @@ -277,9 +280,88 @@ static void gpio_swnode_lookup_by_secondary(struct k=
unit *test)
>  	KUNIT_ASSERT_TRUE(test, pdata->gpio_ok);
>  }
> =20
> +static void gpio_swnode_lookup_prefer_parent(struct kunit *test)
> +{
> +	struct property_entry properties[2] =3D { };
> +	struct platform_device_info pdevinfo;
> +	struct platform_device *child;
> +	struct fwnode_handle *prov_fwnode;
> +	struct gpio_device *gdev0, *gdev1;
> +	struct gpio_chip *gc0, *gc1;
> +	struct gpio_desc *desc;
> +	int ret;
> +
> +	prov_fwnode =3D kunit_software_node_register(test, &gpio_test_provider_=
swnode);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, prov_fwnode);

[Severity: Medium]
Can this kunit_software_node_register() call race with asynchronous device
link teardown from the preceding test and fail with -EEXIST?

gpio_swnode_lookup_by_secondary() runs immediately before this test in
gpio_swnode_lookup_tests[] and creates a managed device link to the provider
device backing gpio_test_provider_swnode.  When that test unregisters its
devices, devlink_dev_release() defers dropping the supplier reference to
device_link_wq across an SRCU grace period:

kunit                                  device_link_wq
gpio_swnode_lookup_by_secondary()
  platform_device_unregister()
    devlink_dev_release()
      queue_work(device_link_wq)
gpio_swnode_lookup_prefer_parent()
  kunit_software_node_register()
    software_node_register()
      return -EEXIST  <-- test fails
                                       device_link_release_fn()
                                         device_link_synchronize_removal()
                                         put_device(link->supplier)
                                           device_remove_software_node()

Unlike gpio_swnode_probe_order_test_init(), gpio_swnode_lookup_test_suite
does not flush device_link_wq between test cases.  Calling
device_link_wait_removal() before registering gpio_test_provider_swnode
would prevent spurious -EEXIST test failures.

[ ... ]

> +static void gpio_find_by_reference_swnode(struct kunit *test)
> +{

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

gpio_device_find_by_reference() returns references on both gdev and
args.fwnode, so aborting on the first KUNIT_ASSERT_EQ() leaves
gpio_test_provider_swnode pinned and causes later software_node_register()
calls to fail with -EEXIST.  gpio_find_by_reference_secondary_fwnode() has
the same pattern; registering both cleanup actions before asserting avoids
the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213185656.2048=
94-1-cyan2254650260@gmail.com?part=3D6
