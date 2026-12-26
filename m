Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798327127;
	b=FdQQ8bPJxWh4dtDRyNv6YetMulcFAu/pUAFLiAEc7EdxfB7go7h+rQa6KMSzZ/yIXu5D
	 q0ekyDCmbhepPu+/aBBCCfIvOF6k22fewkaUGujrxGRR5QvRP0qqBVkYr1/+h6kYZOl4y
	 otkcCMOTZ5DMDrXNw62K25cuYTpFfnmjZOkXqFATdXeVmJhMPBbZR4wliqF+Z7kdGoqwe
	 ugJxW8u3P8gzbcIsvpO0WMbSPQgCDFCXbYy7OnnYOPVepnH5uFDWWgEb4aUu1Ewdk1AOO
	 dl4FCGmeIifDDPpFLB80gU0uUnQsoOvkQ9hQVpX64WrDXmw/AKJRRKU4jhcFKKs8ckg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jq4ndtx9ByCfkN5Olc1Np6UV18ekUP53T/wx5cT/YUU=;
	b=SgAYLLZKymSjJwZzLkV2xOwCMkguq3FzAQvhZytj/5kyTtFV39JKTbQPqT3eDlAkXV0O
	 iqwaHCbNxCZnISB7dAO8tfkiqwwVlm+aBYcqmZNwCWXd3j7HJMlEN4ArmfIYHEy1apiiX
	 UBYFF1b517PuqrkydRVmwEEM+3EHIIJNgWR65pc03VG7zPWSO6iD93E0jTft5E0yHPNKV
	 3V3SSz07NyubIT/o9IqmlKIO+U43ijqtVUkNCHd05p1rfs0STkRZwzCy5LCiTPbyJBKBf
	 sqkypsZ3HBoeoTNwYWteVcxQyjvDUgS9clzaW+BmK3IkVfD4wD5cnxbYYtOeCLK/NbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJSvhjP0;
	arc=fail smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B0C6606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 23:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B0C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJSvhjP0
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f19b562441so2468519e0c.2
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 15:18:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798327126; cv=none;
        d=google.com; s=arc-20260327;
        b=HRjCL7IGGenVUKK0N4OaDk50q1XxmHDMITxYOh2zllcsFIVf09MW/55LrtNS2WsDop
         YuzgFQBph1BIKFF09rMZDb9P6qaU4MDwpUPjumneoViRlmyl2gOuJOMiRcbwlVfPFq9N
         YiJgG8iZUfWNynpvYMvCYgpcuEeRfTIU8cZhGYPnlQ9b2SXd23fEkuIqh9CQLN+LHkXr
         eUWlrAE+K/kht0YgDv32PQvxr6TWi8U/2UZlYcK029DEX0XYL7w8FnDJEeH+8WeKGTM8
         83zExVP6W3x6y3+6UjVixCciJ0jVBqnJ/v1a4pBoS1QshX/TPWFOJk8Nqlve3TFirr2z
         9xvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jq4ndtx9ByCfkN5Olc1Np6UV18ekUP53T/wx5cT/YUU=;
        fh=BOXtSCjh62i9iYeKbNtUfWwm0eLbKHjabvsRjXbYZ3c=;
        b=hcfSJ+FMwmGHEuqempIZQVGKs46aQMQzVAlA+V8hmhf2OzEo7D9kfdPDtqG76Kb6V6
         bag2Kklw90dC4Bs+Lwhbqechd/MGt0GPWYcpLc7IPcs+i1AbhIUoYWOrO/9KmOywynwd
         fgNphJSxzH0N4iP6meTTTJHkVbJS9sBHPONYurlY/VmKLwVDZhyMhZw3y1JvYbUbzbZ2
         5ThS0VQdsy+apk6EhIpfltwW9G6OroSOC5EQERUkyfpyTl4C1mxeK7f5xVlS3B6rn06l
         2fQq9jtr7fSh67KqawNFFS3Zbp7FhNVBgt272PxNDhXPL+FqBdMkrDCrMzUj9VJ5lEGY
         r7pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798327126; x=1798931926; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jq4ndtx9ByCfkN5Olc1Np6UV18ekUP53T/wx5cT/YUU=;
        b=zJSvhjP0VLrGgD0OwGGlZeCTk8VFcATef0S2cYquMxY9gAR+SPchchIwXcSsMdHhnf
         QvkyROAvhpqbZnXbdkZimvj64HeLAx8A3A3hveXXX8jz0QmL94pcxro8C6+heyYPDMCq
         os6YxGBkxdgcOgaXNETt9ioTtrUloYsAdOHv2saOodp7wrIecEmjICUvaun7FQqbAPwc
         i4iuptCgnwD8bXqt73mZ4dAwljijA//8AlNvPzDqoTg8VwKga6Jg90So2H2mqX+C64ns
         rBdCJPgERnMvSGvKty48Ugg8kZ3ObN8XB4ORoO4a+IxL39tHYlr6YwGHaxcLYRhb3Jyl
         304Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798327126; x=1798931926;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jq4ndtx9ByCfkN5Olc1Np6UV18ekUP53T/wx5cT/YUU=;
        b=XLn84tKLnjslyW/yBsGDE8XJKWAoZ5RIBT+MGF9Nq/4uo4yJGsOdo6h2eLfU1J0EtX
         61ccBAlQ37G1Tu403BQQjDYkLOiPjf49T2cr/7+zT8mf5fMHo1dwBLVUwsjBZ0GgejX5
         gvkA0c6VLgh5NMTNFIKrIOLiADlc0AS2OfhGhXA6xrifXi2NNQme3YkCGxdpqjvCQ5OF
         0uc+OS/K4gWhb4ocf/CTQookDFJW+On9PN58wTrQGxug1oei30vdfce9jQ7XCtJKN2Ug
         Ah7vJkfeV1WBd2Zlv7KuWYHJPy3MuzcC/ThGH37jmDjazrKQGK3r4KXqZug3jdn3LHKQ
         qQqQ==
