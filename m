Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295040;
	b=Hl65Sw8AjZBOD62TDr3kvavjVCcTYoXuRHz5nGerS/JbkSSDj19KrytRHqvIMafRyNYD
	 wSPpXqpF5wYhrdtqXpvvSeA6pbzFe1jryuBqsdk9IzEKXx+Iufsg/4jPLta//2BbdrNuZ
	 lUM3idkoGbTDNKmdSs8NubutNI643+bWJgDtzhEKX4Ma4t1o3qNaEG1J1/ynJuFNaJcXI
	 OXfM4s8k7phlYaDVVF+39MQUiNMkMilfyqiBWlmE8IR/lOnLmWQk+efsxCR6TtKK9qFX0
	 nhpZ2pAQZ5gqDqSKdllvSuWbNdwzAT48a7CtJFbfeMT4h/FEHa+qCj/QeWpijNdkwlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295040;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Du4/jftMRPc9EAggf+3JOh6qzXImwjVGAi5vJxO2qgw=;
	b=n8MI9I6SzcJjZS1/JXkE+qVDi8dsj4cFRkoRucXI5Q2wj71j2Z0ToLTr8AuTGTlpwfHB
	 BXmkNFW7hz3OCFPlZtDL/14foMOad5uiNOwYIKYKLcNNED2Qe+lqfr7DGsV6z0IWTWu8Y
	 r0mMITkRb9hrbBpYP+R4kFnnXgTHUfG4eAfb986wytgTdsCoC0t5fqgUomEdx397IfA8K
	 fTKpFQyIIlsyxcEy3hoL7ihSo97nTGHjEPD151ppkQy+35XlNszQltNT9qVvGREF5Ha1J
	 rVgX6oVjMFemuysIYBpNbRL1/VCq8NIspU2/sI22WLerI3CkZy0p8icu+/Jd9bYDd+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=SYIYnYU0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=U8O2BMJd;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E04606A322
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 10:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E04606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=SYIYnYU0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=U8O2BMJd
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 7CC35138037C
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 05:50:38 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 03 Dec 2026 05:50:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796295035;
	 x=1796298635; bh=Du4/jftMRPc9EAggf+3JOh6qzXImwjVGAi5vJxO2qgw=; b=
	SYIYnYU0xw/JfngnqxKo9m5hIGRY47so+pjRuEGpO17XC/s8enMfGXWxJcLTgpuW
	HA1TDYL08oBlBrdXdXWLZ99PkZkXVFeOUL0PHGcdn/GfnTqBKjUJWsK2uncpwAWv
	ocBHAgm9WmhgttKRW7TLEAJkavveY6/HUlVrB5oaiCeoUKTrM6BH8B5SH0OJU2IR
	XibJ2dQ0172lUigt6nz3+i0q22yECrHd6MDHfsoQ5Zfetwqyyru3+OgU8cJ0Fmkh
	MkRNy8KNPHCeoD6jPZ+ZwqNdD0kaDNexKmzG9OgMCLYc/E7MQMq6s/CJCujk/knx
	RLdUIBfOIQ6yswNvS2Yh9Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796295035; x=
	1796298635; bh=Du4/jftMRPc9EAggf+3JOh6qzXImwjVGAi5vJxO2qgw=; b=U
	8O2BMJdSxXdralZ4zcgUOZ60pKeaPQ5gPUcXudTMwY4seKaSyStGLoBNL4jxqJmC
	TAS+xRvjdrEH5U5ZXAa4X/KdkqMjSSFSR81QUFbTnqCVfAOUHXLmbCHaD0Xk8ziN
	krMbvXVf72/FuzB0i9cIX4T3tWWVRFT3IX2zQzA3PCfhtaD4UkbVrJU5UHxVUOxO
	EEv9f08z1R4GcRKxNEXbGBf75IKzfkab4rG/0dzqfo3tq5y+zrW323M6Lo3FY5uy
	OoCJHOKY4lvorwXrxOafCs7J0vMXaLaa8e/Vj/5ajcmymubjfl75yPaZ4PWCOZJV
	VSVEavwVT/VWqd4UJCfBQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796295035; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWdwaW9Admdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Yb0JLVzZjK2R+gHfdsNpLbKh3jsLVkxoW7jU+kwHmP4g665
	McctqVBpSFxMdiuPtg3sx0LuF6C7d8tqrfSy0DfzVEESFWZh+80sxk7ViA6RXTaJ
	Q3YOZYMdnQd/TlK90SVSZS45PTJZ8vB4brX44YNRr4LErZOERQkylqPkZUWXW14A
	bQS8tQw1HMuGK+Z4zn6YLDUY7QjEwrw7R4ueDxlyxed/fJspL6rBS3G5xvYB4E8p
	fxDYdwgTDBdaGaKYYwes5lrQ73f5VJhnBcj5fChYayK2b0AYMhUxz7UgxA8YV84W
	nesNJplmAJC9CljfJXysUC2iAO9kNBO4c0Nqvpg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:NGu6pWiuXxmyQ3hhcBgUZ8KBPGwwkTL+kRxBXZcOyIg=:GIIURp2+mNHtgGDiCAiDsT2Q2EtCZnN9RMgpUT8lMn4=;
X-ME-Sender: <xms:eEkRay5nXabfCRQ7FsL1JJNCSXdevZEUSVoyRsF-wil_fyJHilrLQA>
    <xme:eEkRa2sWb54FZZ7cbxvyJ7r6mErz1U-TRgOHSaM4p7KY2i64x7eWEkabJaHrKoAlt
    iWE6wwyq6pB8y8HdyyMwQapuVv7ywaZf0tbQWabvxdd_PEPvWb9Z1I>
