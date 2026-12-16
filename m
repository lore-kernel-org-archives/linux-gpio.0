Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413226;
	b=zwADHd+nlvZ1ayXEjpk9Zz+mVg023vsVdBFSY+zknsQPn7CCMzP/3amng4ybQ9147T1A
	 O0FpA+iVeTgr9VyEXxIc6ODsguBB/6pgxSiQxRZ5qNX5xM7y02mKzPkJWaOSXOOVMtdcG
	 JxNUWmETVqxiVU3N6FELMNAwnju3O8EEEt8J1msiqDnwa1FggfkQJx7aFTU4KyATsO6Gl
	 m0fgtiZifeUrClu8Si0M2G+LSsSp9bWFfcqkk0ZqhagFR34pio4clDP0TFpUs4zAY6Rcn
	 i7GXh3TXCNO6GvQK9WVaEd3mZ+KBVZqS6NaM650NyWefpVLEGkCa5ZIxh2XZ2a2MNfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
	b=VtOmvdYiSYUmCmHJeoRpe5Rk7j02dxrGzAY7o/tgje3PuxPKzk0Iu0Wyl8qvbHvtq6Ed
	 0dvtEfAA/0GriXpgzR1LrgMzCzqeMhZyTEO1PdSgfOE+jMrhOx9NA5NW5TqQs9vA1woFO
	 vld4IViZCoTISr6y6CSDXA3L6sfNPqfriMFr1O+slkNSwHooQrapbGMiPcPsrLurlfk+W
	 6ZcypjL2h/dqRH8Txd/5fm+lpXozAqVA1HKHdilLEuwT9PtjC2rG4NRLBU+OlRoZ6ZJf0
	 EhtP7gW2OlA1+dXUF4JdKh8p69uf4Q0aR8ZwciqDdlZPX/KHMGGJQqxoJOrDfjqwgJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFT9UIxP;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05808606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05808606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFT9UIxP
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1040691b3a.3
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 01:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413225; x=1798018025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=DFT9UIxPOQyLCOYE6A99I+fYWK45yDriUCjwI3y1WujwVvo/wwI603FtxlcaRsAeLL
         YTlzSEkvCUcXv+IsNLh4MZ/Uox9gqh/YehPv37yhOoTpMy+j6J9yPgHyYPWa/bgRWP5g
         PCLTlprdJdMZOuoB5nqqEqJr13JIaQ/te9epowDvTVM/4nq0v1puqrnIZ0crqbxFsUYL
         bk1Efl+8vUWlBVooCRBtyW1kdTOC7UOahNxnwMsimMjqUjQ27Z6heGQ4ECnw+YhoFO2Z
         4yXt5B6ovKdhWIMVTWV8rhQAvZlLJWTUV2Vv16U4F3DryPH5pLab13ZDWYDuLOLh7rhY
         pTFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413225; x=1798018025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=zMHcNW1xu8yT4ET6/4ejbmSpzPHOYkqdrNyBAccx1F7QoEsHANdt76rB+RSyyPPBYM
         ZOTKHQby56eIE8DwHO3MS7us2F/lhwloPr85t43Ax2vJDNK41z+VfxDogmaI2zJECL/z
         cnXrGjPk39ONtlDzHkRhB+fH1+7ocTzql/KL19oMvcy28ROKIX63HfcfN3CzRmVzSUpD
         pC1wR25C7GA9GfDdJhnu62JBMIy9AuQUJnL6XVXLuUtx+eeEkAOMiELEfE8qSVE1HmfY
         TyM0UWrYJFeoFiZLMx6Ywnra+4r6TfiwulnWwU6oHb/JRjnc4AyIktxnR29j3mto+Wv4
         GeUg==
X-Forwarded-Encrypted: i=1; AL+hErHlzU7peUEPaohI0Bf3ShOouZD4Vb4LRuzBjUx6f8OUbmybea3EVxP9KuiHj7Qzo44P1LkE7AAkjcPz@vger.kernel.org
X-Gm-Message-State: AB4q+uEXjkx9uFdlccc3vb6/s5v2xRBiMAK83PYw6+B9TBOWOXqRUt61
	0rc2Vh85yGjCydQrQqmM5wBLiWjzPKgMY68VVdT1IoHnigXYOPCkh4tz