X-Forwarded-Encrypted: i=1; AL+hErEYe+UuN4GhcfYEVCOSBu4XAl8Mh0pERHcnjATInGZHMXugUqfBtqosdY3zV4jNQEX3JvscQNa3EI0C@vger.kernel.org
X-Gm-Message-State: AB4q+uEO+J8+kKmCOqrj5OfZTQh0KCXiZDJneS/qfdMpnTh20JJcuAvQ
	J+wAqxECs3wiG3WafnYYvOSvog5di4MNpWdTw4RhlZ5hF7w7SGxzzxf8uwr9GpKiz7LywpXlQQe
	Z208nEd795eB/wqMNhCM7UcWAoi/oBE4=
X-Gm-Gg: AZFdTZfpo+2IvsoyA6Mc0d8UgNna1sFQuh1RCYcbf/jGHjjZEFb3hQ5qfFspbjclLiW
	HluGDjhWd1p1Is7or0Wc5gnZOcD/5hryCfK5Q3HTRbKJCYIgFDuNg8VEqTQaRBGjDGOBd9Jo0Ua
	yrWVe5Unem6Gdy2hLmbe4m4Oc4Z5eH4+Lpl8AurOfKZ8mclVzRuDoOH509SWJdO+QfTjBCS/jaA
	c+qIi/MTcfndiQWlKmYSwbH/zDWmCfdF7PtwFz1gu03+29gfEO4rqoARTJnpPn/8zdvCDVWLZp2
	Xjn23PJYs3h0V+BNxS5FnBENe4jfgUrBgrkSq8di9Q2PM22NFGsaP3NhOfRLWBYf2442vj/Igv/
	tZ0WVgxJQUW+uvlVher2JcblfE6iDuazJiCHxcSEB4zuO0SjpB4z7t/bZc8ilWVgKUK5MqEpKwL
	bKfnjDAp4UsUyJgwdupsXEetgKISkkOU/ZeJQjDa/OMCeGlX7+kNrd9UAfyvsP0oy1us4/9THI
