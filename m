Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798284775;
	b=td8wzvtca2kdf3whR/crdbrZ1NO+CFjwcTsZF0xeoCaWFxR7HhociJecyM4baE4iJVmF
	 ZGYkJ3nRKfhm2S+hqOIWMC7YOJwXvJvDzDLh7MKb72rejdHNkh7Y9EhUfEtQEG+XjrJei
	 rxaCSIbEVdPof5QYaW2OGyVj6Fv4//tV+ueNl987b2I3goLAsThB6Uv+m8Rknyq2Sf9el
	 1c01ept9J+UD1pd5qxLlLspD4e9tFI4cfPAYr2CABnPmBi0DcWpK7KbT/fClXEHTCHZ93
	 7SFL0SiOAprORCTCUFwPdj0qVDnmgTUQLshGIYry7lRYGWSHolFZ2Y7WkbzixmovCNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=J+0F0B/xMdOJiUDB9zXI3Pc+qhgbc6j/tS8rs9/lgyo=;
	b=CTz/lCjGYeT2o1rM8SUJUJC3Tjlf/opjlxIsdTSkZDhdmVIkAWXtMxE3zc21NR6fUkt3
	 xpURcY3gene+xnZmlBlwWjv/Vz25gmsxPTobuh0dA5OcaZZQWt/yvMARIkiQTJRgzKw+v
	 8rlgPOHAB6StANDsCELY9N7DEgjCFvL3UyaG+hRIXi+siuNIKvFFbuy4zvgABZ79Wfnd4
	 C/nwoh5O7lS9TvYaZqkn2EQ9u4XZTYlzLwtLUyDaePqcCItK0RQBZYBUNaz3nCxyoZuH5
	 IgoaByzQnB5BxjUpFbwvdTy+CZq8U++6RlMicls0fODwMYRqUes4gtJCAybIU/21HDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIYKdvbV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A16606A321
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 11:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A16606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIYKdvbV
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-9a35cdd70d1so944135241.0
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 03:32:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798284774; cv=none;
        d=google.com; s=arc-20260327;
        b=EYCpmxyw9JltVzdfB9RCEfgxZfuQjq8ewBvjrjfX3peejNYa40dnnb5Ibaba5r2xWN
         jxXG2ogs9QTwrQhqWSuGanR15jSXx77w7dhiZODQkBl7oPYfgw/QtR8SxeQkJt0b1De3
         m31qgL1Lw2iILPxrEBIuwMHlOpS9vAMw5RkdudPOlv1lyvQ7BBrimK0aKB9JmvMow0YF
         1bSZxRxHrFtCFS4mqhBJjy0Rpk4jMNmerc0mFPH7/IzOouJWAa57gZVZFBQyddLJ/++C
         CP45gqMvedL3afrnVZMjnwdg61EogYj1FkeOrcUJhPQCvEyFH/47Yzm9tCK4fDornx7E
         K5jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=J+0F0B/xMdOJiUDB9zXI3Pc+qhgbc6j/tS8rs9/lgyo=;
        fh=dwhPu4iaVAARqu5vm3WYqDJiRPIWVeaKVq2z+KTYIhY=;
        b=jQ3nPZ+4Bqreq5ixmgtdZKvWoYdhsO7YEa1xmdiztMnRMpMHHD+LMyBYZPaBs4yPew
         UXX8kFf/VaBkrTy0tdO4DL5hke/v5fNAaoe54eO6t+K/rrvkbfdCy2i/VyEB5ObiPsXY
         L0MHjvexoqoRH2ZMvqmfhAdvMLaEbwGyf5BCtWWFnt+18x6xI0FRjyaOyn3wUEsquVN8
         oSU990ZTjzZj1j6yIoPV+7I3YrRfmGa+J4UFXZ2MThuyypEi1xCpl8NRp/v9s0FE2yE7
         1jWreloXPQYrMsUYfew8k1NG1N0PxbMsisutXOwKGtXiI0Um9MU8NrY530/5J+WHLzK+
         hKrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284774; x=1798889574; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J+0F0B/xMdOJiUDB9zXI3Pc+qhgbc6j/tS8rs9/lgyo=;
        b=DIYKdvbVZai7yoMDQjbAKtae388maKkCLDoB3zmeIMEUifMuFB954G/fMjDedqlR5e
         RyldrA1D1L8W+j1Eovlsu5748h+0PwbIQ18y59kj2258PbQjd7fNtLBcObzDLEfN8W2X
         pV2LxejBvdha7r/uYZyU0U5Y2nDj0g9VavSafsMTawn2T2DcUOUM2Oqu0Hh6lzJRYECz
         x4e02T7NJqCVl6AcgP2IRnXmcrnlHODPyZB0B9C4+/eK26+1heD6mU9d0bhRmLx+C5qc
         vcOknGgUuAZMf6pFZbAd0VXbyab/oouJzCM4eXzkztB0bOMW76mpshvWGAw8XUSON+t4
         gnew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284774; x=1798889574;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J+0F0B/xMdOJiUDB9zXI3Pc+qhgbc6j/tS8rs9/lgyo=;
        b=2SBTwgFw5XLCKK3RMWWEv0xMY6MvacG7PpKJM+ktj2SQBSwWSvp9bsDMNDSzJMWm04
         2ECgtqc3+OOMA2SFvLukmKiuBh7VXqimEv3dIujEVym/14G/ZIlz+Vi5bBkOxBWqeLp0
         ySo8Fw3zhQ+qUo1O0Qo0VANGdo0EKNWjYkAus8V4bMWJHMIEDWviP3DFd5P1S/TuRVbq
         +uzQyCv+OF6mZWil8MX0BxNnm03Nn/jku7Oo+ks0jUe8cgL2BCpgaO1he9msOwzf+blO
         egZWgXRlIMWeWBXcvVbZvG6nWioN9CcEwaEtxXQoNMC1bdCMO1sCLfKQp4BnnZrAWb23
         31PQ==
