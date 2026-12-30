Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654604;
	b=HlN+qYIjBYHTi1FZv5cuzLbMZ3F34TYBG8++V0pXHI6DQqOycss9t0EglBwza1kiFZdK
	 QuB1i6csVy3Y0j6/zmKhEMxTr67+DZT6DviGuZ7t60/MjvntDMPajA2jWT4YWwnXe62jt
	 xP4smsKsQLqFpmoT4mNRVs3IzDIjGOqMC3lP4nhEKmsUxIOC+VL5d1cFZU33pXgQLo4Yy
	 OAWtN0FajgGGlEtw1kfZQ2W3uS66eZBt5wt0JHi51JXSHE1/yKCHmjAm/XV1QJBfv8L5Y
	 5PPRxq87afp/Y9YmNAmeoQgNGGej94veFkicesB/5KEt+Vr1UqzRt75GT802W0yMZ6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654604;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1RMhUcEy3kEYWRmgsyBk4/5Wt2dw/GNkRH1/0y2Dm9o=;
	b=g5J3Pc2kfb8Fg6OKTQHi7Q5TMELsInLXQ31MekAdB7VycqrIOkFnGu88t5eBQufKFD0h
	 UV2rs67jkKIo1QamRUs2LUBzAF0iiiDcprUcxyyCbGlVIPlBy3h3AW0NYzKTtM703z2w3
	 ZBg2vEWG8+9jeSE4Iw5FeQiFPNvkio1oie2uueTBO2v7KhN/7sR0FZPHzdOom08wfcT6/
	 Hw6ItjENmnVW2xSWtNYnvIcmcT9gBMn5GrJxYoL6C+iBtTp8GBrlX0gxjzEVbVhLnal+t
	 K6UwphMikzAZey/i4bF1ts+HEbn9sbwo1e1Yo2Sz3E3aSa1ciM4Kxb8Pe16/A/Lq//w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=+iJOvP9d;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=FgrSJe5a;
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3257C606A683;
	Wed, 30 Dec 2026 18:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3257C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=+iJOvP9d;
	dkim=pass (2048-bit key) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=FgrSJe5a
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798654592; bh=1RMhUcEy3kEYWRmgsyBk4/5
	Wt2dw/GNkRH1/0y2Dm9o=; b=+iJOvP9dXfITrf2viMOU/PwUPFLnXSUeNCrKMi3Dada8iMKs2B
	3WBB5K//5/sSk7PvZQJvWJfelsHeQfXT9XCA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798654592; bh=1RMhUcEy3kEYWRmgsyBk4/5
	Wt2dw/GNkRH1/0y2Dm9o=; b=FgrSJe5aBGxB8CAzm63N79n4iuVwUvyopWasYQKTtvVxNZH5xW
	O3oz142OCN78i+s6nTOtU6llUnNW8RawOURNsPp8B1KuWT3eiLAmDxlW32+Hs5PvCn2HZYtdB6S
	cAh1kwbRJnO2qH/c+HIgb6oHm3gkAgrNtcx5FE/qC01PKnRPI32TSvM1jA8s+s8CRD1QyJueGMw
	JnRvVch4l8tWBSh0+R9MrIC/dVkPbOUaeOFLOG/048fC/SHMjrMa6szmxh08Z+UFszKUeFNgRnp
	3r2Je/btoLj+I5R1EYZH0rAvQWLQprCj+dX+vIAge0av2w1RkZpxum7eg0UMgT+ntRw==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 1/7] regulator: adp5055: Fix double put of the enable GPIOs
Date: Thu, 31 Dec 2026 03:16:05 +0900
Message-ID: <20261230181612.669-2-raum.jeong@ucgroup.io>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230181612.669-1-raum.jeong@ucgroup.io>
References: <20261230181612.669-1-raum.jeong@ucgroup.io>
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

adp5055_of_parse_cb() gets the enable GPIO of an output with
devm_fwnode_gpiod_get() and hands it to the regulator core in
config->ena_gpiod. The core takes over the descriptor and puts it when
the output is unregistered, and devres then puts it a second time. Each
unbind drops one reference too many on the GPIO device for every output
that has enable-gpios.

With the GPIOs on a gpio-sim chip, KASAN reports the freed device after
a few unbind/bind cycles:

  BUG: KASAN: slab-use-after-free in gpiod_free_commit+0xa6/0x2c0
  refcount_t: underflow; use-after-free.

Get the GPIO without devm, as the other drivers that set ena_gpiod from
their of_parse_cb do.

Reproduced and tested on User Mode Linux with an emulated ADP5055, not
on hardware.

Fixes: 147b2a96f24e ("regulator: adp5055: Add driver for adp5055")
Signed-off-by: Bongjin Jeong <raum.jeong@ucgroup.io>
---

Notes:
    Changes in v2:
    - No code change.
    - The review of v1 asked whether fwnode_gpiod_get_index(), which has no
      consumer device, fails for an enable line that is shared under
      CONFIG_GPIO_SHARED. It does in v7.4, where
      gpio_shared_add_proxy_lookup() returns -EOPNOTSUPP without a device.
      It does not in this tree: since commit 23cfadf96e14 ("gpio: shared:
      convert to using software nodes for GPIO shared proxy lookup") the
      proxy is found from the firmware node alone. Tested on User Mode
      Linux with CONFIG_GPIO_SHARED and two outputs on one enable line:
      both outputs get their proxy, before and after this patch. A backport
      to v7.4 or older would need that commit for a shared enable line.

 drivers/regulator/adp5055-regulator.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/regulator/adp5055-regulator.c b/drivers/regulator/adp5055-regulator.c
index cb7314d57..2f3036255 100644
--- a/drivers/regulator/adp5055-regulator.c
+++ b/drivers/regulator/adp5055-regulator.c
@@ -205,9 +205,14 @@ static int adp5055_of_parse_cb(struct device_node *np,
 	id = desc->id;
 
 	if (of_property_read_bool(np, "enable-gpios")) {
-		adp5055->en_gpiod[id] = devm_fwnode_gpiod_get(config->dev,
-						of_fwnode_handle(np), "enable",
-						GPIOD_OUT_LOW, "enable");
+		/*
+		 * Do not use devm_* here: the regulator core takes over the
+		 * lifecycle management of the GPIO descriptor.
+		 */
+		adp5055->en_gpiod[id] = fwnode_gpiod_get_index(of_fwnode_handle(np),
+							       "enable", 0,
+							       GPIOD_OUT_LOW,
+							       "enable");
 		if (IS_ERR(adp5055->en_gpiod[id]))
 			return dev_err_probe(config->dev, PTR_ERR(adp5055->en_gpiod[id]),
 					"Failed to get enable GPIO\n");
-- 
2.43.0

