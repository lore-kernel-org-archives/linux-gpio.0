Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647023;
	b=H38tG96bgIbvdHfBXLKvirC5gQq2g/hQTOHHrTHXdP7dFqvTNRp0MRIMcH1D4pJp3hib
	 QcnwYCZEId6gH1N1vu2uTPdJVS0ISaTAw5zQz8130W29dPLnWf+dsPGp3lpUpI3vbmR+E
	 nI7GE/wqgWDGmx92d4vd4+45XYuNj/4BJIGKm/1ml0VvYbBEMYzh5qJiFpoz7Yc6LaTsX
	 WNqH2ok8CV5VkCa5doD9WZoQei32GxkQLUiWZRtVkLQ4bNbD2Py8soLaZrvmepXTwp7Ol
	 bIfMbyS5HPxcqv3jDMTtob8bYOLVn+WYhu3tfBFId7h0AH4sOigiKVWNXPR/ukOGGHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647023;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wRYQ0KD9dMRaW7YTFhkuIzj21RJEoaeTcaAEvTMID2k=;
	b=lT8qvc5QWMMP8ceC/uZFKkzgJHGx6C55H8d8p2gigNKZ4C+3LciTQOlRU+i5Jtl08Z4x
	 Lw7OBAAuJEV5jlCJpa3bMeVqdE8bBaC6ls3mkeMV5/+M8ESOx42J5C53nBa0gpvO0dZee
	 npJcF6uOS9YF7ipqxLQqG4bR7YgWWZbo96H6kgIIhe/6F/M0/Qe5yF17C06vn/tFh3Zb1
	 y5/CWCvCdcSoellFRqGL8/4zMnnyz2TxXdJXgSsxeMH7uSN2Zjbo8UVqebFYFVGK18zGG
	 M7jhG+jT7bLJBOq7/NC3YpyZhYysfnj+kbgP43TotgGKdZ/7lz2BieXLpTJ8I8rNGIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=GBymq4YD;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yLmbzAWM;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDECC606A324
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 12:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDECC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=GBymq4YD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yLmbzAWM
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id D1DADEC0354
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 07:37:01 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 07:37:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796647021; x=1796733421; bh=wRYQ0KD9dM
	RaW7YTFhkuIzj21RJEoaeTcaAEvTMID2k=; b=GBymq4YDqddHadGDCUXKBfeCe4
	yBSfEUkJS4MF/dtSp7aha639+0hn+RPNlpjDMaGNdgOj4XVbCtArA+aq7k+Q0ln7
	l27sSMcw5Bz+batxA0ntYy3DJkBnrUrPtUrTevdVqvy/Z3y9hbcxiYfQv98+mtkb
	wq/XX+I3v/64NA4VLabpSp4O+JpyaoAnsbVRBSCeHEiYHA6JZ8m1whAPjQ+7B5+E
	UyxuDCALJjXwxP68j9F16x9wLCJhpNhBSgBs9iOVru54V3Ge5RQbXrpYIpoFSB+X
	yxitPlT5Q/4Id/Rfn7ojXM97KO11zLAI+hXNzDRqdCkKrE8xFYseVi+L4WDA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796647021; x=1796733421; bh=wRYQ0KD9dMRaW7YTFhkuIzj21RJEoaeTcaA
	EvTMID2k=; b=yLmbzAWMo6+w6O1QVtS6XadUdw6LSdg3AkQY6kjN//bCbgl2IzQ
	I9pssmM8rEJPL6I0PmBOA11u4MbZzhmI1eJWi0cX8dea7tEyORF+AovRB2267aJn
	syFh3fwOfPpnKRKsiGnm4Ok4U89DZaxJilWotXM1sJbxxt8AYMQFLadzU/aG3lfZ
	QyPkYCWROuXioxCcF54WvVwNdZxB4cad19kzvm60L5BIiwLQEL141SDlFCKKcbJE
	zi/YTA2JuMvQoH17Rj8na0QevPa2/4OtUJpU6tPIqVyMmARklvIIItZxISZ3ZJ4F
	Jmc99I2hjesr5v1uj1TQ1lvGbFwfNIEh0pg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796647021; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LWdwaW9Admdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:SFECQNDVJiJO86ZuL4qO41A69zMkBVPwVRfKvtXiHrVC+Rj
	2pzQh9ecf/x/3ycaQ6qnH3ZUHF3xQA1bDK3rtFCr3gBKLhtMgHndqMOL/1LMDN7q
	z72xjaCr2tE5IOiMtUgKfJAHggevF/94pBq5QLJg2pce0aAlsJnF9rFhX4hYAGss
	MoxWVvW0wAg2lgQIttxw0MfXIaJajiLozUN8KlJRRB1FT87lJMJmXBLiCgDFT4oC
	lNnkQ9rzvTMYpEq2l2VoSS3QUxdO7iNCCTXzTnCivEdUov0ICByY/ynzW+1B9448
	YiUnV42x6KvBTDf8hD5ULOLzW96vsahIu0QVDlQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:wRyOdkTdJGvj4YBsK4TXqQ9VIDK96t/K5lD9FLITVGQ=:yqQcMpmhwLnlS+fHa5pH3GSQsKY0gaGXIGdMym3vdUc=;
