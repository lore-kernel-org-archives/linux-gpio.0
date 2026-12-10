Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916585;
	b=0lSec+99feR5Us0CTstEN6WfseONWPVXBGe7lfDSOrCbQEEafLPEQiapzosgoSbOrZBY
	 IYYDohzVz+GwFamKGWHJrY6di6BPn1+fHrM/TbH7XxPzMHTaRrjG0eKKUsUTPyVkChFOF
	 w5egQB56KVZ90mSGLWNXEi363B8BoKu50RTIyn1fXstSoHUkM8NqF6rKKEBOv7bpkl5OS
	 vU67oQQtFCZ8qXCgh+dZ3MZ7FppYjd7Spjo2/JgO6ZsjsFejLYWudF3LN+DAdiVPC3Xr9
	 BMi4Jkp6K0aqrHkFdIAijzwbvvKE8Dyd7uc0eR1lv6xOVb2i2CLF+aIPXzmb18fgFuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wt+Hw5tMvHQwv0O8pLLMozDYJr3LWgfCcfuEckmGr4E=;
	b=TB2EbJwW0BnQtt/jsv3M3P2uBgzwI85u13Y3CAab0hTfHXiqTelqEUPxLvyp91N7abJ9
	 un81VIfbSN49OIJiLz/140Dmn+uKpTlK0mCksJBLoxB0FJ2buaUmfhf+3f+miKL7tOK99
	 QZAPqyr/kTI9mt3UnaQnziAaSLW/OxpcnXAFZIhYqKd80Z2VVZsZsxReK0rk+AWewFa0F
	 EpQuZd8jbQ5jJXf1s0mJx9mvz4/8sIZi5wRAp2IT0qb+Fsa+lSCZGn+WyX4zWAbYOrid6
	 awVliRo2BRHbXaM3sxhvH5N0y/iUwIOG4PbXyK0LdtQjY/5emjgP7uWfaCvtySqvUhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvx2GAOm;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00693606A338
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 15:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00693606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvx2GAOm
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so2122805e9.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 07:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916583; x=1797521383; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wt+Hw5tMvHQwv0O8pLLMozDYJr3LWgfCcfuEckmGr4E=;
        b=pvx2GAOmOsbtDEbdYUuVsA4bYecedSYcX28q5XR8+D3262csVQGjY5jSL7uaZINx6Y
         63mEO5YGDuh9yHG6Cw/oedbMYeIwRo46jiPwWZMmV3oIo0eLYc150RQlsdHGDG3YsSi3
         3D+Vs8PcpxvzCxRlD73gS9EkIwD4jpUNNrGu3VWzC8t2wCSzpt7nvUBdBPqJ09+J5BQ/
         1Micq56B4v6zSYhr4zeH21+YiRjJLAlB5a1i0a9pDjWHQSGE7KEkDtnnA+th+VeOslH+
         XTnWC1+1O3c0j760vsn0MBT58z6779YpRZnu70I6fWZyCIlV43LlpwBcRjQ1dYKd5JJg
         367Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916583; x=1797521383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wt+Hw5tMvHQwv0O8pLLMozDYJr3LWgfCcfuEckmGr4E=;
        b=kITzUZSP4oFkyH1YDfzWAsG5wz7iiVrzXacTu4hGzaRgEjPzbbzF8NKvURNYfSP/dU
         PJNKJbPWGdCGWIUxjClwNhvjPu4eMPLUKcfy5VcRePMDDmdZlCEa5e5zx5D00G/Sox5A
         hJGXxlvL70ivngB56bk2KEh7FJ4fYBwxlb5UBwHL/zAQqRmfwQgV0I5ntJQ7Ohq/+vyS
         Xe8hcRedDLxV4a2zW4dJMTijzaw45RRt2Oyv7+w38zOm1xBHrPkRJOze48lbUYG76UEV
         OJ+XR2BXlfaW6ZNd266HgMpKT0QTcEtB9knoVone/KD2V1ZwR7pENcFxgjdyHmRWZZCT
         Laaw==
X-Forwarded-Encrypted: i=1; AL+hErFepMRAuCu1eDu7lw6pLjbgQJprsidoLKtnGeTCgDZ8SE/Vz4ha9mCW5v3g/QPQy/HJ0BGDdGGwlW2+@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZEiRYxPzjh15Upi5SqSOJXGAydpNam77V576bOJSimNMO/yQJ
	DjvKW2x6I7mz+8i28ASuQy2fIgPfVL/OZU5H+BmvleoZloQzP41FZO2u
X-Gm-Gg: AZFdTZcNW4htRdH8LWQ8wwlFn7e3ZsECEL/et4/2F0TtOyqEbP4oufSEI3vE1SYbjIN
	am9jgjD6fbsZEbRcwanuFiDeoDWA1Id7X32TIW9qCe3zxrkesyGWhFbkrXU6XXomnBDln/CQNZw
	0c6dVnL30js0a9PNkjbpqYALg6/DBdo/ocKI6kIzO37h5/OreZ39d2iqlLH/Got/JdSBELDjQUQ
	u5wVQFcxuw9LVvFrmhkzNc9tqHsunivlpdZo6JLYxn9VANk4cY6WUy7DMFaGM5qBVurPMq3K2lk
	UOf4NfpBGltaSkHgI0HCQwjXVpl0+P6D4cCC1N9BhnaOZrTqQlgUnynfu2h558fyt8RypfGwaCJ
	pbuLle49Q53/sfeKjVxZcE2AAl2RiA7fXdUyRuScFnxHXdBRNGyrZkh2b4uugu0NdQ5Z1IA9bX8
	k+v5kowaqudMEXMhQHzLDljfeAg05wqHJmQCqQlFkV3xUYEsiNpwMINwMnNKc2iAaboYsxiR4Ol
	cQcYlIz6LpngmJJH5JVNistD9KYWCVx0VKZX9AUs45plDxe+oJbdgmU+PVxZiQOLYcetC4NFsPu
	6otYXqumHKOZyVtuEmxixJCUONuovz3e9utcaYQCZNswBVpqvL6KYToBAgI3ORKbAcG9oQTwnoQ
	=
