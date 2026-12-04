Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414283;
	b=YjPvQteLVXakdaGREtbYC1TEccCH44EUdl5gm6rxOVF1rSgKxESk84aDus1y3KZhNvkR
	 nRBNPA3TUS6FvmWFaRaZMEzvsN5R7tZ7fL8wpv88j6F6v0asqQKImrKftMNCS8kRx7YDu
	 qWyUy1eJSYqvKITNBUui7Tjoh3fdjAPht+AU2p3NkZskK7G9QzMgyi0tB2+/t6DpTFYhV
	 JjyKlMopUK+hM6d4PXvxDYKGhx9NT1/vp37i7xJ2k7685CjaK2cmu8Su4hVxwUCcN5Qjq
	 Y/agNv8EUoPzCKatMF+/axmIUZsdD10d4Ja/de74HlfrMJCz1Z7PZrMRUd9L/ihOf6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
	b=qgTWSk4mu0nHx3bTXxSyM40waxE4Z3xiioOI6HMerD8wL7kh43VX8O8vHQBxC1eM3eWK
	 8Z0gFbT5aC6By0as79GyvRTGVaODEmadZX1kSClv5sVUp20HNMwURktZfHh12vYBcditW
	 kAs1DIPTmnFhqAnbmeEoNBIRR5zLLK7hyL25MQ/3aF4p3yeOLqAjBFHSk1zmBalTc809E
	 I2rdEFFW1x/JHFDoCEaqsyU0xXX5+qUONa8iCMmNWx5dUSczYaHfXhNMhTE7Qie/3qB+K
	 1PEPHGcm1PJ+dwYGiSpDV1sQUCi7bBOgs3Y4ulRPnFkhw+o0QY3kXTqW2QXSm2JW9ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEAFB606A336
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 19:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEAFB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so1927563eec.1
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 11:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414282; x=1797019082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=li5XPisHZojKZ3n1NL+I3d3DnIcxNcnl4VkUm6ZZ2d14LAgLpbo4/pyIFh1zy1e68B
         Pbvs7V7be+bHr1JXfvsnsgc3e441gS0zOIfGDcsevoyn98VyYJ2woNw81fWSUwM8vtRC
         rHjg1a57T9bwaOM4GH1lV9Dt+NXMoIbPb4MD2zhUBbd7z24MLON7di8ruPMKpX/j4nMj
         NfNfoDx7BZdviMQSFWNbb6kjD0NCHpKigPDQvKXfO/GUi1aizJGDLVwmMkvQtOatyk+J
         OARnTTTpKWnjiCpvUA4YAbKUeBV2caXA81XV8zNJqzwA3bJRFcBxmVfoKybDq5l77MpO
         +R9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414282; x=1797019082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=GZHbGcC5ua7fDdwItL1vmFq5z1TNWWkYunqTZF6ykE8RPEOYdOzoTzt7OyoZzXibmm
         0HOBYGyb/Booz8it6zMU5/u3flQLpd86jYMW0OT1VFgAeQ/nwzR6xgINocuI6wXj2aKg
         zQeHPJXni06YKaY9FkvhwaNAyalF2siOSSTguQBpFXDF+VWFJiQy4k8w3EdZh9qpeSkG
         TuaVr4/LzIR41H0cmZr0KrArAAtnTeHhsgUs7oEhLfigM6MVdEtSUI9YHmdwOri72n1/
         bKyVEnAKATOprlLw/ejZRe1tglKlQnebzqad2wrPGr78F8tuKpHdr++z3kW2ULAZKygD
         4l+g==
X-Forwarded-Encrypted: i=1; AL+hErESNNJJAVfoyidWUuHnUZRbvE+x5hEwrYVxT6noMdtl6TI6RDHeDxQ9Af80jlO9XixxpWOxRYsfcddH@vger.kernel.org
X-Gm-Message-State: AB4q+uHNyHIr519RmikjIHhsaq116HUtx3wzKyD3YgTKxBcPdZB1ByHE
	wI4VrUFDTNrVWe1s9Kk5fXtXOeEW+8xNsr/1WuBfEGTEZV1EO/bjk28=
X-Gm-Gg: AZFdTZcmwYOqzQWflkfpfqZLWjbMzmzm22ZG8dh//D+IG7+Uy3UFFEdGXTsBO7pHUO5
	SDfeD7OJnLDtuCra59zVyF6JQIzKLUSQyJzZX6/6TyQTopVeg48e+VJS1tdCBfcIFu0862medBj
	+l85ABZCuF411/VUxaTU54nBrJmVPTysq86DRXa+SgAVL8qAX39RkIj4pCWh/hRGXWWyhbAsuEl
	WlzbxT5z9mjKF2cvtOFTA5B8ziwpvtV6OLJal7gW7A9fbaZhkua58e9iceqD18aef5smTx8a3ka
	V+9Grf18X6R5iYKX8s/PA6S2G9qR9FdqrZbhLxlIEOgEV3PbWgclF1dCgEwPJm6ZZC3WmaLq8Pg
	nXPW4MBVVuGiUIC8Urq3RH8aTWC7NQ3E0Xg7CUPkc10VszG6T8eWXTTp0K3wIPdYLvdqZNg0TVQ
	z260Wqs4krmSlGwfIs4u6RKAQnjjiQD94b8Yy97CaugMRYFOeDSA6cymOgQAaKiRQKf4XmxbMS1
	6L36UFRNThrLmWS/qKX4Cl8hhDIZ6+Bx/b9BU4cawx2lSMcjbM/nI368JCzf5Ta1YvF4+Qv0NfZ
	1CREMheD7Zy4gsXLuCNV1yBtaGi8ps6VPn9YKX7oFTTfKejvbvaMh9CIuEzxhQ==
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr2915977eec.18.1796414281730;
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm11690207eec.2.2026.12.04.11.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: andriy.shevchenko@intel.com
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Date: Fri,  4 Dec 2026 14:57:44 -0500
Message-ID: <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <axLL5X8wA-DULZgY@ashevche-desk.local>
References: <axLL5X8wA-DULZgY@ashevche-desk.local>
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

> > +	bool has_interrupt;
> 
> Why? Isn't non-positive value means no interrupt?
> 
> > +	bool interrupt_enabled;
> 
> Why? Isn't IRQ core provides something for this?

Sorry if i was not clear, but basically

has_interrupt means that there is a interrupt line present in ACPI and
the driver should write to NTOK key.

interrupt_enabled means that interrupts are enabled (NTOK written successfully)
and interrupts can be used for reading and writing, thats why when a interrupt
is missed, the driver sets interrupt_enabled to 0:

+	if (smc->interrupt_enabled) {
+		if (wait_for_completion_timeout(&smc->cmd_done,
+					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
+			return 0;
+
+		smc->interrupt_enabled = 0;
+		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
+	}

interrupt_enabled is not used anywhere else except in the resume code.

I will remove the has_interrupt variable, because you said non-positive irq means no interrupt.
