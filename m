Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516410;
	b=FjmvK4coOftGmqJmcNkb7RsO65XPylFA1u3rDPyRjOswFfCaLotyYCByq6dVsN5iJAMU
	 S8wHXnfK+ofw3JKgwoEHkfF9RE+IqIrHsEi4vXmu5rvybOC8n8LiUEEgP6Vkabel+sP2S
	 i32TMPCMxVj0MojVYgQuymviwUwSwVtH/a/Q6nP1tNta0ryzq8oBL4xUS54waR3YSm+jD
	 WUqfCFEsJ7mBXbHRVDXQBeE7QfAvwz3lUxVdgJLVKAN+3uhet6v4xe5ZkvwSMnTV/4ewU
	 rPpxkc5+GTAb9QJyi2s2V/wv6X3bQKxW4FRn4jZV+rJxpefEGg8uja9KJouY9cunysg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
	b=c56+V75A33HSRFWwnpshS7RqeNQZsBVXAm3h/UqCw1zXuduJWI7FT+gtBY6ZDmGP9Uia
	 wCLkIlvBPNefhzYXNVNAxJiqfuPWYmc6tsEX9mrLk20HtFEfXn7q3ICuvoGI9mAMSMeLi
	 8Y7CfvhO4jy0C02b0wDK1ZTQMUSbr6srztQPAAA2ycrXGYO9lgme/YZpRYGLti6gc0Mzv
	 /RLKJblWeWe3vJsMujNjhrR25qVHK3cymr5j5WFMoNDfNV2VwH9/qUCm9t3UHl2kcXcGM
	 nUK5jSiW3wdBTy5mofKm9fsF2ngeAkJSre4x4GwqSaJRdfADqp12oOG5pMhoYtqSn+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZ8A6UuV;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23562606A682
	for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 03:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23562606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZ8A6UuV
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so47295665e9.3
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 19:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516408; x=1799121208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
        b=mZ8A6UuV5w64lJW/fBqS5OSZNAB4GssOzweu2NxkE5n8PqcuqHCLB3DDKHDyZrGlJ5
         OlwV7IrfqhBZQKX5u91vROeyD7H/eSa7oI8uiC3YMLh+/JODtJXgB14LMbXJ2xmnOH/G
         PiORt+nKWWSPSZwT3CQTxpEh7umleBQV6HyMgQlZuWV3AXum7a//Ipx+kf6QVJLRwA83
         /Cmda4mmTG2Dmgsx6eTujhjxeq5txWGDCooIzDbNZ1CHYUljl84JojkezyjGL+ZbeGSg
         Fv2jhrB3c1ZHYaRBTzM5Y10e6g0MUKbe7DVZP0gqsZCQaOId0i4yZJ2cfvTpZ4RHcIIk
         so7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516408; x=1799121208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
        b=iT6RfREwt9ugDUooKPcyY8cExOLjdJ1s1w6PG3j2dQ1iy9eU7qslTcChnl77n8Y1VE
         OyzyoFDHAYFgvIHWIs0xLJ99n8Ojsv8RllYkN/mZnEaoNpJ1K27KXxUj2A+LqTmHNc+O
         37CUlgNnMCMaPBfo/4SgpFiPCuiM+hv68k6Y9AnVBPqJZ/id/o7vM7315sqJ3KIwjaxJ
         bGIeUuIHKWXmUs418lRwgAh6RKGgyvqNknza7ZDrUHEUs16dc75v4m6Ogm+io4Razklu
         DUS7goddRL2bsXsnhiTdH9lE0Rf2OE/fEQUh2B64w/FDMi/7D143BBTW+MPTmEfjWPVX
         5s5g==