X-ME-Proxy-Cause: dmFkZTELPM7D1kfFWYou7ksvmCEYUAYHzoS3Up0o1/LGLuKm4C6cUPiKnt9fvZ/s5ZFljO
    wCPVVMkIOWNAkkwYeuQe+RJouCrjR7C0j8U+x/h368xa8r/XrIweBfNDyQFwjVQ3hzIjZn
    pDfqmwXEaCC0JpckDDE/hPbd8nDVb82er/ZFPKynkVW3gq3g0AzQLg8cIFNqolVZ9y4CI6
    zsSsYL0RtKmerqhQnXcIw+gZ2fhBqTDJBcv12ujYxRXn9ksrAk2Lbk0BK0gz3wcdJh04LJ
    jxa7qwkBVpjOyTPy9Dt3chiSWHVIBFFdPtEKvl7y3uRHsYh4uMt1bHtX9Rg7rzABnE8PG4
    DsQWzDl0A53bLNl8bYsDQpjl3s0vhTLFuuVjdXwORvejoz22UGdlR5szGKxaZOmXAJ3zMM
    afiOsIh3Gy2mkcvG1mScEVRFrSMXMkIuCsAWpib5GTiEqofj24vRUYoP4IfpD9ndL/C/JU
    IXudWPY/mHU51ZDRFJEU1qSdOV/umZgRQF6zjg8Mb26HA2s5kZUOZ8wklFegporE4Bt+MO
    0jh2O0/g/OLLe5QQvCaudXOcV63RNhVkNaJN/fXJNL/SSjTf4FCjtki9DnnEpXuzEzRqNu
    bc93Nnm5ESMC2dsenn/z86PgYjiilZOn43RusnucaAEml3tvAp9UBz5Xchtw
X-ME-Proxy: <xmx:ekkRawyJnQ1EE5mwWmOFDSdmyhSQnzvdN4AmreyoQQt6HxEM3IOhUA>
    <xmx:ekkRa0-Q86JVZPh4LwuzhEoQwaOtaRmupnlXproYztejdM1B3jVPgg>
    <xmx:ekkRawhA5AcjCEHGcpD76dunCd_6Lt2XGQFbsLbDfhg_r5SlLWapJg>
    <xmx:ekkRazHTY7dZ-vdgNXR-HPAAOjVPh7KLnFyU95V3Qtm9gQlao-LIyA>
    <xmx:e0kRa-rvMfAD5AQMuFRqeQORd25ViKmZq0rka3meXa2SfL3igQ2woFkS>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id BBB71F8009E; Thu,  3 Dec 2026 05:50:32 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AMCgp8ttXXCJ
Date: Thu, 03 Dec 2026 11:50:12 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: linux-renesas-soc@vger.kernel.org, linux-gpio@vger.kernel.org,
 "Biju Das" <biju.das.jz@bp.renesas.com>, tomm.merciai@gmail.com,
 "Linus Walleij" <linusw@kernel.org>
Message-Id: <d0a2e244-1eb5-4d7a-8b7d-fc5ea4ccad5f@app.fastmail.com>
In-Reply-To: <20261126-tm-oscbyps-v1-1-c9eb905c83a7@bp.renesas.com>
References: <20261126-tm-oscbyps-v1-1-c9eb905c83a7@bp.renesas.com>
Subject: Re: [PATCH] pinctrl: renesas: rzg2l: Add suspend/resume support for OSCBYPS
 registers
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Tommaso,

On Thu, Nov 26, 2026, at 17:10, Tommaso Merciai wrote:
> Renesas RZ/G3E supports a power-saving mode where power to most of the
> SoC components is lost, including the PIN controller. Save and restore
> the OSC Bypass Mode Switching Register contents to ensure the
> functionality is preserved after a suspend/resume cycle.
>
> Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

Thanks for your patch!

> ---
>  drivers/pinctrl/renesas/pinctrl-rzg2l.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/drivers/pinctrl/renesas/pinctrl-rzg2l.c 
> b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
> index ca2f36c46c39..3b58f55da76f 100644
> --- a/drivers/pinctrl/renesas/pinctrl-rzg2l.c
> +++ b/drivers/pinctrl/renesas/pinctrl-rzg2l.c

> @@ -404,6 +406,7 @@ struct rzg2l_pinctrl_pin_settings {
>   * @other_poc: OTHER_POC register cache
>   * @qspi: QSPI registers cache
>   * @i3c_set: I3C_SET register cache
> + * @oscbyps: OSCBYPS register cache
>   */
>  struct rzg2l_pinctrl_reg_cache {
>  	u8	*p;
> @@ -424,6 +427,7 @@ struct rzg2l_pinctrl_reg_cache {
>  	u8	other_poc;
>  	u8	qspi;
>  	u8	i3c_set;
> +	u32	oscbyps;

Please keep all u32 members together, to avoid holes.

>  };
> 
>  struct rzg2l_pinctrl {

> @@ -4009,6 +4017,7 @@ static const struct rzg2l_hwcfg rzg3s_hwcfg = {
> 
>  static const struct rzg2l_hwcfg rzv2h_hwcfg = {
>  	.regs = {
> +		.oscbyps = 0x3c00,
>  		.pwpr = 0x3c04,
>  		.oen = 0x3c40,
>  	},

I have mixed feelings about this: Linux never wrote to this register
before. Hence if the value differs between boot-time and resume-time,
that means the firmware treats it different for boot and resume?
Shouldn't the firmware be fixed instead?

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
