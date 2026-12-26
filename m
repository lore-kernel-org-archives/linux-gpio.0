Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798307498;
	b=B5HgpPT4esHdzEVkNMyDsb+4JkS+DMFviKUP/6yVy6CCFieuBy7Wry6fyHUnBd+q8aI6
	 7sqCutimlABeHe0K28tEufuPmoZzFYcAASNvPyaWlXPZ9xwkuseY6l9TZCodjXVPl9plH
	 sdqyQNqok/nz7wBIezpJJPuFsDDBsdJ3XZjjOrxATIYsI5Lv1eWbgJTNXnIeyLAjB4IgB
	 XgEM58jBW7H1WaKE5u/tLvgGhFugt+6xX0wv7v1Met8vxulH5EPzoVwK+SHQE6w32zkF7
	 5SFv1iVywDItOQxU0EhOxXTdH5F863ntsrIJsjmVv/eN/YiKvsvXskNpNzKw5p/wIug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pAAw1PdUtox01b5BDqQ430wJhdiPWosFnDmgsIF+CrA=;
	b=o//UVNAhhdFK0mhOWIRmvDFFJXB7CjWmy4EqGiHKHl1yo5/2eb9c0Jp73CwMHFZw65ak
	 j1EIYAZqODvvzIYqiPk8mlGfzK9Q+ASpEdwHIUtfJlRRNSuED4Mh1aCqRSJhKmhk7TQ+e
	 1Itmvr39u3UyQIyDDYTSYBPOmIWlL3Zrf+VqSYst8Ab6mtBqCdFiq8iReskAMITMbaCvk
	 ppdClulCUJRHEdIhFnSRbG56IKeiKP2k9JJIBYtTAKBFvUhuT/85FmMeEyGHxxfZ57Qow
	 KB3aWpXj78R2mRaLYiRz4mXMXYcNtX0wIvDGWN4j24NVcw73yeOSTPiM3bCDj8NruLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEBNlSUm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DF7606A320
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 17:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1DF7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEBNlSUm
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f1c5dd24fcso1384275e0c.3
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 09:51:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798307497; cv=none;
        d=google.com; s=arc-20260327;
        b=KLB6BwU0F0QnzsGjAk7k0jtlCfPpPMQK+tNfn4eR4IHm3JTRNanx0Z7GFWCxH8lTXf
         bFKJRyveNHUeeYZSyVklWmOV4NXZbvmklsOv9b3wsVzHnl/RRjEwdaAudPCuCoHu8ce6
         pkJaprokxDdgYzGWsd60a4eTee+OEektdcsWqe/jtNHxAPL5hNJ0LWR/ALc+E0NDRH2t
         MLIhu1SHZmDyEvMwDZR7UlFTX47X18C9sDwJN7E4lhrE0IXVHJ4r9/yGvleQFNLn792h
         HIOD040sTYD4OXfaaoQB8mu0ptzvBaW2vShd15Xd8aIoGw30qR7JxObj0RbIxvDj0RdN
         Cmdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=pAAw1PdUtox01b5BDqQ430wJhdiPWosFnDmgsIF+CrA=;
        fh=QeJ6valGD9AX4j0FXNto1ccbYGj4i7TB2ml7pXcrQZU=;
        b=RCf/UPEhrmne0z64y8mXBf4PJCE9IoFGdHeL/GtC+DiNzIxG+qhud+qwTaJTmurNtW
         nQLogrACSlrmgMZIqmedgB3MlMq5yMjWlv4BB9adQ7U85MdKyJblmQW6zSXMVopZQCMU
         0+INXs4VOoJ/N3E/3oJgVCsw6Om0wkg25ZuD/3qztYpIboioZnoKFjt3w/nVLg+oJWB2
         aEceXslF+p0OoAfj9bBveFjyfzUo/jI0xXI/OjTR6pmokmExieb3CCdH4wKlwFN49Se+
         SXOouQ55RAWPJzih+AwJW5TYbD/Z5UWWq1gWM7SKFIkHAs5ien+WYm7ycwU68hROkR3/
         5S+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307497; x=1798912297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pAAw1PdUtox01b5BDqQ430wJhdiPWosFnDmgsIF+CrA=;
        b=lEBNlSUmEBTWHKe4mgPpTpb2H6Q0X+7tYpy4pqYPrigfE2gYvQ7iv7b8vF8afUGIgQ
         D/xnJkU287crkTE8SmkPa/1F/aNDpiRa9YmY2v5RrXkVFu3baVqeUBlNeixGzVngk+2M
         Tfqpg/SMtfRuDpiVswG2idKDEmRXg+q4zlNumCwF0cQSvEqCTm23AaSftW4CeFNhGZ4J
         drWFWwuMHDdPTX+FyOnxlH45nHuQsBrfuQD3ahNd4DkZVpfQtKR7IrCjGIJVLRVwHGwe
         NCekimW99P0yyOzeh5L8labWmBJVcIA7Soq3k8Zr7F1KFOT1EvOWopPnPu94hbuTzlxH
         +lGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307497; x=1798912297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pAAw1PdUtox01b5BDqQ430wJhdiPWosFnDmgsIF+CrA=;
        b=mRuV0+Oc7I/XwhRbScfd03u0QORzERRARkdoD2kG6s0fZFzPT8t/ReFnCsXUiHK+DA
         Vhint871eDxme4lh6P0T4THijq4etGifdh4uCP/nQUzv/+0EIQIFsYj6DukR1YCWOwhh
         D1J+opsmSGBsmbusi12XXWG+kaMXP0NL/7HFyvpYU6ckED5S0aiITWjjYR9WepA9TlXO
         4eMAdeGA6qW0p0OD09fBRBl9NRMOlyfD1UEFox+k4HOqKjgzBdpSno63BBt4Jx8o2zJp
         AkjaYRi66wL+gcv/Uz+7onVcN+rwZhwp98+1m78RgDZGO4vOCKm9tUGzzQ+9/KcNuyZ2
         p39w==
