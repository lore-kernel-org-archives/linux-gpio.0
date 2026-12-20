Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797789406;
	b=sAO59Owj7doy9gCp9leCiMtXxv4udamdB0VO/QdtRe6PVXYmf1oLyr3tu1OnuJNddnvV
	 q1xHdR6hbNH37/vRntwM92Scu2O2Rfh7SSxgjhFrw10vxlRPdwLF7/nWQnoVqhGrb+eiX
	 tCxM+Lx88qzLnYA5EGujDVRbB9LLtj/xUDxDUcHzQTaEHIxxLu4AJjQH93+a0kzEuSpa2
	 21zGYT6p6brmb65hd+tu/qe4MAUMmsWcCBNjqmCvPBPqpbFfo2GjdvC4Z1FS/8I5ehuMz
	 IUTCoop+qTcr1JU8Ds3o/3Ff7ev4nDa62Ymw8nUiOF75CNFvYRB29mFWkvkwt6wn9aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797789406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=J3Ph7A2odR0LOnNRMqhHlgmlOAxTJ6AO5RZ97BEciRk=;
	b=21M3SEMUKGSDoD/6iZJR35D9U5Jnh/3G/Koxdr3xENRR3WxMLJDEf5K9IIiJCggnbf3v
	 j33N1eDiT3ZZuM7+lU/owX+jHK1hS/1lO412UVlFIf5PLViCUMr3OS7ds0h/5MSw15U5r
	 MEFqiUCWpP00tv4ztcmh2vgT6LFlbTwjGJ+MJfCXnfLseaPwZuRHfglk9wivLWytaVQ/M
	 cB8idmMRPM9S1mT5j6hr2kip1o2ri8TlqRImcmz8Fx1eE1aw8xBxnQw/JzLMpaLO7iQbw
	 f9a7AvAXg7M0jvBv0OCbJTDHDwdb/SzpMJb2uN5vmD9nX9Izr1tzm0vCEDQqBoCIarQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ek+Fr+i3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFA6606A31A
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 17:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ek+Fr+i3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5C031F000DB;
	Sun, 20 Dec 2026 17:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797789406;
	bh=J3Ph7A2odR0LOnNRMqhHlgmlOAxTJ6AO5RZ97BEciRk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ek+Fr+i36AFpnzfBUyl9CFIZn1xT+ypSehuFzLMXEBrGDlm6c8CrkBrmrXc18RsOs
	 H+wNhrO58saWj8sEg2wnxvKE2pUiJRyUwMpd4Ad/FTtW5bCJYqu7n6H6Ie7BpSD+FQ
	 47gb+llZGDSYNxDB6xwZA7tJyRoNvOKty4PubsVDD4YcTqsk90esOqJTWWZdnc7iQH
	 eGyYbzZ83DOQdVG6OrLaRuVL8KdPm9THTPgYbZgqIuKq1Uy8pzvTzDG+EdTRrn1d8w
	 /W+uCzlkWwjMzEFdSOAYVUH72fVtrAOQ/b1NDX1rCA6cW+7BO0REUikPI3CUlINx17
	 EmiOZM+REQnYg==
From: Sasha Levin <sashal@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Asmaa Mnebhi <asmaa@nvidia.com>,
	linux-gpio@vger.kernel.org
Subject: [PATCH 2/2] gpio: mlxbf2: Keep the arm_gpio_lock mapping while any block uses it
Date: Sun, 20 Dec 2026 12:56:43 -0500
Message-ID: <20261220175643.3719736-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220175643.3719736-1-sashal@kernel.org>
References: <20261220175643.3719736-1-sashal@kernel.org>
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

Unbinding the BlueField-2 GPIO block that mapped the shared arm_gpio_lock
register first, or a probe failure of that block after the mapping (for
example -EPROBE_DEFER from its interrupt lookup), makes every later
direction change on a bound block access a stale address:

  BUG: unable to handle page fault for address: ffa0000000043088
  #PF: supervisor read access in kernel mode
  #PF: error_code(0x0000) - not-present page
  RIP: 0010:mlxbf2_gpio_direction_output+0x3f/0xf0
  Call Trace:
   gpiod_direction_output_raw_commit+0x274/0x930
   gpiod_direction_output_nonotify+0x153/0x2d0
   gpiod_direction_output+0x31/0xe0

The register is requested and mapped with that block's devres, but its
address is kept in the static yu_arm_gpio_lock_param.io that every block
uses and that is never cleared.

Request and map it without devres, count its users under the existing
mutex, and drop each block's count from a devm action registered before
the gpiochip, so that the last user unmaps it and clears the pointer.

Found while reviewing a fix for a report from slockdep.

Fixes: bc0ae0e737f5 ("gpio: add driver for Mellanox BlueField 2 GPIO controller")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mlxbf2.c | 30 ++++++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-mlxbf2.c b/drivers/gpio/gpio-mlxbf2.c
index 65576bdebd666..704ad14e3ec44 100644
--- a/drivers/gpio/gpio-mlxbf2.c
+++ b/drivers/gpio/gpio-mlxbf2.c
@@ -80,6 +80,7 @@ struct mlxbf2_gpio_param {
 	void __iomem *io;
 	struct resource *res;
 	struct mutex *lock;
+	unsigned int users;
 };
 
 static struct resource yu_arm_gpio_lock_res =
@@ -92,6 +93,20 @@ static struct mlxbf2_gpio_param yu_arm_gpio_lock_param = {
 	.lock = &yu_arm_gpio_lock_mutex,
 };
 
+static void mlxbf2_gpio_put_lock_res(void *data)
+{
+	struct resource *res = yu_arm_gpio_lock_param.res;
+
+	guard(mutex)(yu_arm_gpio_lock_param.lock);
+
+	if (--yu_arm_gpio_lock_param.users)
+		return;
+
+	iounmap(yu_arm_gpio_lock_param.io);
+	yu_arm_gpio_lock_param.io = NULL;
+	release_mem_region(res->start, resource_size(res));
+}
+
 /* Request memory region and map yu_arm_gpio_lock resource */
 static int mlxbf2_gpio_get_lock_res(struct platform_device *pdev)
 {
@@ -109,19 +124,26 @@ static int mlxbf2_gpio_get_lock_res(struct platform_device *pdev)
 	res = yu_arm_gpio_lock_param.res;
 	size = resource_size(res);
 
-	if (!devm_request_mem_region(dev, res->start, size, res->name)) {
+	if (!request_mem_region(res->start, size, res->name)) {
 		ret = -EFAULT;
 		goto exit;
 	}
 
-	yu_arm_gpio_lock_param.io = devm_ioremap(dev, res->start, size);
-	if (!yu_arm_gpio_lock_param.io)
+	yu_arm_gpio_lock_param.io = ioremap(res->start, size);
+	if (!yu_arm_gpio_lock_param.io) {
+		release_mem_region(res->start, size);
 		ret = -ENOMEM;
+	}
 
 exit:
+	if (!ret)
+		yu_arm_gpio_lock_param.users++;
 	mutex_unlock(yu_arm_gpio_lock_param.lock);
 
-	return ret;
+	if (ret)
+		return ret;
+
+	return devm_add_action_or_reset(dev, mlxbf2_gpio_put_lock_res, NULL);
 }
 
 /*
-- 
2.53.0

