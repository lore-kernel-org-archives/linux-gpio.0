Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897368;
	b=BKsWFq6hI+Zact/mnVApGjCs2rN14a8bpU/Fm23PW4BTEvwB42DBSgjgago18F1vLOYI
	 Bf1sTo8EDW3YgY1Sj2FtNbO1ejgGn4Oq8hjLCxHWdIvEzFfJl4Dw4AOtcR2VIFrheUjL4
	 l9IR5Q42PjM3eVfINJchzIgOvof3LCvPaQSzyrLhy82myi2Q1PGMgj2iUjxTo9DVpsN5M
	 +4uoY3T6qg5whAvCIJJFiQMpgRv8nTcLhXMVGOo2DLNFmv61rhakp94C86xq969pXsmEw
	 PqhCnYNfSV9LJgb3FxksgP2g1yWVSY9xoBhT1Yk3LfaobD6If1DcNTKDHNVv5JiaS4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jCejdIvNFpiUkhn3jOS64UJQnE7lMqmYB2Z21Frbm3Q=;
	b=Z0EVXMCuVtBW6N6zWS9GmD2xz5M9X8jgoVzeEdNkmSOv/OgJJuDQDXUfZ52l51UHxFa+
	 eMOBryUQHc87eim8Bc4JnlW9MkDmFWCJ2wbhFpcWMYBOUdUhdafmn5VM3Hv8Ib/8qqxn7
	 BO1gnp5Wc4d1+BtKtiWiFdr430c+694M19yUt5FEbG2twxHTVzYYZ0C92P+zYiwyrjOp4
	 mT/7NHnPuXEvTy6X6DQXqlFcrIetrIu58Mb3x5Nfm8rvZaeUgG9WtphEGcRziCSMvLq1z
	 vO7m5oKBkIK9bwqDKDxQqYTHM9NtAF/E9d1LKtw60gLN4Akr1tXbIyu070x7MDw3M9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1X+qgvE;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94CBF606A32D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 10:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94CBF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1X+qgvE
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-389abda70cbso2612372eec.0
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 02:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897365; x=1797502165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jCejdIvNFpiUkhn3jOS64UJQnE7lMqmYB2Z21Frbm3Q=;
        b=t1X+qgvEjcPLX3ee6pNAj8H/xD12ahQMTmoS6qiu69eWrCqJmqfTWaO64a+8Z/+uXr
         9TXnkX9XNcDjGbJqqh7ZwIKAxB2+Ix84MztR8Vo91oLzHLjYd0FFHMYHAL6/8hPwXXup
         q41HDoqRybNjNGNzgXFOs09m7jjiGz0AXs3pa4l8UtK2iFa7T1MyF52o6mDwmAIFIaFe
         htJMquUPxOIJFy9QaClKUuGnyiJWmvTgWcJ5iVu8AU8Pagv61mG0iWFPh2q4VLNl0CSk
         QrHIjZQ0awxlWBM4BTJqiklQsELE0voQKrzhaP1XH431nqIPwCXsJ5Dfk/Mwp/NMYPvt
         nuCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897365; x=1797502165;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jCejdIvNFpiUkhn3jOS64UJQnE7lMqmYB2Z21Frbm3Q=;
        b=TtXsdX56JywpR4wFx9oc72v2MKmhGkeqriUk3Tik/fZfKBDClN+EMp8mc53cAa88gf
         UdCMozjBQa1R4BE0JSozNy1IWzS4qJkbcSl7egNtVOW66I95Fr+mkAwi1WopMRyEZktJ
         C09bOenZ41xdTGuXzAoTCaP+KnnBCO6thseBLLqhdFzV+L9Jfh9AiHWyiNBMiV+q/OtV
         stb9MBCV4NleSbn7HL9iDVLuV8GAq2TMY8vWC5NqnRJGCO79M7RCTRESBhe4AiEkUCHp
         VZLKz+QspS9FY6qovThC+JihZYS+GpHf0Ivv96or7UMM4b6Ku+GOux7GugujLOS1WDSG
         93mg==
