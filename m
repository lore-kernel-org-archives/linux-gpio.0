Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798231440;
	b=R54rRL4BLMescLWBHc5W3LqikBh85UZNPRu5k0VpNJCAHCKnExqxd2loKoLcbre5hGBP
	 QxNKedxb/z0eVvFaSzhNezfE9+QIKDtH+LJGMl6gjmhcKRuOr0E5SMsAVnY3UC9NeN7hJ
	 AbRLwIn13h/VjLqHJq0uCA9G6R2E/jsy5gEqze/zZGIE65IefDCuR8xcv6+pg2UdfTk2/
	 V1KX8fWiEbDUKOHVsYhvWWoPa3zYKAsl9VXKpEFgi9z58GjzR4EiuEfuOULBkPVu2do7k
	 0vXnL1KgiwiWTYumja6ssVC/JzCt4YUPxgvArFaShhxCISDmriNAN0sLUmveBDBEDZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1+0BFSZOsfWokjL+/UkG9Z6Zd8KFi7CHeX9wOtqWgCs=;
	b=0KIeGDwKwxdIeFM2FjsJcs99h8Z9+BmZS+JgIu9qwtanvSjh26ZBSbHeA7+ziPXPWqJd
	 /aM1YPcjSWcrqPDO+r+JIDPsxsF6nxJC7Q9lTH9wTbR4FUkJDwHgPHhpsJuRf6goxjg6D
	 u9pAyVyBnBZNVRvCDfuFo0QZf+WFFMXX+uZ9SP3NS2Z+rKte3MAuhyP98oK1b20w6DGeE
	 5TmdZcjz8d1KHUMBNHUGfU9fSp7mOVZL4p+1aLgOPyL6KlXUJVl9sh5Eyxp0/sM8SU4B4
	 mk2KZPQ7mQxLZt3oGlcvuQNHSel0rG6lvTcD+/kyYyA7KdPJbkjMuU1MNRUSPB6NKdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUEgVJCa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EB2606A320
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 20:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8EB2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUEgVJCa
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso2090559241.3
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 12:43:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798231438; cv=none;
        d=google.com; s=arc-20260327;
        b=ntBBlXjliO+r/XvRaYSN6DGPh2x6/aqn3UeUA6aD6pqReyypaaMpZmrDcu+fnrWbWY
         N5ii9BSfsZlw70y/n+DFNjcMxyv17SKwvynJJ5/Ehs7lhG9HRceAD4dzLDdi0awzwc/9
         MIICWa+zrQWLtpGBOXEAD6xi4t+efidT4S8slkvVDx8j47YuLTYOhJo5JKNBv5t8o5o/
         UYgZfDSY6Dh53GSyOpb9cgDyZfILYmOEI0GjxfXXzeUXoVgvGe3fyVoHRw/3QG6ah4F0
         ZrhiL4NS8owh/Wb44q7ezBhIfELyhaUu8KSXcWhOjTF79ZAVAqh95G6ByRtFFX8cvL3p
         mpsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=1+0BFSZOsfWokjL+/UkG9Z6Zd8KFi7CHeX9wOtqWgCs=;
        fh=IiP+0kvacrHrV0Zczz1+7T0++jdhqLqwWj2kVQKXI1Y=;
        b=dXKlhvNOvCayZoKJZKb4IQ5GvJvo4xYihHq6K/Iiapy4HELFccrPYm5TbXo3fmdFrk
         AjljRM+uEgc9XJFfIsPnOSIUZEFD8uMVB5hYI4PbbKg6P9Jj5D0hImCSACS8X62TtcSC
         WgpKWYf4+4M9tFT2XXTEEfo2q7G6jUaUtcsvr6ZtLlqoJpnVcwIU+9Ys52D0dSFKeQwX
         9Z8Hmi2xYJztkIVOkWcBG5rtM9k6/RdF6gTYmLs74SYS+lHbZqnk3nP3GyHpT1a3B4KX
         22/P4WjvGaIKWqLaampxMpshGlsmpqJCPv6rQNkXp319tpDCxcm1ATAd1eE8PQxDCABI
         QHlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798231438; x=1798836238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1+0BFSZOsfWokjL+/UkG9Z6Zd8KFi7CHeX9wOtqWgCs=;
        b=jUEgVJCaFFCMMz3jBVQe4izckjM+xF4kH63+XjB04fwvxKlBIyTZbRpoE7boRB6IsG
         u68q7rH8YIa1S1tA0ucG37RGyMVE6qFhbDrRKEbLzx+L6agTHE0iPxrjSt0wJPD32ec7
         uvYaIDNsCa7GzfR5XlsUHFiZf+1xOVhMH6zj+hfRwlHu7qjsWyfGWkqs6YAd4gzvZnDO
         DSUgT1IMD/oPrXUdHOrSs5NsfvQwMBs6fWbJ3w4cq8oL1gMox661xu/2ZtkvoGzbH4X1
         t3fx4kR+Wvr8pyEZ86uj5IRkHRa465T7NJ4aai6W/4zTNXFxSawLuVuyEarU5kIoQJi2
         1kNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798231438; x=1798836238;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1+0BFSZOsfWokjL+/UkG9Z6Zd8KFi7CHeX9wOtqWgCs=;
        b=L9xnurh0rC3m8IbDRc0wLlifte6G7JgjCIkLv2p+GHX0yUoTPibvF6HUsSq2I6DWG3
         vISoJZmxS9bNdmjtPR8lbfYMKFMMJzTHbAmxr2NvKg5BvOhcJ8ZKm8uZg6B29BFmIP/a
         94g5NkHjpwghu7YnUTL0n/t1vBmq9Hy2HZc5Xh/+JWGCKt8WJQJICH9FfLfpHkHdhMze
         sCVAqo5C+9KZqEyVWSaUP6SlINoF81i2WV7y4Mc87c3bDJxh27jjJTR0nv3sTqxO1CGG
         YWsWxBpu5UADTaXN6F91GSvR7jKVGOtFAmuvMH/iKjSNkA1XvT4SBl5RyJEiPocy6Jk8
         O9IA==
