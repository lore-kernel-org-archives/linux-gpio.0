Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796973602;
	b=ilmBE68oe0Ocmwl6LVYMZ/+GT8Pyz1rw9sxh0Z5TN1JXbqiZiFHDpSpDxcXSpRPJxPvg
	 os95UsHcmOJzvwx9iVNEYKbVrnx7hKmof/ZOOLqgC3NR6nCSCJEDHIxYBCrfbxbQ3Ay74
	 2pjmBeEU1cTJgNFbucETNXxwPfFRat4Vi6y9tl6UDYHlCEeHsAi7HF/m90N2gwxmlRXY0
	 Nxco5l3Z1bfHGTEiEa8Z3+s1aHrWTaqxJ4rp72jnGbK73mrAs7zwEMv/zLdMBdnQSIi6M
	 WAxCISOlwJHSpyBoeKpiRok8APAXBeKM//aymAor6g4+VkNXGBczWHMPl1FXxYtjmlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7TFy/lGra8zRKWnayI6/5JUsYnEy2yS23Hp97lOJi80=;
	b=G0CYpzCgh9tc8uhAN+NXLhvmeLj78iyscG+YtOxi+EkRWlv+SZRSRaQQOKNYwTeDvuCz
	 7hfFupCPIsEnAK2cuQ2fnX5j5GVrqNRZjpsIa3UZ33BRuXbIdN6ZqKSlEJiBxeEaMk3TV
	 ULeGMjTawPrugeXVFTEXzjMkFYX3rBvnF34romOzrVPPkDIR11esphs4QbH1k5GwBznzu
	 ngtywQVnUp4tTA4lxS6IMgdkrpHBlc7hW0mrPaO6ZFKGRPL7lfy297YKNTwI5Y151/W4C
	 GxBof0PAlStMWLjSKFj+MHLatUo48ngbkutxy4iVaGVJVNl53NS1hn1F2hNAJOebZIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNzmSqrL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A23BD606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 07:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A23BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNzmSqrL
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so436571a12.2
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 23:20:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796973600; cv=none;
        d=google.com; s=arc-20260327;
        b=WmzyzGpWul8kGsD7pBwFj47qT6QZ4IlO8mc5tIrYrjeCpiy0//Hw5zkcKbj4XOsImH
         4z/9c3XTQekN9WroZ/fYDtMru5a8rR4wA/8yQ3lcm2eYqa/QSoaQ94jZniOHXDlsYpIl
         +s32np9lGk8xNP4z0xX+RS3I2OR1eZdOt2DG8S18gdUTuBNuPwDnXn2c//v7EBHvs9Jp
         dwyDU9+PKdx8ax9TVGEP70MJ/bmL5Mx+EH/jP9LPLaFrJJhUgZv1UHjik2hXG+CjQokB
         PXojhUDHX/JukN8B0RaY8e7q0NKagVk6wpES6lAaGedseGYxoAyHda+sGBfPp5k/Hpy4
         TQKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7TFy/lGra8zRKWnayI6/5JUsYnEy2yS23Hp97lOJi80=;
        fh=CGoBjMyNlEfxhG2VNAjujOvC1SVcTC/EzH/p4Ym32Qg=;
        b=CX/ae05oueMFTvEhp95KEyVNIyXy1J9YfhrwE1wMGkkHINNU4PEtIPNGC1JnyKh0+2
         lToZhHRyWTMDZncui6rGXtx88oj9fzWzdq2sBor8djsuj8teb2c49Qjd0lYbIfbb/97b
         uGpQyx6LCugZ5JV+jU+YWP0yrGiptaP6D9A+uweUZMiXeUhAzL6UHKUYwkIco4Dpsm1M
         0a1Cs85nzHL4ugsu8qgXToArujwm1rdgQ3wo2ZHFHh6GRd/G94aSRQM1lXgng+MHL9h7
         RQlaoi4YxurTjwzsr+Zmvv78THFXtuN08LnxZVxBg+Omm204N61yb8IiLacAwVaR+mbr
         Ol7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973600; x=1797578400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7TFy/lGra8zRKWnayI6/5JUsYnEy2yS23Hp97lOJi80=;
        b=GNzmSqrLsX7q19gDbaNqnMyFE3cEaflNtNO+QBPATagZSTcwP8rbH+7OL+c2SrrQZU
         fSkX2+rnmqmSqMQEBAEyOfM75e0wNPThRWyRs3DUcFO7ski8qcsmZG5CPbAB4sn8rao9
         /lywHlFKxqJgyFD1GavAtiSYzxgHMCKPkwQ1ciPRB8nOAnjLSULSP3djFYYCzvonn9vT
         ZuizhZqggxyAks9C6+x9VZep+RjXb6bhlMxUidmtGYxAebM85PY/5pt5jfu68PT6uUvQ
         OGSipXq1qfbmcfLn/IRG/kcGvVi/9gJFp326hRKIo/fjzVR5ujlnkYhrveyZ0fR9vIRJ
         H3rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973600; x=1797578400;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7TFy/lGra8zRKWnayI6/5JUsYnEy2yS23Hp97lOJi80=;
        b=v3qYJ39PDyAWEJoqesC2pN0YoLbplG2Bb2kEsShTiLggzVJBgoCG02bHJmr/WT9/rO
         t+q8J+0rj2YPcucAWDxFD3zNd7B3GX/tp4/ZiwFNoyo0Kv17byak7scwaxQedwXuJ0aV
         WANSmVB/Fi00HhjIcRp2+haSGp8GhbHOv1GP3US1N2qv2Y8FAfBIbq0ZcokrY+tH+2UJ
         4BaQZYYUEhnSBHOY5Bvvi9AmuZ315PRbkzqlITePl5iPFyl05wzcAh9egloA/GK53iEh
         uuzjmwljoPBBcXHc2mvziVHQHbkSO3p1o7CE6DkdopP/HHtXb//KqTj+gnYfrcmk2t+p
         4e1A==
