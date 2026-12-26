Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.217.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798281817;
	b=HKgIty0ryL8brIW/nE49HPJ53+tWplXvw6MfL/RtD1DTG3oNiuVNZJLZcG3zCtjLhSOK
	 jJ2xwpOzULw3fTbIi37oI4ipHIOdrNSpSQ+DMZwM9vcuAbhwVagQHMOExPbcdCtNJkCLZ
	 T2pyf8M/wN/v09ld31lVpHY283UmZou9DJ14f6Z78xUY73U2FOstWY7JAD96vIAqvQnOZ
	 DhzCI7Ad0J59IFkswr5klRNseccEbZvoBQknf66HFgDeirl3lvWjzfQHkmlfEo+576gdC
	 ttn7oF44Yx/pTWWCiGfcAh1aPOfg49LKHU1McaUJl5B9kI9AY0z7cENOYaLTpAKvEXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EJ43RB6w3O5umiZd6eByf9kOptVcLPxyT1dggzHwbHQ=;
	b=uClSvIrZiYl1oucd7/TvBPJD339JAw4fin+FQYgKOwnTSjrwGOcGpeo9gTxF96eW0o+0
	 mjVua53QIsKA7tj5jg0MIN8HQhjUxuk9xfRRpVbL5bJeaUSNK0du//cMKd0rBWgejh9aL
	 3caRlHKLb8wxpthZp8IGnIiUO1F+eUsSNxMWpD5/56cLAFrZKkbbST5x5mLoitnoK35Ca
	 R9HWeI0/EFq9U0Gf2B04O2M3se+UmQkpdp4+NwjQXiG2+kijKoOn5vWAiAe0VqkaMtmar
	 ezqctae+gTsR07c9dIWTXQSv/hFmXYiP65gkZytGa5bozTtjHh1Wq11r/e4GvZM2vMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qU0CWQ0+;
	arc=fail smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B644606A320
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 10:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B644606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qU0CWQ0+
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7ddc89edaebso913162137.2
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 02:43:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798281816; cv=none;
        d=google.com; s=arc-20260327;
        b=mYTg67ZLUw9sYzdz/czS+ahPFbWGNmPgWDNdJRUpibNlThBeLl/KuE6cWY5PaK3EwI
         uQwfVJyQ2AeXn9oXxZbb5V0/59WuWG1yE6e0/j+t4VQuCA6nGVyPBLzsGiPtu+DL6Vad
         8vdKIP+w5KEK2oVUyRmCMZJgWwX2yn40PZDxRhY+n7HtQ6oZ/+3/yk1rVigetMYQyB4V
         L+V2B5rNFS6FFWaMkvz129feD5sG2SzsUquVSHOduckEETHZjocDHm99ToosjtUFBwnl
         G9XO7JFyDFs+GbnJEv5VXEecyzKwzRVpxBHCogUO//Q7sVAK3Lph3Z5JgLE1Yv7XBg9r
         Bghg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=EJ43RB6w3O5umiZd6eByf9kOptVcLPxyT1dggzHwbHQ=;
        fh=KtloTe6UqpA0JNreEy/H424re2tllD8BCKHLbml42e8=;
        b=m3qC519Vf8RtQzLEpRX/g5Plms+tyNkn8gGZ+rwCiCpUG6NfT8M3UUztVZUAHxvN9L
         jqbp8IpP1K9wtsDEflkQZ3c7NqPAa80JeUW5io2Pyp99lv+bR2elpydrAZr7m5R7n3hm
         SCFMFPZE1k48zvRg8c45fit3zxmtsez6yiileUYtAGVxnE8b6cvTUXwrfh6N0FmMIP2l
         BF5TGJcsITSsRjuQfSTX3tYw7eJ8sEaAzBpUs5nkIm1n4IJWoQnJcU59PM1DgPGBmBOV
         EN3/AAU74+kjhu8fwiPqPl1hTVTQmNT6+sxzpxOiwJ0SM1/VqW+NTKZLN0dI/IdLgJW1
         Ebww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798281816; x=1798886616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EJ43RB6w3O5umiZd6eByf9kOptVcLPxyT1dggzHwbHQ=;
        b=qU0CWQ0+M2R1htb1cMnzU2TF+4Ma6YD5pJCS6E8yrTsnJoO4VkDpNk+e4a9EBOL4eh
         VSQ195fmDuB9u7KVhMZz7WZ4YQwktiivp8FDM9P+H0DJ8C4t7e24W44kyaNDziSgO5xw
         voKm6N+3hgp38Rfd56hsLCXTitYlLzBN/rHe9dvkYq0AxGxN8PoLaPtQ61cTjLx9+su+
         X5ijMntKqgoPPNPSFd+vb3ixbDxUSRr3k63oiikcbAoJawdCLs2hL7nYTMh1tebRLmo0
         gPIF33zz4k9w2EYh6AkOeyN8qTVWy+OFzuuuIqlRhqYV8ZIQx00DgC1QXjXAGMMrHpVT
         ZyrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798281816; x=1798886616;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EJ43RB6w3O5umiZd6eByf9kOptVcLPxyT1dggzHwbHQ=;
        b=c1X2wsQoHI6Hq/8cyJ2jzQAkJaNabEvfThT209A02SXMCrwPq2uadMRDCSpKhlNhMs
         hMGgMWO0+rD/DbElwe6uwJORJZ0TKU+g71zCknxR2Se0ODwd84njk8ua2InDZKV2dgja
         kpXI5DHHhitTzfjPMtkSN7ZrT8v1ISdYmp4tpsCHlJ3XZ0UlcUyc1LKiI16fN15jpnJJ
         0UACc5b0VyKKiM+F/X1XEPXfSLuiWApM/sv9ecLjPSjshOSXcrlmBDmTyem4lagEYCzL
         fZ4+7uRhB8uWperZvx1PWRgI6WDDlZFLmms9ACZdXCMLjZ3FsBlXB33uPnOWvrx5jnks
         s8pg==