X-Forwarded-Encrypted: i=1; AL+hErHSye/Lrlxl5hhbMZ7B0iMjZ/B8X1sPRrKyNEFzQ9mHc+YpI7iqtCpnQ880DsA88oQUFJBzK8JLN78d@vger.kernel.org
X-Gm-Message-State: AB4q+uHLfQY+d0fSMKhOlx7T9m0+MUgh8WeSYr4iUSXvs34MyLjrWGN/
	stnUxOx76Qz4j+CAZ6PEh9qDmr0H8fA8lAgab5KCwNnLCizdiGCQuKbwgJeRMYKq5+2IaTSpkMy
	cAaXiTmxqe53IFfDlB6COh0dlM8Uxlag=
X-Gm-Gg: AZFdTZdoA8sxYjtzStGJJQFqxj1GawWci/41NOsDCiBYCyWarOTy3PQsT5nb57pouwv
	fgLeSWtDa3epayUUck4YgVDVFthInP2zu8LEHX7JWmywfVl5vkWBBrcMNrzufS9K/MmOleT61OF
	t2/rSee2GAUS7N0vW5BUb0mpePyL9fHLoMli1TBRO6RY3eO4c3FaULyJrdl5rwYp2KcH5rFZlh3
	9vdC//DPpZRVubXn4ULegGiiWfQ6v4Zjlmg7TdhVK+Q3qCWSGXRzbv8mNdyssXY9qW9pCTCpx8V
	n991vH3nJ+3+Q2TcMrSNmFiYTUOg/ztIE2moSFHly4pboZxsyZsRk4WyBp0AN8zfwBPUEe3w0Wu
	scfKx2SxTMpxBr1ljVBYqFyO9QARCkHN2Lzqhen9P9OW4xWjyZIBty1cAxgAbuW7UobZe9d0Q0W
	+653CnAWc1a1LhzMh5P2PlVtiTZ2t4jSZn8ufK
X-Received: by 2002:a05:6122:e225:b0:5f0:42e1:d0b3 with SMTP id
 71dfb90a1353d-5f1f4b88ad3mr4057414e0c.11.1798307496571; Sat, 26 Dec 2026
 09:51:36 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 26 Dec 2026 17:51:36 +0000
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
In-Reply-To: <1664d06f-f20b-4c36-a05c-cb4162163be7@web.de>
References: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
 <20261226120410.773986-8-mauriziocasciano7@gmail.com> <1664d06f-f20b-4c36-a05c-cb4162163be7@web.de>
Date: Sat, 26 Dec 2026 17:51:36 +0000
X-Gm-Features: Aa3M54ol-cRQuH3sNnTNwJk0e_htsUYhao4sBr4mPKfF8v8jckpCuoFZ_h3TSaU
Message-ID: <CAO7O_xi+73T=1uVwhvQrt7TARAqL10sfFWXdBx11cmE0aU0dbw@mail.gmail.com>
Subject: Re: [PATCH v14 07/11] ASoC: rt5677: Provide a bias path for headset buttons
To: Markus Elfring <Markus.Elfring@web.de>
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

Yes, I think a shared DAPM guard would be useful beyond RT5677.
For example, adau17x1_setup_firmware() takes the DAPM mutex and
uses a common unlock label for several error paths. A scoped guard
would let those paths return directly.

Both RT5677 users pass a struct snd_soc_dapm_context * and use the
runtime locking subclass. A shared guard for that case could wrap
snd_soc_dapm_mutex_lock() and snd_soc_dapm_mutex_unlock() to
preserve the existing lockdep annotation. It would not cover callers
that need the root subclass.

I'd keep the guard local in this series and propose the shared
helper separately with a second codec user, so the common API and
its callers can be reviewed together. Would that approach make
sense to you?

With Best Regards,
Maurizio Casciano

On Sat, 26 Dec 2026 18:20:12 +0100, Markus Elfring
<Markus.Elfring@web.de> wrote:
> =E2=80=A6
> > +++ b/sound/soc/codecs/rt5677.c
> =E2=80=A6
> > +DEFINE_GUARD(rt5677_dapm_mutex, struct snd_soc_dapm_context *,
> > +	     snd_soc_dapm_mutex_lock(_T), snd_soc_dapm_mutex_unlock(_T))
>
> =E2=80=A6
>
> Can a similar macro call become helpful for further software components?
> https://elixir.bootlin.com/linux/v7.4/A/ident/snd_soc_dapm_mutex_lock
>
> Regards,
> Markus