X-Forwarded-Encrypted: i=1; AL+hErE9DkCW/4aTn5NZrumrP206Ky9gN13gX5biD/MgMhovAZ8Hlt1BZ992/WVhWRv5ao4V9SfAGLz5fPaf@vger.kernel.org
X-Gm-Message-State: AB4q+uEXCssAt5h4KrA3pDv1ODe+xamBfQloXim/OV71LNf47grsHrcf
	SCQc+uPam2tT8hOMejM9a7x2XbyxNIZolzMFB2K7pk1vccvCr5cU4+gq0/TCHraWHRddB/8aj+v
	ZABa7QC9L7PzA6SFTYeI4lOSyBa1L6Oyv8sOfZhM=
X-Gm-Gg: AZFdTZeBibuniAbeUX9AK1EZ5yIZD+SDi+0hgHJiv8gTJ2tvDZtZsv0rEKp4NARl9E7
	eMozKfVa02R47GipNczFi/zEAKUQSVetHRpndpHF3Xkaz9dr04a9njClVVdpZnFk/gAhycVmFoz
	IXyeb/Bg5f+0P1i10dbBMtFYjgEB84MShIF1KSSwO28jQF6XJGYv8WzuesIPFZwq24N09g+winV
	RsRRXVFEhQQGBJJnwO4E9tRAawAIM291re57/cSutWf3bysCMFycMa+mPZylKig4ZjxFUfz3ona
	jxvzI7/U1p7Y7WeTSBiOfwtmzyNLwmWpdLb6StI1cVohRDHTGA9U5fUQ4wGmebt4xwlGKNldp67
	2R6+LuBGJyOAcbIK61JDQZl3GZByXEu5+W6u8
X-Received: by 2002:a05:6402:a6ca:20b0:6b8:a236:2eaf with SMTP id
 4fb4d7f45d1cf-6c168d61bfamr700700a12.1.1796973599933; Thu, 10 Dec 2026
 23:19:59 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210185707.1506443-1-flavra@baylibre.com>
In-Reply-To: <20261210185707.1506443-1-flavra@baylibre.com>
From: Dmitry Mastykin <mastichi@gmail.com>
Date: Fri, 11 Dec 2026 10:19:47 +0300
X-Gm-Features: Aa3M54rQoeqBD2mfEXOPbb0SLfrj-j60lFWujlKnE9SVE8K6wntnGaP_Fc2sOXg
Message-ID: <CALieaeeV=SsSUVjLxaqm4aWKNyexhj8dypuETmB0DqKBZtBOJw@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: mcp23s08: Protect temporary masking from
 concurrent enable/disable
To: Francesco Lavra <flavra@baylibre.com>
Cc: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Looks good to me, thank you!
Reviewed-by: Dmitry Mastykin <mastichi@gmail.com>

