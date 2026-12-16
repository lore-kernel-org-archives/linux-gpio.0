Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413245;
	b=r4HDgD+FIOovLWwVzTt1sLQVmumfyyDeqQCJJ1PaVDS9dWqlxndnzCIPjBG3SNWj2Jk9
	 BRWARq4yaWPMdsmaMENgdX0rWLM/WMP3ppkx3w6WkSTXuu9kBsG6o9kfX9bfHIu/OqUab
	 T29idulLAvywatYt9khMRslIsUvrv/LOqTFJ264+TLJ5m+K0IrVRJjFXW083VG8hOr691
	 3z051iqa9P8s7ivpUuvHOvXoMTeLE12eKAHC8lBjLlKVF2D0JhC8sWPKVUGWcyLt7cM9Q
	 BDjOWUNq754SfVlr6jYcYLNUPq4t/PzC0GjrMHTmMB0/ge9MLcYD5R1hfht+hiMCJaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1o58thkK2cZSV22G/HR4c2o6NKHWf3P0NC27qDSn4q0=;
	b=UKX+IMMdEFUQe3a/9lSH4h4bk9BRATP1d2qq4gbShx8KKSrrDXHOjaj9Na5NPGdWXL+V
	 7a1HR7yrT8xeXuJR9O5DR8xwR3Bxmic7/Fleyj/3G1Cvxt/zTXpVQcTBxBp1NFIPJhjv4
	 i/40/d4zOo50OVb9ht5Cl8ff98MumTVj4x5GCHOd9qmRf3HETcQ/SJ6Nv1cJI5PgDPDVH
	 Sw213V4vy241zt3hYmmVcLc7G8DAAl5aQiNXXuHLC6FpY3+rFETPiwZGgTH+PRE3q3WoY
	 Nv1+WOp9GeVBfcaP4ruCxmuI5uCylzHWb8wrSVHrV9NGFIwEmkYicq+VwHbw3ENw1Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPnVcBol;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A602606A322
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A602606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPnVcBol
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so807445a12.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 01:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413245; x=1798018045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1o58thkK2cZSV22G/HR4c2o6NKHWf3P0NC27qDSn4q0=;
        b=YPnVcBol+JiXTOVSN5nDztwd+5bjRCdId8zQoxQxEEYviD50a26XIOhukux7gs36Vd
         64GfckNKN3wZyo1fa1bxNflwQLSVPZV3bD4/Ip6TgdYMAfEQJ2inIb8VQR/FxcakA7Kw
         EXiuDwCJldDO0VuepyTn5yzQx7Gv8NNW6Y30vfbcfTncYBoUBS3UUivueuBl7Jg0zvxz
         yNx6ykMEqeNXbmbFnKZ/QZ+8GK02Tk08kJ+LYTuI1+bXm8EqHyMooV9Kla02G85APykw
         NsyNvCApjQ/HustW7jKJnAs3OabSXsxA/y7fWJx3W7sHpzhfTKZow7woSQ1JuIfJxD7p
         KEAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413245; x=1798018045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1o58thkK2cZSV22G/HR4c2o6NKHWf3P0NC27qDSn4q0=;
        b=kCHAOn7HLdfCO1/jEYrSGUHfqEsCVdjIEDJt11iIdh6h1yB2EaHEBet8ru2NMFbAa0
         V7Lv/M1vAG8FKI//FWtc6wN4br3w0V6toZu1UkWA9pI7Tn6kzer7s/H0D+Iscqx9sphe
         +Sv8jtIFQEQH/6WOTPPyK9wGYg6N5K817qcO2Z7/INI6fpV2g5NqZyLvwLCRF5l7eZbi
         Mwe4LQwFMUxU7ENrgH8sNZtunfLWsQuqNLDSGPPrnsgI4t+RQ8mA/phrhU7nXb+h8CAo
         niCCLWOg/vcsXeldRdaOPrz/kdz16ZZBmLw48aKSU/tfHmTNTo/RAKdkprq26GQ/SSWF
         Zdew==
X-Forwarded-Encrypted: i=1; AL+hErGVh5+shASssc0wWnnfOelpcNv/F0vKFEwQ6IPfKCv8oEkgiNDxr7WGcO9JzmYwKuJY540/TmoNp8Jz@vger.kernel.org
X-Gm-Message-State: AB4q+uHi/62sCqya+xJ3vhS/XlWb5O8yMuv+qQV+qvwgJyjBv1n0sSiH
	OLtirsqI/g72BjykKQh2ArFyNWnYd86vEUKW72wrAZwaxvlATb3OAOVH
X-Gm-Gg: AZFdTZcjgcqFR5Jdf5TXDnsu43uZ8jJD/Tu/9dOBYykiS7Kamwp5bAhcFIdWN4uny9R
	UOO80sbkBX3m3ey/aZ/B7H50B3AUoDn89JMDm/H8clYPdDX6UInMe48g156ecfnrikLhcLJYjYO
	hYO8vWm/nvng0/bFlBN2l3qKELEgTgdN85FSpxScMo4aj2efeXLqmRC8Wx+ilezbbNlp7H/DLdk
	U7le5tY85fuXcXeUXRV89Kn2LMp3kwhzO3X5hfC6PtAYzgGr+BW90L7v4NGQ4RpgUrCCTRRAWOy
	YV0gUPvSpXM2jJkxZ0BovGfymifZrpV5DNWa/9kayFNCVb82HtKCdP0N+arI0jYNAZi+jHt4yEH
	HeWZd/XwicMfJ1yWSA7jeAZJ4JUNKBv5uQhlI3rFMV3eaPzVHOzKPGyAwLt3rN2juXWbiCZbvgV
	Bub9NSYxvupwYjypQ0eBe+GYD9pZ8oYw6OEVeO7gLsf12muhpJOKgCMXNUAyaNcBGdTZeGExUL9
	Zb+/c+7GGDvbUBfCKS+qqUh6Gyn1g78LfE2Vi7cgGaqVNH5oym1i86yyXkLdne53jGbGjzFSp59
	oLDs9K5FhY9P6Lr1VF1UxSZiQXQIhCItztlLtzTxX4NZSJbmTu69tgFKA506
X-Received: by 2002:a05:6a21:8201:b0:41d:5a39:ec09 with SMTP id adf61e73a8af0-42831cd2de6mr2063361637.89.1797413244758;
        Wed, 16 Dec 2026 01:27:24 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.22])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf7d1c1sm1823133a12.22.2026.12.16.01.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:27:24 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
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
Date: Wed, 16 Dec 2026 17:27:05 +0800
Message-ID: <20261216092706.126264-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayACBAA_RyujMvu7@monoceros>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com> <axnG1S3C390grrCm@monoceros> <20261211051729.542007-1-shanshanzhang711@gmail.com> <ayACBAA_RyujMvu7@monoceros>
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

Hi Uwe,

You are right, and the tag was my mistake: your v1 review only asked
to drop <linux/mod_devicetable.h>; the provider design was not your
suggestion. The tag is removed in v4, posted here:

  https://lore.kernel.org/all/20261216092244.125599-1-shanshanzhang711@gmail.com/

Sorry for the confusion, and thanks for catching it.

Best regards,
ShanShanZhang