X-Forwarded-Encrypted: i=1; AL+hErEXqqw9mRN3/OUZyfjcoORoZ/yTm5EtWTh9bfnuUvO68PV0sEcfmjpfpqYqW/ZYrGXMQl6VgBw+mTKC@vger.kernel.org
X-Gm-Message-State: AB4q+uF8lCTsoNgnO+Qrih3Ka73PQig3LF8oue9NYVv3827SYLH4CyfB
	Cje8PoJGfuyds7DVHLVP+50sQWTCGIythfIz6h27s/I2oeYfy7EPFj7T
X-Gm-Gg: AZFdTZfAOYGYVoPcYUzYgQmYT6M7A5mn/V4J7EBIzkXLI5Rh8ItbheIfd0fVH1zXAgC
	0OvfZ18N25IX59IGtK0IyFj26SO0U1bLwr5qLMeQTOX4DzrFcrX/x8OGSCN0ReAArcSnYgGPY3e
	5arbKozv1q0jhzyNjCBq83G6bjLrmhiu+06bs04nx71tYDT08ERMWH/lBjYe+z63q2YWNKmgU3t
	M0fTVQ3UTLLWINvpNPIlp3Fhc6nJz3cujqS3hVSp4V3Glp9ioM8JyaYyaowfChRv+5mQsZ7u6f1
	vhAZm4i9MeTTBxa9BfqtaMVP0TSrGN0FYicRioBGIyq8g7E3AJ1PhqqGrCG0HZk4npdj1KKiwBX
	ClSOmYKIwHBKDk6aGsbLkj19hf6YFtTN/yujawKUl8pqrFkQr8NhEKeuQ5bNwqbpBpE34Dw4MJg
	tU/W7xKi2yyftIkGt4Q5xEIneC8sMFL8PSfi2ribTPB187XQYIRvR47CmB9tEUso72jKt7xxeWM
	lAWducpb6wtsnGJMn3exad54OJUuK+aejOej33Lr/qrMHbREiVqnjH9Fzro20osFiOWjHRbTe/0
	EPmbXbQPgKMn/rbQgyFOF/qVPhbamqvMRSUDkqWf
X-Received: by 2002:a05:7300:a191:b0:389:cc12:c59b with SMTP id 5a478bee46e88-389cc12c9ecmr2979673eec.24.1796897364537;
        Thu, 10 Dec 2026 02:09:24 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm19172661eec.15.2026.12.10.02.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:09:24 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-gpio@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] pinctrl: ingenic: Use raw spinlock for regmap
Date: Thu, 10 Dec 2026 18:09:13 +0800
Message-ID: <20261210100914.417267-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The Ingenic GPIO irqchip callbacks run in atomic context: irq_mask(),
irq_unmask(), irq_enable(), irq_disable(), irq_ack() and irq_set_type()
are invoked by genirq with the raw interrupt descriptor lock held, and
the chained parent handler enters the same raw context before calling
the GPIO domain.

These callbacks reach the MMIO regmap through ingenic_gpio_set_bit()
and ingenic_gpio_read_reg().  On PREEMPT_RT, the default regmap
spinlock_t is sleeping, so regmap_write(), regmap_update_bits() and
regmap_read() can sleep in this raw atomic context.

Because the MMIO bus uses fast I/O, setting .use_raw_spinlock makes
regmap use a raw spinlock.  The protected sections only perform short
MMIO accesses; behavior on non-RT builds is unchanged.

Fixes: e72394e2ea19 ("pinctrl: ingenic: Merge GPIO functionality")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/pinctrl/pinctrl-ingenic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-ingenic.c b/drivers/pinctrl/pinctrl-ingenic.c
index f4ad9bda92f2..37adf3e126fa 100644
--- a/drivers/pinctrl/pinctrl-ingenic.c
+++ b/drivers/pinctrl/pinctrl-ingenic.c
@@ -4394,6 +4394,7 @@ static const struct regmap_config ingenic_pinctrl_regmap_config = {
 	.reg_bits = 32,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 };
 
 static const struct of_device_id ingenic_gpio_of_matches[] __initconst = {
-- 
2.43.0