X-Forwarded-Encrypted: i=1; AL+hErGOcngKoB2NSI1le5d4rie0wvUVsdng2WrUFJx4ob4gyUe/ORiamBWwVX+CDyVJ5iWgTXOCTmgLzdTf@vger.kernel.org
X-Gm-Message-State: AB4q+uHcn4bPQK3RZhDGdNRkx3KItecfd0IMTgI6FLFXl86lQPcyU8oB
	2gl4X00ApB/SOlAd1ZUJ2fSTxX2jXRi/yh6KhbK0gDs5xUFLE7LBMh4A
X-Gm-Gg: AZFdTZcCeLF/Yt4Gs14y+VFR1p4eFQA4GTKUn9x7MUKTYVQ92dskTDCt89qkWTJeRn8
	4XEg35pG/b9jIjopKP3W/vUAxxCbnu5Ob0348fEBHIU3XBcQnIubXgTJVuJw00WtI+4pol5ykjp
	h5Smhb8WFw7a6jlD+5aTHee06+h6QiC3zDQrLMWMGBRcpdRWiJztibBtEROW9pP7BFtE+KLPqqU
	WyJpa7exDiVa2L7y4zuuv9oAvx3jqHjq4/SQeqrLmzK+FnZqg0/+W4fgHHZxekJphjBrn67Nmye
	/qCVcH3BVSZuSTeS7QFXXILfhn4ZQVCoXoVqTRIhmPq0NF7ezyCGV2Zomi0TRulrA4I+oIOatsK
	40xO1S8NIV0mpDpEoYdOAKHGyOwU+e1JMrxl9b70zNMOmB2izCPeH+2H64db+ve/VT1+FNWjRWc
	uMsu/E/QMD0qXFei7qw/iYHXP4Fa5AhggAU39Psi1EQQo7qbCcoLGfpp9jvB1uXUG+qsnp/PUzQ
	uB3wbuuVs1HOWn9/arZ91Zwyray1cFtLqDV5/1xW2q+2JLdAw1bT0RaBft9/NwaSVjKAdxrwj1O
	nrgtwzovySwPqlSFfUupTud+Av41Oq4URhk+MI10g0hl/QtCUK0JNpQJ5TBBfbjbeasZX3W51b0
	BLg==
X-Received: by 2002:a05:600d:82e6:b0:4bd:c422:c8aa with SMTP id 5b1f17b1804b1-4bdcf8bea79mr313029255e9.31.1798516408311;
        Mon, 28 Dec 2026 19:53:28 -0800 (PST)
Received: from [192.168.0.2] ([212.50.121.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm554655275e9.2.2026.12.28.19.53.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:53:27 -0800 (PST)
Message-ID: <f5c5fee3-d3ce-4821-9394-8a2634a559e0@gmail.com>
Date: Tue, 29 Dec 2026 05:53:44 +0200
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 26/33] MIPS: ath25: mark the AHB error interrupts
 IRQF_NO_THREAD
To: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, John Crispin <john@phrozen.org>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Huacai Chen <chenhuacai@kernel.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Paul Cercueil <paul@crapouillou.net>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org,
 linux-gpio@vger.kernel.org, kvm@vger.kernel.org,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 stable+noautosel@kernel.org, Sashiko <sashiko-bot@kernel.org>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
 <20261224-rt-mips-preempt-rt-v2-26-be8ce9341ef3@bootlin.com>
Content-Language: en-US
From: Sergey Ryazanov <ryazanov.s.a@gmail.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-26-be8ce9341ef3@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/24/26 20:45, Théo Lebrun wrote:
> The AR2315 and AR5312 AHB error interrupts are requested from
> arch_init_irq(), before kthreadd exists. With forced irq threading,
> creating their irq threads dereferences a NULL kthreadd_task.
> 
> Request them with IRQF_NO_THREAD. Handlers only access registers, print
> and restart the machine.
> 
> Fixes: 1753e74ed8fa ("MIPS: ath25: add interrupts handling routines")
> Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
> Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-281700@kernel.org/
> Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>

Yep. After receiving the AHB error a system is effectively dead and 
there is no more scheduling delay problem.

Reviewed-by: Sergey Ryazanov <ryazanov.s.a@gmail.com>