X-Forwarded-Encrypted: i=1; AL+hErFMU0GGa7ufprqkuhw/5Y/3KcFVJjFQh+/LlCBKMtCwXUSYh0hdqgAl3WXGk/H8+oiRC17BPEhjlPuH@vger.kernel.org
X-Gm-Message-State: AB4q+uE6UVgMhwyaS5hEIKxTAQ2ij0xUgd9bcu9KXhL2791K82pBrFP3
	wDN2e7slqzzrgpY8Eo/CzBujtYbitMf0WL6R2VmxA69A+YnC473eJD3RNPcCdTOx7ifJrKGnOG9
	osN+8DIyVJiq1h4kLRNsnYHJyUt/C5Q0=
X-Gm-Gg: AZFdTZfOqguUwA48jv6jaiWsiQGjWQfI+O/ArHmSZ4t7OURo8LxS2ma+M/D0A8+9LCi
	Ikwx1Rifk8kk+YPjNdsHJ3HrSm3Y2coFAD2TODd3Syii+bNIoC8F4n5qwtP17nLuapvFIl0V4i4
	ovrzwv3eGM3RKz5+IrAkpTrz2HQLX6pXRPYpBxOjUem7Gn4G8YKsfZN3/bAb7FYMxToQAvNepge
	z4Mrqwq/GAGja6OpT9DOJxz6VCFyTaD6FqqSIAGK9pSRBCMNBTOcfZPMzJ4PL4Xf44lEo05ka8H
	OZ02JcCDnC9Wz6HBW8wUprVKbC5I8v3riR3/Z1llgJt1GVDEPlXQ18WE0ndjj+CZ6ngeED5DI6I
	0GneRJJaqXc4ppBfrtrgFWItGi8X1/VRKSkogOfIL9akm6mMxkUk5t0EGCpTE5XS9QfeGxDyU/z
	aZ/pUI0+xUeivrtdmhVOhS3B1sp9yp0UyBJZUe