X-ME-Sender: <xms:bagWa-piRQUUhXpZhivveOEnhSOF4eVv5CfHSnZN6QsyECWRg0tb_A>
    <xme:bagWa8F9iMyAYtwEHcOcw543Wwid3_F46LcjCRUawNtuYLrR6DHwOs6Vn-AR233EU
    6_kBsCp9lxmtwkxSjNZnv67RIJT0usodKyAPzs7pSplLT1RnLQ>
X-ME-Received: <xmr:bagWa0T2L5c2vH9lzXOtDF4zw-CtYWKsXbTx2hYzH1_EsIHz-ePXe_Nug_j5>
X-ME-Proxy-Cause: dmFkZTEx1CY7HfUpOor0XbYUzjudkCOZod38OPOkp1T7l3lapK218vYQVjnJxPiBSqhD00
    a3ZLCGqrOarMphUPh3Dyi1CexdMP2+ikss6PCa0/CWZ69/WgEZL3UjrYlHfEEUyXWis3Mk
    7+2Z7QVif76ZdN28GybPbysbdQxqgfssh4KP8SDF1uOzFWMVyARDqOxzDXAJWyALLb9zvK
    s3KnTYgxPfXrJfdArPPsAxXQmj4TKru9GTWGLkLexW9dhpRKTr2BnptG+MOptDoNPVMZoT
    7+XD3eDgDuCJB05KhiwcxxUUXtbgc73Lg9lxygoUUbSCTwZF6Hq76QO2gfrmHhdVPSqhj/
    ZD60EPdo4zwEu/SxxtLcj3g5FRMS6SS54Pad7tWy5owh8brY996V6uUiJ03xz9ruDrp2gD
    AG+3SYWW3354TuUSHOSJ9lD7RTttH2iL3ouhhXEG6Ykh6H40rSGEf5Dz0T/W1tjjBH0wJG
    /FXm0Ly5uYmxi91Z53NwhRC15HD2UOcAOlJ8D5ItMQCrWsu7T66/i8ZHt1mf1eIXLBzF/b
    i5gHFXxYEhwneHvJgxH9Fx3LqljBtW0znCUgZL15DZ5kZneFGbnrTp8cT/AcNA2tI0O2hh
    7OYy+I7TzKpu7M0RbB3R5hg9gfJ3PsIQz/nqm5hEzi9EaD3xhbK8GpNqDXkw
X-ME-Proxy: <xmx:bagWayNmB6kOEU60xw-od3AxkkgVPmXmbGCTTSLJzsZpeohPvohyAQ>
    <xmx:bagWaxlfEYEduCLUYIDkIyZkdQRjHAf48ddwaCjxIH_v9d7YHqTMMA>
    <xmx:bagWa0bDcz9H9ZYqT7IYwudNIvHr29i8L6d2PIIP5mLuW7RCuqE0tQ>
    <xmx:bagWa3QT7tgdT0XQzOmTMgehDj9NQ1O24oEjWQ1UP9wF3m-mJJoivA>
    <xmx:bagWa870jIPsRqLg-bR5RyhQOCCnuk1oh2J7_k3gqs9O4ImjlAdLXNNy>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 07:37:00 -0500 (EST)
Date: Mon, 7 Dec 2026 21:36:57 +0900
From: Greg KH <greg@kroah.com>
To: pg.radadia@gmail.com
Cc: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	Linus Walleij <linus.walleij@linaro.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v3 6.6.y] pinctrl: provide new GPIO-to-pinctrl glue
 helpers
Message-ID: <2026120753-purse-grandson-76e2@gregkh>
References: <20261207035220.15620-1-pg.radadia@gmail.com>
 <2026120750-dock-shuffling-8305@gregkh>
 <20261207123343.9766-1-pg.radadia@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207123343.9766-1-pg.radadia@gmail.com>

On Mon, Dec 07, 2026 at 06:01:54PM +0530, pg.radadia@gmail.com wrote:
> From: pragnesh <pg.radadia@gmail.com>
> 
> Hi Greg,
> 
> Sasha requested that I resend this as a partial backport of ec963d04ca86,
> taking only the linux/gpio/driver.h include hunk:
> 
> https://lore.kernel.org/r/2026-12-06-1-daily-reply-0016@kernel.org
> 
> Sorry, I rewrote the commit message and used a nonstandard upstream
> marker. Should I resend preserving the original upstream message and
> adding a bracketed explanation that only the include hunk is backported?

Yes.
