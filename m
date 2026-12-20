Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797789405;
	b=omoMiRpDvJj0Lp8M7YUx8I/N/QLR+UDr1AG7FKORQwXA0W6MCB9dJGgkwkRpFxlBJfbM
	 BO4lLfM2FbpBK1Nyzk+AI4WYcTKgRrwsYFARB3K0xP7s76ecmSYXdzoyJ/XNARgP8hvPr
	 qT2tJ2trt057ytNa/4vtlTGfCPvxwZzFjUvchQc8VEEfYAwqWYKxZcmclO0TD8MMK0m4w
	 xLlNlzmevVV2rMYyBsbiVyf3npkGszrkD/uwkbOKPQQjqThnbLkOrS71yaQUHC6WFA7sf
	 SOzjsENZmmDrR+Yj+RdQ2wB3P9oJ4xhAV3XprFqSKLNcbO1iADWPwMdvdYcaq19b8KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797789405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DUvi9pN8kIdxGta2fmXiWtsqw/ZeDYJ0ZmO7fDR8lwE=;
	b=qphco+PkqB1d870HwK8RjASLuFkJsiyBZXQ7a8ttElIYHmnJFhx3G7OCNCxUxgzLZXFG
	 tfdObM6sg7qenU4zm+zHk5u9oCrkM64IrS4fUNo914f23EpUEDGfAHyvtTfOMaHUfiP4z
	 qZHxOGQUiIvGpJ7PgqUkG1brhJ6k3LGnjZlSIf9NglCUkjH5TGmLxfN6JvNhXlF9gsBMh
	 43uK10pa8DpDxgmuGqbnsgsvFmkKU2wWOfNXK1getB03SmyU3NqTrYD6B6z174OhqiBRo
	 Bc2+diXyPmQV/47fbV8mZFyUYNmQ+4hOrqcR96DAvbU3G2fJDXaoiSvgvHq5HK5A9eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKLCqXSM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC6AA606A31A
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 17:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKLCqXSM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF9D91F000D9;
	Sun, 20 Dec 2026 17:56:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797789405;
	bh=DUvi9pN8kIdxGta2fmXiWtsqw/ZeDYJ0ZmO7fDR8lwE=;
	h=From:To:Cc:Subject:Date;
	b=cKLCqXSMLTv6qI8EG2em8G29wMO8iYTRCWkn4NkvTe6ncrENFQ6F7wwaQkn2tykPA
	 pO9sGXZhoxVhWyKnZljC3TIApRJvoxQpAtTdNRZ55Hnw9fZInEilc/ao+9eHxxj8kJ
	 BD7rb1mHNXQvl+VdA+cpigaZkpenvV3eP6pXNqjqGXMvwz6bJWTdyZz9GMJ0hew+2v
	 Zv1/l85LgKd4UY15lEZX3T4Oij9DpvQn2CA9n4GZHlp8K1AiHySlgE0nHKo3CXSHAM
	 F249IYJSrtXT5wcisJBXj9BNZqrXdHt1i1Fc1w+iQPQqDxHuId0w1kbBtpiXPq10j7
	 jXOH0FbWFFFug==
From: Sasha Levin <sashal@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Asmaa Mnebhi <asmaa@nvidia.com>,
	linux-gpio@vger.kernel.org
Subject: [PATCH 1/2] gpio: mlxbf2: Set the output level in direction_output()
Date: Sun, 20 Dec 2026 12:56:42 -0500
Message-ID: <20261220175643.3719736-1-sashal@kernel.org>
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

Requesting a BlueField-2 GPIO as an output with an initial level, for
example with gpioset, a GPIOD_OUT_HIGH lookup, a hog or a sysfs "high"
write, leaves the pin at the level the output latch already holds, and an
emulated open-drain line can be driven high instead of low. The driver's
direction_output() replaces the gpio-mmio callback that wrote the value and
only switches the pad to full drive.

Write the value to the output latch before switching the pad mode.

Found while reviewing a fix for a report from slockdep.

Fixes: bc0ae0e737f5 ("gpio: add driver for Mellanox BlueField 2 GPIO controller")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Based on gpio/for-current; also applies to mainline and linux-next.
Applies with or without the pending "gpio: mlxbf2: Do not take a mutex in the direction callbacks".

 drivers/gpio/gpio-mlxbf2.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpio-mlxbf2.c b/drivers/gpio/gpio-mlxbf2.c
index ed724d544c03d..65576bdebd666 100644
--- a/drivers/gpio/gpio-mlxbf2.c
+++ b/drivers/gpio/gpio-mlxbf2.c
@@ -234,6 +234,7 @@ static int mlxbf2_gpio_direction_output(struct gpio_chip *chip,
 	if (ret < 0)
 		return ret;
 
+	gpio_generic_chip_set(&gs->chip, offset, value);
 	writel(BIT(offset), gs->gpio_io + YU_GPIO_MODE1_CLEAR);
 	writel(BIT(offset), gs->gpio_io + YU_GPIO_MODE0_SET);
 

base-commit: 27791b886049fc664dc2cb1cd517807f0895450b
-- 
2.53.0