X-Forwarded-Encrypted: i=1; AL+hErFLZc9JPVTtKd64GAbfSYS2nD6KPy6Gx+BRWSsuAZfKUVcgVy3CuUa+OjyLtBL55JGAYOZnHINKbRC+@vger.kernel.org
X-Gm-Message-State: AB4q+uF8ZZQiGbw69Btp1sR/KJyDHlsy3WpnuC3QxsEpg7MNSOiagIqv
	GZTCKHgDAagcljzVJKnGS6LbCPZh+hIEKUueQJK3Nzo5ODfBRJwg6Muk/yHrsCS69GyJeNyYJzt
	hojsWXy45KjVMqoQ0iSDASFgSBoLmHII=
X-Gm-Gg: AZFdTZdF6mrQm4UbHS1z+gZe7JhUAxg36eyp/AOCVrzKUvnLbgtyO5V4zG15tb7vB+J
	XZKyK2TNbBA6NrLK6vc23GHCbF0DRE+gTxuF71MBXm5f3pk1KJ73khTBEW8ClCSWUQvRGdKwnTX
	tYIWT/gv2+kVDKNzEky1mnztHxx+KZx9FQEDvLTt5imkO75bd+k1uM2q4krQ8T/+X8u0WslJmCq
	KCyg4Tr4UcpN539Tbn+vhofOC7R5d7nHTAljxYRWdtx6Sp06Nimd2UHnnFD8xUq2QHYSdzKnhRH
	qhVttUeX0nxJIZrfDsZ+868Voc2S2n0FD77u1nk2OTyCP2qtFkafouXI2BnDsm0o/d4ktQ0p2hv
	ypAYo5IY273DSrw9q2luZcq23hplrlw3m4TS7j1G0ydjrA5loYULLrlHqPWKs43cIMNoLuc+h+E
	SDdPAwZt2wDQxS3LMoPVRKDNm6PhrAk7tjnCtiHUj7woyCNWyCKRLMfQ48AA==
X-Received: by 2002:a05:6102:5688:b0:7db:27ad:6ce4 with SMTP id
 ada2fe7eead31-7ddc00abe8bmr4587139137.34.1798231438341; Fri, 25 Dec 2026
 12:43:58 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 25 Dec 2026 15:43:57 -0500
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
In-Reply-To: <f4e32627-7390-4de1-8ed4-bd8995d3d60e@web.de>
References: <20261225024641.786815-8-mauriziocasciano7@gmail.com> <f4e32627-7390-4de1-8ed4-bd8995d3d60e@web.de>
Date: Fri, 25 Dec 2026 15:43:57 -0500
X-Gm-Features: Aa3M54q1d8HT-FtcHW2XzIAVxZR0dGMclB1gan9TFgphzSvEilZReG70I-KKGj0
Message-ID: <CAO7O_xg9Lv9DQ_4BiT_U02n5bSXChyP2=PcdiD0yRgts6GDHpA@mail.gmail.com>
Subject: Re: [PATCH v8 07/10] ASoC: rt5677: Provide a bias path for headset buttons
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org, 
	Mark Brown <broonie@kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
	kernel-janitors@vger.kernel.org, Bard Liao <yung-chuan.liao@linux.intel.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, Cezary Rojewski <cezary.rojewski@intel.com>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
	Kai Vehmanen <kai.vehmanen@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Oder Chiou <oder_chiou@realtek.com>, 
	=?UTF-8?Q?P=C3=A9ter_Ujfalusi?= <peter.ujfalusi@linux.intel.com>, 
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, Takashi Iwai <tiwai@suse.com>, 
	Yauhen Kharuzhy <jekhor@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Markus,

Nothing prevents using a guard for dsp_mode_lock here.

The optional DAPM sync needs to complete before acquiring
dsp_mode_lock, as the PREPARE callback also takes that lock.

Moving the register checks into a separate helper using
guard(mutex) would preserve the locking order and simplify
the error paths.

This observation still applies to v10. Thanks for pointing
it out.

With Best Regards,
Maurizio Casciano

On Fri, 25 Dec 2026 20:36:40 +0100, Markus Elfring
<Markus.Elfring@web.de> wrote:
> =E2=80=A6
> > +++ b/sound/soc/codecs/rt5677.c
> =E2=80=A6
> > +static int rt5677_finish_vref(struct rt5677_priv *rt5677)
> > +{
> =E2=80=A6
> > +	guard(mutex)(&rt5677->dsp_mode_lock);
> > +	if (READ_ONCE(rt5677->cache_restore_pending))
> > +		return -EBUSY;
> =E2=80=A6
> +	return ret;
> > +}
> =E2=80=A6
> > +int rt5677_check_headset_bias(struct snd_soc_component *component, boo=
l repair)
> > +{
> =E2=80=A6
> > +	mutex_lock(&rt5677->dsp_mode_lock);
> > +	if (rt5677->is_dsp_mode) {
> > +		ret =3D 1;
> > +		goto out;
> >  	}
> =E2=80=A6
> > +out:
> > +	mutex_unlock(&rt5677->dsp_mode_lock);
> > +	snd_soc_dapm_mutex_unlock(dapm);
> > +	return ret;
> > +}
> =E2=80=A6
>
> What did hinder the application of lock guards at any more source code pl=
aces?
>
> Regards,
> Markus