On Thu, Dec 10, 2026 at 9:57=E2=80=AFPM Francesco Lavra <flavra@baylibre.co=
m> wrote:
>
> In mcp23s08_irq(), the code that restores the set of enabled interrupts
> after temporary masking can potentially use a stale GPINTEN snapshot.
> Although the save/mask and restore each happen under mcp->lock, the handl=
er
> releases that mutex before calling the nested handlers and reacquires it
> afterwards. During this unlocked interval, an IRQ mask or unmask operatio=
n
> can acquire the same mutex and change GPINTEN. Writing the original gpint=
en
> here then overwrites that change.
> Add a `irq_enable` field to struct mcp23s08, and always use this field
> under mcp->lock when modifying the hardware mask; in mcp23s08_irq(), remo=
ve
> the gpinten local variable which is made redundant by mcp->irq_enable.
>
> Fixes: 7b0671b97f08 ("pinctrl: mcp23s08: Get rid of spurious level interr=
upts")
> Signed-off-by: Francesco Lavra <flavra@baylibre.com>
> ---
> Changes from v1 (https://lore.kernel.org/linux-gpio/20261127105346.729300=
-1-flavra@baylibre.com/T/):
> - moved assignment of enabled_interrupts variable before unlocking the
>   mutex (Sashiko)
>
>  drivers/pinctrl/pinctrl-mcp23s08.c | 13 ++++++-------
>  drivers/pinctrl/pinctrl-mcp23s08.h |  1 +
>  2 files changed, 7 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/pinctrl/pinctrl-mcp23s08.c b/drivers/pinctrl/pinctrl=
-mcp23s08.c
> index cc668f84bf8b..a062e2d3c48a 100644
> --- a/drivers/pinctrl/pinctrl-mcp23s08.c
> +++ b/drivers/pinctrl/pinctrl-mcp23s08.c
> @@ -362,7 +362,7 @@ mcp23s08_direction_output(struct gpio_chip *chip, uns=
igned offset, int value)
>  static irqreturn_t mcp23s08_irq(int irq, void *data)
>  {
>         struct mcp23s08 *mcp =3D data;
> -       int intcap, intcon, intf, i, gpio, gpio_orig, intcap_mask, defval=
, gpinten;
> +       int intcap, intcon, intf, i, gpio, gpio_orig, intcap_mask, defval=
;
>         bool need_unmask =3D false;
>         unsigned long int enabled_interrupts;
>         unsigned int child_irq;
> @@ -381,16 +381,13 @@ static irqreturn_t mcp23s08_irq(int irq, void *data=
)
>         if (mcp_read(mcp, MCP_INTCON, &intcon))
>                 goto unlock;
>
> -       if (mcp_read(mcp, MCP_GPINTEN, &gpinten))
> -               goto unlock;
> -
>         if (mcp_read(mcp, MCP_DEFVAL, &defval))
>                 goto unlock;
>
>         /* Mask level interrupts to avoid their immediate reactivation af=
ter clearing */
>         if (intcon) {
>                 need_unmask =3D true;
> -               if (mcp_write(mcp, MCP_GPINTEN, gpinten & ~intcon))
> +               if (mcp_write(mcp, MCP_GPINTEN, mcp->irq_enable & ~intcon=
))
>                         goto unlock;
>         }
>
> @@ -403,13 +400,13 @@ static irqreturn_t mcp23s08_irq(int irq, void *data=
)
>
>         gpio_orig =3D mcp->cached_gpio;
>         mcp->cached_gpio =3D gpio;
> +       enabled_interrupts =3D mcp->irq_enable;
>         mutex_unlock(&mcp->lock);
>
>         dev_dbg(mcp->chip.parent,
>                 "intcap 0x%04X intf 0x%04X gpio_orig 0x%04X gpio 0x%04X\n=
",
>                 intcap, intf, gpio_orig, gpio);
>
> -       enabled_interrupts =3D gpinten;
>         for_each_set_bit(i, &enabled_interrupts, mcp->chip.ngpio) {
>                 /*
>                  * We must check all of the inputs with enabled interrupt=
s
> @@ -468,7 +465,7 @@ static irqreturn_t mcp23s08_irq(int irq, void *data)
>
>  unlock:
>         if (need_unmask)
> -               if (mcp_write(mcp, MCP_GPINTEN, gpinten))
> +               if (mcp_write(mcp, MCP_GPINTEN, mcp->irq_enable))
>                         dev_err(mcp->chip.parent, "can't unmask GPINTEN\n=
");
>
>         mutex_unlock(&mcp->lock);
> @@ -481,6 +478,7 @@ static void mcp23s08_irq_mask(struct irq_data *data)
>         struct mcp23s08 *mcp =3D gpiochip_get_data(gc);
>         unsigned int pos =3D irqd_to_hwirq(data);
>
> +       mcp->irq_enable &=3D ~BIT(pos);
>         mcp_set_bit(mcp, MCP_GPINTEN, pos, false);
>         gpiochip_disable_irq(gc, pos);
>  }
> @@ -492,6 +490,7 @@ static void mcp23s08_irq_unmask(struct irq_data *data=
)
>         unsigned int pos =3D irqd_to_hwirq(data);
>
>         gpiochip_enable_irq(gc, pos);
> +       mcp->irq_enable |=3D BIT(pos);
>         mcp_set_bit(mcp, MCP_GPINTEN, pos, true);
>  }
>
> diff --git a/drivers/pinctrl/pinctrl-mcp23s08.h b/drivers/pinctrl/pinctrl=
-mcp23s08.h
> index 105bce9e0f50..a29e67f5df46 100644
> --- a/drivers/pinctrl/pinctrl-mcp23s08.h
> +++ b/drivers/pinctrl/pinctrl-mcp23s08.h
> @@ -37,6 +37,7 @@ struct mcp23s08 {
>
>         u16                     irq_rise;
>         u16                     irq_fall;
> +       u16                     irq_enable;
>         int                     irq;
>         bool                    irq_controller;
>         int                     cached_gpio;
> --
> 2.39.5
>