X-Forwarded-Encrypted: i=1; AL+hErFvAC18OGj/mhoPFqwjuiTK7w3KXcX27w0j5iIeRClkVNqrcOJhTCvKbeHS42BGx/b6iCsuEdQ2hPlF@vger.kernel.org
X-Gm-Message-State: AB4q+uElgqK+eGORq8rEqa1XsxzPcccfHwv6VSrKo/vsW4sBVxTMIOFc
	4iTUs8jJu0d+D66Pyk3oJAE0NKXaV2l3nsIgQPGEeQZSqFaRrjgiev5kvSQ9+CHb6MEELojQzid
	EWCJ35x59kvqMTdtmA3QyV85uKs5Z7Lc=
X-Gm-Gg: AZFdTZcENuiDrxF3gU4/Cf8jeKRL2lwGqk7I6bPPozZz+04dgzyXMTs/Wlqk+pLc9M+
	nKncWXi1AP/R5pNeKh6CPNvQNDCeWTibWdCk1ywhQuyNKP139gnsZKnqbjen6aQ86AEfGB2vaHy
	sGPduQS6AaiKRrGCxfpc45pgQORtCVJuc4i6sWR3orgq7rE+bXHXjRjdsjXx0g44BF59YJpT21h
	Lwgf0rci50Wk7vXHuYu/EynSo8bQVk0OXfeVrmk3xdi7Gx88EcKwAQUllrw4EBTdr+MF5SwOsYC
	Yzt4XOHKcNGAhditywT8PCAdy9ijm2/mFneK7kk/jip7ZGt1o9gGo6JhptW9/adqUCvsNVOpFPB
	lHwSr/0j5fWXpNnA6Y+KUo/o1krE633M7ZT9b+y0W1jaIY9jaQiv01q5+Xr5fdXF6ydhyn4DlBq
	OHNLiW9pixW8r7H7AT1IVQJKn+kocf1f9EyHRWd804+UE8nWQC3S8E5UYu9yA=
X-Received: by 2002:a05:6102:2c1c:b0:7d2:d45e:5c9d with SMTP id
 ada2fe7eead31-7ddbffd7947mr3652092137.13.1798284774127; Sat, 26 Dec 2026
 03:32:54 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 26 Dec 2026 11:32:53 +0000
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
In-Reply-To: <567a7129-df2b-4b63-b823-7f44b0a8c394@web.de>
References: <20261226001341.211005-8-mauriziocasciano7@gmail.com>
 <584d94cf-05f0-4b78-b830-09f326eb5e15@web.de> <CAO7O_xj2BN4j-Ltr0-=zM=F3C9DFR99uzFA-DJxy0Dg5F6THnQ@mail.gmail.com>
 <567a7129-df2b-4b63-b823-7f44b0a8c394@web.de>
Date: Sat, 26 Dec 2026 11:32:53 +0000
X-Gm-Features: Aa3M54r1hYVW7mdeScvv_yjQRJM8lKLV48cDUeoxEtCDWJFO19mZS0X-23u7HGM
Message-ID: <CAO7O_xiGigStTvCLHFOHJbXjMR65TNSDDJ3w-h5nSMu9iX=C_g@mail.gmail.com>
Subject: Re: [v13 07/10] ASoC: rt5677: Provide a bias path for headset buttons
To: Markus.Elfring@web.de
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org, 
	broonie@kernel.org, linux-kernel@vger.kernel.org, 
	kernel-janitors@vger.kernel.org, yung-chuan.liao@linux.intel.com, 
	brgl@kernel.org, cezary.rojewski@intel.com, dmitry.torokhov@gmail.com, 
	perex@perex.cz, kai.vehmanen@linux.intel.com, lgirdwood@gmail.com, 
	linusw@kernel.org, oder_chiou@realtek.com, peter.ujfalusi@linux.intel.com, 
	pierre-louis.bossart@linux.dev, tiwai@suse.com, jekhor@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Markus,

I don't see a need for another variant in this series. Both callers
pass a struct snd_soc_dapm_context * and use the runtime subclass.
The same local guard covers both. Neither caller needs the card
pointer form or the root subclass.

The firmware transfer deliberately drops the DAPM lock and takes
it again afterwards. I'd keep that handoff explicit.

With Best Regards,
Maurizio Casciano

On Sat, 26 Dec 2026 12:10:09 +0100, Markus Elfring
<Markus.Elfring@web.de> wrote:
> > Yes, a dedicated DAPM guard would let rt5677_set_dsp_vad() return
> > directly if snd_soc_dapm_sync_unlocked() fails.
> >
> > snd_soc_card_dapm_mutex_lock() uses mutex_lock_nested() with
> > SND_SOC_DAPM_CLASS_RUNTIME. I'll wrap snd_soc_dapm_mutex_lock()
> > and snd_soc_dapm_mutex_unlock() in a local DEFINE_GUARD() to
> > preserve that lockdep subclass, following the pattern used for
> > snd_soc_card_mutex in sound/soc/soc-pcm.c.
> Would there be a need to add further DEFINE_GUARD() calls for any more
> lock guard variations (to involved header files)?
>
> Regards,
> Markus