X-Received: by 2002:a05:6122:6602:b0:5f0:3389:14ff with SMTP id
 71dfb90a1353d-5f1f4bc9fd4mr5591179e0c.17.1798327126081; Sat, 26 Dec 2026
 15:18:46 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com> <bddd0da20b95758856e52aef12801b76@gmail.com>
In-Reply-To: <bddd0da20b95758856e52aef12801b76@gmail.com>
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
Date: Sun, 27 Dec 2026 00:18:35 +0100
X-Gm-Features: Aa3M54qWq73lo2DoW8qHVaNx7RCE6eES3RHxA9_DfJTCtqi_UREzGXfoaqkQ_So
Message-ID: <CAO7O_xjo1dg1dja0izaOO1aPetgRj-fFiRVLLJMQq=6JZ+hBrw@mail.gmail.com>
Subject: Re: [PATCH v20 00/12] ASoC: Yoga Book headset buttons and GPIO handling
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: broonie@kernel.org, linux-sound@vger.kernel.org, Markus.Elfring@web.de, 
	lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
	cezary.rojewski@intel.com, peter.ujfalusi@linux.intel.com, 
	yung-chuan.liao@linux.intel.com, kai.vehmanen@linux.intel.com, 
	pierre-louis.bossart@linux.dev, jekhor@gmail.com, oder_chiou@realtek.com, 
	linusw@kernel.org, brgl@kernel.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry, all,

I apologize for the excessive number of revisions.

I was trying to get the automated reviews as clean as possible
before receiving maintainer feedback. In hindsight, this approach
was counterproductive and introduced unnecessary complexity.

I'll stop posting further revisions and wait for Mark and the
ASoC maintainers to weigh in on the overall design and how to proceed.

Thanks

Maurizio

Il giorno sab 26 dic 2026 alle ore 23:08 Dmitry Torokhov
<dmitry.torokhov@gmail.com> ha scritto:
>
> Hi Maurizio,
>
> On Sat, Dec 26, 2026 at 10:53:52PM +0100, Maurizio Casciano wrote:
> > The Lenovo Yoga Book YB1-X91F/L uses the RT5677 microphone bias
> > supply for TS3A227E headset buttons. This series restores button
> > detection after a headset swap during suspend and restores the
> > amplifier GPIOs after a codec reset.
> ...
> > Sashiko flagged the v19 issues. I used OpenAI Codex for analysis,
> > code changes, test harnesses and patch descriptions. I repeated
> > both functional reviews using review-prompts after correcting a
> > retry reservation lost during settling in an earlier local draft.
>
> Please stop posting new versions. Sending 20 revisions in four days by
> bouncing patches back and forth between Codex and Sashiko, with zero
> feedback from the ASoC maintainers, is spamming the mailing lists and
> wasting reviewers' time.
>
> Worse, blindly patching every bot complaint has ballooned a small
> headset fix into a 12-patch mess that adds new ALSA/ASoC core locking
> and APIs for a single board, turns ts3a227e into an over-engineered
> state machine, shoves Yoga Book DMI quirks into the generic rt5677
> codec driver, and rewrites rt5677 DSP/VAD and legacy SST code that you
> can not even test on hardware. None of that is going to get merged in
> this form.
>
> Do not send a v21 right now. Step back, drop the speculative
> fault-recovery machinery and untested DSP/SST rewrites, split the
> independent fixes like rt5677 error propagation and GPIO resume restore
> into small separate patches, and wait for Mark and the ASoC maintainers
> to weigh in on the basic design first.
>
> Thanks.
>
> --
> Dmitry



-- 

Maurizio Casciano
