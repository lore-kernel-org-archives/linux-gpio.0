Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418699;
	b=BmzDDj5RC3WD8Y27xFydT4XStmsaUeqKtY7VhrwCCb9mF3ATMtSAnWb9Llgl5dXnhyIs
	 jgTXknVX/12uy0DsMEKC9yQxEgaFS9O0ldf6RgfsrdI7zgDuYBYUsKplTlA55iQGVH5KR
	 jFunZk3rFwtAOJ1ei5E+L1w7eTsDSe95F0Lp9N9y+gnqBPmCKKg+YPKqzmpsp4LJtIX7Q
	 2KbxQk3qNXxkyVNI+JdzT42GKY1MtxU1jCJUTHsqvDG0o3Jolp+LagGO/OwD2B8Xb4Jgx
	 87w8qSfeq2YJlMifuwMVfO3HxwPuKh8YLGCLmCgVB1OVZFoqpG7NIEP8HuxG8uN1g/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
	b=hcgn/c/Wg4O+cyH4ITkeWiwzH+noRWGtKsI/jNX9520+IEqRP5h3t17/KlHYTgwRzsOs
	 j46I7MpFNarv9tUigEq25gRamXhXDUFzgrekm66Zeqovd9KI69nEKza4jeq1VVT0gIBLd
	 7WCYmclWJkfHCyYbXLi+QnzJu4jBIh02jdTWLuTKTlNBEMRQE7nRaUtb5VhMzKAw8kbEZ
	 E3hjRuIG1MX1WkitxZF1alglO70aw17Fl/H6rsSGmgTyTybcoJEkvOOH+tySEi3C4kzus
	 jSbXZKn5IrY2yUTWruJY/A9Lcm+OuCmePyqIJUhp1mTE3z9KyHHBz5mZRb7c5svh2Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g48pja7+;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE2A606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 10:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE2A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g48pja7+
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so11475585e9.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 02:58:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418698; x=1798023498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=g48pja7+ZemCczPsC5L7N4yyPqaT0konrMS3ZkSK8XmV2Oy9tKbgtQ9ZlxwM2FQiqG
         uDb8BBvNBXvfBbMXJlQnWgo7U4V6FqYrcYRWHuMiG/iWNRtrf+db61CQVdN0J8kk7xDx
         MWlm5AGAKmDKDu8Mfd5VGI+/Yt5MUaWtFIRrP5HT4nA+UjKovIKLodmh9PZgU76hNmxX
         2/sD9rMpaQChVO1SjXQUulPO1sTT1XtdomApoK0k6leuSlGVxwNX5nPBTz8lA7gkqEh4
         5oND9NTdse6sUQmZCzGQ04VS9NBtnDtfmCoAnSjK5gj0qZFXzGqNg5uSOx+ZVvCEJ3FS
         c6ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418698; x=1798023498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=cU5iVpmUVRK3CZ6fnTqhOTM8rmS1pJ98uwYHcBW8TS0+y1GZ2/SMnuuGxnUBp+3acz
         KJksV8j1TqyefVEC+DMChLoB21YjjKzUuUSvioZy17dAepeSywFYr42KvN+D0H5osstQ
         qofBVB4tgHSYFeb8jElHCyhtWco7X69zOfLltAIcs89sczEtdmJM3Li585PphsWgXrXi
         3s+mY2YhPbDO+Gc2HDhLnWEk/4MnxNbbPeQtUW7KDDdyNmdWKlyX8NyZmg0K3u7vFUFh
         hcQJGWNvzj+5BYC/3iF7bPTgob22ejumXfjdCj78G8OLFfBhFHfGqvF8uCtcibvvOSID
         F8BQ==
X-Forwarded-Encrypted: i=1; AL+hErGJncAmAX9WCh/s796y9LK95Wb8YXSVGSlkbS6sGfW9Y5KJ1XZNqrmBZXTr2O0xgJ/zjwbgLIdZ+H/1@vger.kernel.org
X-Gm-Message-State: AB4q+uGoHCizpYS7ujz6RkxzlIPegOo+iaK0Go3IHDAfQX1o7jaeoQZp
	rkgPSzSBmBfIv6vmLK4gLxjq19o/G5bcs6O68Cb3Bv8Wa8mT/cmPtbvQ
X-Gm-Gg: AZFdTZdcBlbMOKUPx4o0JZG4+q4P6m/3rWfwdG7pnLIb5LOcISp6n+t5IHDYgw6gR4I
	GU88lo5wD8y67h2nFj83fTlWOABy6Zfhp/ySbEcZY//gY7B0THOWpJJDkoSRj8BH3aA79MG8hC9
	3eIKoK25mUc3OdOzCFNnKwfM3eL8mfuCsGBeNsmYUg+QVE/JA+c335kAZzp7KGywW6wHVWx8d8/
	0En9e3RZSEhKBCbPtNd1OITYvkRooCcDNxVztk5xiwfEK5UllUQtrCboPnoZpxMSLp9RJHZ3K7w
	z53IpHOVgXMvVoMV6Zn3fw8DOMFZR2ryIZy2KzMk+AhNp7NW3LbKl6y2V76+PxUU0mIbiUIjMPl
	7KpBnCjSNCJs7WFDrEG7sNCvJDarrpoS6hFd9/+iRPxoz5Eoi4STYyRNO0OYpwY49ucnHXV+fa4
	pMcwjsg/6f+3KSI073KpM2P6F8RWNXDAr1P2SAoy9wV+2YImiT7N5COA4LZWiXyt/ucARrgbrTc
	d4buAqFZ9f+qq12D0BQg3NsniRln2bxmbBeYE7rFs5y7X7w4bHDRmkDBcQI8jpMYjpeLj6TG++M
	YdqNzuSUkJMTAT+1+0ds7EPNIO5JOdsD0EhEoDHMIEVD5kiNayQAT03r3xn7SNwu
X-Received: by 2002:a05:600c:8b72:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bd92e6297emr38638805e9.35.1797418697456;
        Wed, 16 Dec 2026 02:58:17 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm4799425f8f.51.2026.12.16.02.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:58:17 -0800 (PST)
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
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller provider
Date: Wed, 16 Dec 2026 18:58:10 +0800
Message-ID: <20261216105810.154876-1-shanshanzhang711@gmail.com>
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