X-Received: by 2002:a05:600c:a085:b0:4bc:2675:3733 with SMTP id 5b1f17b1804b1-4bc2675379amr2435685e9.15.1796916583228;
        Thu, 10 Dec 2026 07:29:43 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm53997405e9.3.2026.12.10.07.29.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:42 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v5 1/3] pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs
Date: Thu, 10 Dec 2026 15:29:24 +0000
Message-ID: <20261210152926.355111-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210152926.355111-1-pmazzini@gmail.com>
References: <20261210152926.355111-1-pmazzini@gmail.com>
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

prepare_function_table() starts counting the IRQ banks at bank 0, so
on SoCs without PortA the first IRQ bank gets number 1. On the A523
and A733 this numbers PB to PK as 1 to 10, and PK is written past the
end of irq_array. Start counting at -1 instead, so that the IRQ banks
match the interrupts in the DT.

irq_bank_map then maps them to the hardware, and both SoCs need one
for different reasons. The A523 does not implement PortA, but has IRQ
registers for it, which its map skips. The A733 uses the NCAT3 layout,
where the IRQ registers are part of the GPIO bank registers, so its
map gives the GPIO bank. Apply the map to that layout too, which so
far ignored it.

Fixes: f5e2cd34b12f ("pinctrl: sunxi: allow reading mux values from DT")
Fixes: 3fa025dfe1e7 ("pinctrl: sunxi: support A733 generation MMIO register layout")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Tested-by: Norman Herms <dockseed@proton.me> # Radxa Cubie A7S (A733)
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Tested-by: Alastair D'Silva <alastair@d-silva.org> # OrangePi 4 Pro
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
Tested-by: Andre Przywara <andre.przywara@arm.com>
---
 drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c    | 4 ++--
 drivers/pinctrl/sunxi/pinctrl-sunxi.h       | 6 ++++--
 4 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
index 001bd42afa3e..9ebe0136d736 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
@@ -17,7 +17,11 @@ static const u8 a523_nr_bank_pins[SUNXI_PINCTRL_MAX_BANKS] =
 /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
 	{  0, 15, 17, 24, 16,  7, 15, 20, 17, 28, 24 };
 
-static const unsigned int a523_irq_bank_map[] = { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9 };
+/*
+ * The A523 does not implement PortA, but has IRQ registers for it, so
+ * the map has to skip them.
+ */
+static const unsigned int a523_irq_bank_map[] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
 
 static const u8 a523_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =
 /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c b/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
index c66f57385075..50faeb14f526 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
@@ -21,8 +21,12 @@ static const u8 a733_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =
 /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
 	{  0, 14, 14, 14, 14, 14, 14, 14, 14, 14, 14};
 
+/* Maps from the interrupts in the DT to the GPIO banks. */
+static const unsigned int a733_irq_bank_map[] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
+
 static struct sunxi_pinctrl_desc a733_pinctrl_data = {
-	.irq_banks = 10,
+	.irq_banks = ARRAY_SIZE(a733_irq_bank_map),
+	.irq_bank_map = a733_irq_bank_map,
 	.io_bias_cfg_variant = BIAS_VOLTAGE_PIO_POW_AUTO,
 };
 
diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c b/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
index aeaf5534cf80..ea90eb28d9e7 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
@@ -208,8 +208,8 @@ static int prepare_function_table(struct device *dev, struct device_node *pnode,
 	 * Assign the function's memory and fill in GPIOs, IRQ and a sentinel.
 	 * The extra functions will be filled in later.
 	 */
-	irq_bank = 0;
-	last_bank = 0;
+	irq_bank = -1;
+	last_bank = -1;
 	for (i = 0; i < npins; i++) {
 		struct sunxi_desc_pin *pin = &pins[i];
 		int bank = (pin->pin.number - pin_base) / PINS_PER_BANK;
diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.h b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
index 1ccdc2545314..0ae82bc3a4d6 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.h
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
@@ -261,12 +261,14 @@ static inline u32 sunxi_irq_hw_bank_num(const struct sunxi_pinctrl_desc *desc,
 
 static inline u32 sunxi_irq_base_reg(const struct sunxi_pinctrl *pctl, u16 bank)
 {
+	u32 hw_bank = sunxi_irq_hw_bank_num(pctl->desc, bank);
+
 	if (pctl->flags & SUNXI_PINCTRL_NCAT3_REG_LAYOUT)
-		return pctl->bank_offset + bank * pctl->bank_mem_size +
+		return pctl->bank_offset + hw_bank * pctl->bank_mem_size +
 		       A733_IRQ_REGS_OFFSET;
 
 	return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
-	       sunxi_irq_hw_bank_num(pctl->desc, bank) * IRQ_MEM_SIZE;
+	       hw_bank * IRQ_MEM_SIZE;
 }
 
 static inline u32 sunxi_irq_cfg_reg(const struct sunxi_pinctrl *pctl,
-- 
2.53.1