X-Gm-Gg: AZFdTZe+D3uxNeLUVzm9rMkafDx26heFymaOCfhuLh7tjuLqBmi4FEvpn1mXYJ4bzXT
	4nU1l40R4FbrqsUTGi33GAVJ18359zDiW3FsKa7fG2v4ADMQTypCpHqehEBL/ZL72FV59LALwDM
	Xp4RGuc6755yRUQgCc1ZyJemrZCoNm4dm6jz2VosGy/2EoQ4zccv0lONZplDiPQt58NYhXy7DA4
	+eEXeMxetSXDWkSlWFvWEel3KaFHHE9OTOhg76bILbzuHqi5txYSbEYWktB2hRJoaHVE9+tdHPM
	sAYtdHndJZdbVQ3f+7MXtT4bn6UQs9zlTAatV1FouLEgM7Q1jn5AL8+lcaSKf3NeMEtRnZRmBFT
	mbijpP/HsI+bagohJBqDru7inY1r7E/vnJ78nSVDS0kG+6hANNgZsZ13IAdAfw/H9S/fH2xA5Tf
	QcwyQPR/XGkB+WH6cj43lqDRbE/c7QQxN6yiaxVWztRn1JKKGGVhBOdUhXflvxx6qbyvUaP0HaS
	jTGaaUjU/W4kTPDtzvftBTZrn+JAbGYFaQLJk95x4J5XsOo9pdEKjC0D538j7BMBwqNvq+qQKK6
	dvjH3EyTD2v6mB8aYFWMNupPcRGxMuLUEyl5cwgHEQfr3MMZxLKcURePwR0g
X-Received: by 2002:a05:6a00:4f8b:b0:8e3:b266:c75c with SMTP id d2e1a72fcca58-8f0a3519981mr1436961b3a.50.1797413225315;
        Wed, 16 Dec 2026 01:27:05 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.22])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm4633286b3a.20.2026.12.16.01.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:27:04 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Lee Jones <lee@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller provider
Date: Wed, 16 Dec 2026 17:26:41 +0800
Message-ID: <20261216092641.126201-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com> <20261210074442.386124-1-shanshanzhang711@gmail.com> <20261211051729.542007-1-shanshanzhang711@gmail.com> <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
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

Hi Linus,

Thanks for the review. I posted v4 as a new thread with your four
points addressed:

  https://lore.kernel.org/all/20261216092244.125599-1-shanshanzhang711@gmail.com/

On the Kconfig question ("So if we have pin control we select sys
control? Why?"): the select is gone. As you suspected, the provider
already defaults to y for ARM64 ARCH_AIROHA; PINCTRL_AIROHA now also
defaults to y there per your "otherwise make it", so the select was
redundant.

On the registration: subsys_platform_driver() as you suggested. A
plain builtin_platform_driver() registration would happen at
device_initcall level, the same level as the pinctrl child driver, and
the built-in initcall order follows the drivers/Makefile link order
where pinctrl/ comes before soc/, so the pinctrl driver would probe
first and publish the sleeping regmap. subsys_platform_driver()
registers at subsys_initcall level, which is strictly earlier.

That ordering also answers "Have you tested?": no hardware was
available, so there is no runtime test. The children are created by
of_platform_default_populate_init() at arch_initcall_sync time and
have no fw_devlink dependency on the parent node;
device_node_to_regmap() silently creates a generic regmap instead of
returning -EPROBE_DEFER, so the provider must publish the raw regmap
before any child driver registers. PROBE_FORCE_SYNCHRONOUS only guards
against driver_async_probe=; the probe maps MMIO and registers the
regmap, so it never defers.

On "This never is removed?": of_syscon_register_regmap() has no
unregister counterpart and the publication is permanent. An unbind
after publication would free the regmap through devres while the
syscon list still references it, so the driver is built-in only with
suppress_bind_attrs=true, and the publication is the last step in
probe.

Best regards,
ShanShanZhang