X-Received: by 2002:a05:6102:b10:b0:7a1:f980:e934 with SMTP id
 ada2fe7eead31-7ddc000cf69mr4031611137.16.1798281815903; Sat, 26 Dec 2026
 02:43:35 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 26 Dec 2026 10:43:35 +0000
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
In-Reply-To: <584d94cf-05f0-4b78-b830-09f326eb5e15@web.de>
References: <20261226001341.211005-8-mauriziocasciano7@gmail.com> <584d94cf-05f0-4b78-b830-09f326eb5e15@web.de>
Date: Sat, 26 Dec 2026 10:43:35 +0000
X-Gm-Features: Aa3M54raqdillVV3euSYp9SxNebOd_QPVaUKCc-NEb9u74M4FDqSISilwklszKM
Message-ID: <CAO7O_xj2BN4j-Ltr0-=zM=F3C9DFR99uzFA-DJxy0Dg5F6THnQ@mail.gmail.com>
Subject: Re: [PATCH v13 07/10] ASoC: rt5677: Provide a bias path for headset buttons
To: Markus.Elfring@web.de
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org, 
	broonie@kernel.org, linux-kernel@vger.kernel.org, 
	kernel-janitors@vger.kernel.org, yung-chuan.liao@linux.intel.com, 
	brgl@kernel.org, cezary.rojewski@intel.com, dmitry.torokhov@gmail.com, 
	perex@perex.cz, kai.vehmanen@linux.intel.com, lgirdwood@gmail.com, 
	linusw@kernel.org, oder_chiou@realtek.com, peter.ujfalusi@linux.intel.com, 
	pierre-louis.bossart@linux.dev, tiwai@suse.com, jekhor@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Markus,

Yes, a dedicated DAPM guard would let rt5677_set_dsp_vad() return
directly if snd_soc_dapm_sync_unlocked() fails.

snd_soc_card_dapm_mutex_lock() uses mutex_lock_nested() with
SND_SOC_DAPM_CLASS_RUNTIME. I'll wrap snd_soc_dapm_mutex_lock()
and snd_soc_dapm_mutex_unlock() in a local DEFINE_GUARD() to
preserve that lockdep subclass, following the pattern used for
snd_soc_card_mutex in sound/soc/soc-pcm.c.

I'll keep dsp_mode_lock inside the DAPM guard and acquire it only
after the sync, since the PREPARE callback also takes that lock.

Thanks for the suggestion.

With Best Regards,
Maurizio Casciano

On Sat, 26 Dec 2026 11:30:16 +0100, Markus Elfring
<Markus.Elfring@web.de> wrote:
> =E2=80=A6
> > +++ b/sound/soc/codecs/rt5677.c
> =E2=80=A6
> > +static int rt5677_set_dsp_vad(struct snd_soc_component *component, boo=
l on)
> >  {
> =E2=80=A6
> > +	/* Complete outstanding DAPM changes before requesting VAD. */
> > +	snd_soc_dapm_mutex_lock(dapm);
> > +	if (on) {
> =E2=80=A6
> > +	}
> > +	scoped_guard(mutex, &rt5677->dsp_mode_lock) {
> > +		rt5677->dsp_vad_en_request =3D on;
> > +		rt5677->dsp_vad_en =3D on;
> > +		mod_delayed_work(system_percpu_wq, &rt5677->dsp_work, 0);
> > +	}
> > +	snd_soc_dapm_mutex_unlock(dapm);
> > +	return 0;
> > +}
> =E2=80=A6
>
> Can another lock guard become relevant for such a function (or macro) cal=
l pair?
> https://elixir.bootlin.com/linux/v7.4/source/include/sound/soc.h#L1476-L1=
481
>
> Regards,
> Markus
