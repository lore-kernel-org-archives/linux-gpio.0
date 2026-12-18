Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598862;
	b=iR0Lv3xVBSxSnj/gmDQ0kGFlX/AV+M/cNOdk+VCk76PARCFhycUUFy03RSzhsVhy14vH
	 Y+5DtqvN5vFJGvdfEdTBa8HLqicMIamTGUMQNgMtnX7yAINk0HD89JKwpfoE9YNQhVzX+
	 sLKNIADyHv7lJC2aTlxbsqnPgQSNwlZqbiHdvogfnv3DiUpPEQSf1hRrsPDIrGSjsNAB3
	 yerv/DDHH8DKZAq733t0UMaHbtPchNe2Ze4mFYOp9eQwfbnZmaLkSCSepATW/tYrvzEwX
	 E0HBwOkkC16265W2RkvY2Ss3W1e/1JRWayV2M8BnQIsyYQ7PliGpzNnQAs3bg5YSc/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598862;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lTm7VRILVlTLuVVjkfgcN3xjxQD9yVNI/V58Zw0C/Ow=;
	b=b6Zj1uxI5VFN0Ux1n07Q7o708ZPgsvAgfj2u/RQXV+FQUU8RhTT5CFyzyusSBggO3Z2Q
	 Ba7MV+AH4eGr599krdH8ADS7+GOPeqC2AkOySe5xJX+Lwl6vzC7GWndHRN/1ixG3G3RlP
	 NGftQgGUWob5G38/wNORXSzuh7d01npFniOdAIa3o6IM5A/QU6aF6fJ0BTrXUW8VV3Ptu
	 LkYUwkdG5F3PeymXYgDdM5/dfxdiNQItv3ICbd0Fy219CHwaKAgQtBCIatcBO8hG02KJa
	 9qmf07ikxClGZrrnKXJVKkIEDb6btWuzuVGnb4PDkQIliL1g8YjzU76Bw2/QsdbluGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkRM+w+3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6C6606A6BC
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 13:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkRM+w+3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA8E51F000DB;
	Fri, 18 Dec 2026 13:01:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598862;
	bh=lTm7VRILVlTLuVVjkfgcN3xjxQD9yVNI/V58Zw0C/Ow=;
	h=From:To:Cc:Subject:Date;
	b=hkRM+w+3tPrrfEQq2EJi0+GZEbT9+Hkgvdl6N4XtbK1KP3e+saNkFCQsj2Yc78uf7
	 XUMhqeST42eAoN0chYBJFtsKKDMYKNtgCs5QNcV4T1ypF1d0oQ6jc3UgRKg91Nm0N8
	 VJArHdb6eEc/n3jAxQ+uorL1rCsqdVPLQ0+J/vhG8m2ry3ChbnZHYelGuYS50g1zc0
	 YqexMZnGtenCUsM4lwhHsv+o9Kutm1bZNp/4XGGOe0v+cRwX4cXe2wEGA+FdNIji93
	 SPxJ/dDIpdPxS5oVVk4oXNBLQ+YijzT0eSaryzSoYkDVqOAcHi2Qyti3lbL9hwesZ8
	 I7nEpRgwEUVkQ==
From: Sasha Levin <sashal@kernel.org>
To: Thomas Richard <thomas.richard@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2] gpio: cgbc: mark the chip as sleeping
Date: Fri, 18 Dec 2026 08:01:00 -0500
Message-ID: <20261218130100.2898787-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

cgbc_gpio_get(), cgbc_gpio_set() and the direction callbacks of
gpio-cgbc take a mutex and send a command to the board controller with
cgbc_command(), which takes another mutex. The chip does not set
can_sleep, so gpiolib treats it as safe to use in atomic context.

Set can_sleep so gpiolib knows the chip sleeps.

Found while looking for other instances of a report from slockdep.

Fixes: 4342bf63b64b ("gpio: Congatec Board Controller gpio driver")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
v2: shorter commit message, no code change.
v1: https://lore.kernel.org/all/20261218011016.1669155-1-sashal@kernel.org/

 drivers/gpio/gpio-cgbc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpio-cgbc.c b/drivers/gpio/gpio-cgbc.c
index 488dc8212a822..1a2263bff0d73 100644
--- a/drivers/gpio/gpio-cgbc.c
+++ b/drivers/gpio/gpio-cgbc.c
@@ -167,6 +167,7 @@ static int cgbc_gpio_probe(struct platform_device *pdev)
 	chip->owner = THIS_MODULE;
 	chip->parent = dev;
 	chip->base = -1;
+	chip->can_sleep = true;
 	chip->direction_input = cgbc_gpio_direction_input;
 	chip->direction_output = cgbc_gpio_direction_output;
 	chip->get_direction = cgbc_gpio_get_direction;
-- 
2.53.0

