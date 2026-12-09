Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834340;
	b=00+2wQlFo+VhB0yvEMUT8PAIjQ/4b8OReAPXuR9/Xc1HM+aXX7rDh7q7wt6FKowdOsDt
	 fOG2P79weFqdQ+okZDYrFz8P2GVRFV0O/ksnDOcDI24IzCuW+MMax7qonika87bhFdRY3
	 tNhNMYoLl5wApB6I4+9cCQTJu39Rrs8MFrn3qlzqGy/9JNlLqVadxWD+Vsfx0OLujBtuN
	 zJos+BOTFzfKq4/E0VUVjFjlc+8m1Ey65o7/9oVNTqDQsAbhSkPeuqm+Xb8g3lDf6jEiM
	 DKKVaFIXnxDX33yPgZBENQG4HCXZJIrhfMAJS7vwicdQU2zgsH0blRihtYmt8qncC4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=igz2mJwVjF615ifDXsgGTyL+nR/+NkxA1F3ZD+5XVaU=;
	b=KB7iK5Mvj2REpQpHGJws6bV8dcYVughz3DVS9rdYnWRR+Rl10rxpzSdYj3Z0195V6ajl
	 Ho8WD7tHMn0p6U0oHwRXW1E2+wYrceT9726bY6OwtSNPlDvEgu9HJmcz47sWX+ETV1Qkz
	 26NrQD1CIMpqFuiYkBjQfaaUgvraxUVyxdBOjBpBHNGKJLm82lxBGFRSKqjC5dTGP4JkK
	 eR8VyoWEZBH/yZcNYAAph5l18ZPVrY9HXRiOPNz/dwBqSEhsVRDg+J+G35bB9dcr+Td0Z
	 4HR4wJfgDES4Vj3mtpbYw/DDZ+mBfGowUHa2+2qz4L7yUMAMsiHXzzGNgWdjtNdzubQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTo5fJYR;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F287606A696
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 16:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F287606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTo5fJYR
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso11534595e9.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 08:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796834339; x=1797439139; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=igz2mJwVjF615ifDXsgGTyL+nR/+NkxA1F3ZD+5XVaU=;
        b=iTo5fJYRGaAnrrMncffAiEEj8ONTiroBRmy04JOCtxKSDtKFQ/31LB5jvfzCFc5o8M
         0RXwvr1i0xVxjN02cykTWX0IAfYKX+YQ6TOKcQ0rnJDL6Bo+vZlHlnRKEB3RyCcQ2Llb
         BdF9W7WzRnHzYQDCSBi0Lo90OaA/uaAv55cYbfiu3ej2I7GTvTk5MOSU51pty/33oHR4
         IxFGyy5hzywYyeCIvGwwbbHvRdjVq67OOTS/BWjWKMqpWKhSc3VD4mnkF23ESRBix5s9
         EufPfts6wjK45/Q3GPPjn8eDOEYD2OGQ85XMVhUPulTeME3Vj3dpJplhlJYK7gnA9geJ
         SVzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834339; x=1797439139;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=igz2mJwVjF615ifDXsgGTyL+nR/+NkxA1F3ZD+5XVaU=;
        b=1RZhSBNZuXpICIWngw0UYpA1tRhVPhyORiw3q3Shnm8K8WfAjBrFcynwjWRlqv9Iv+
         gLO8T5u3JFS04WCpLBQALZS/efzLl3OGUo0nwTFTFn5Wk7Kof+XYlxaE4b6GSklkQC4W
         63de72twgQjDH3guD1LyLIkSsI8gBJCgysGdf0uTBe3LRq5SGwNw80szggQ3okqyVKZx
         rUIl5kPK+zUbdJJgpNuYFwTAn6Ze9cDaEm/yX67Y44iEnV2S91N3zfbkXEfYX/qOHZSq
         vmlzX6wxfrt0NtmRSk1cnZQ2E8uvrYBWmq/D+ryqJPfXKHcQyKfyl4udg+1RO6HNtlpg
         xShA==
X-Forwarded-Encrypted: i=1; AL+hErEcU/ae9DR/LVpX9DJ7zP0TmQlLPCHLnBdwRb80Pqj9HFyGehb5iFmt6wr/prMitYnDGD3JOH1ubHQk@vger.kernel.org
X-Gm-Message-State: APuU4Z9pQa9qsD2xuOOxJ2Qgew9XCl9Y5EzKCkqkUyJqlvV0lvGtOd+9
	7OEuyB1DCi1yRgxCvhat1URoq8oH9Y8/OXkCIYiQ+MFIDSbI+Q/lMbujmhtMZBOl
X-Gm-Gg: AZFdTZf2NrTc7pi+WWZqzgVBdrv5eqR8i36xe1iB9VMRVKwELaosct5X54JSl/DUbTU
	1Xr8jQ/YFD4Azv51yZJsrEFrwcsNXGZTwcomb3gRhtI0PN4s9R+v/MrkzO5U8hjmwbW/kz0ulUA
	qYWg/d2fvpNPT9GvGsIU74ZFH6IOOMoYkrnnUvuMofBOsZSINSsyeJl4MTHHORsz6rp4BDIMWnH
	AKD+FywKvzLaTPwVEyDH5mDq2FEZCEKWd7by2qQS+jRLrGmem8Ch39TR8n2UY1QWmSseOdeXEQ3
	qGr1mCqw17YKhOOms/010N3feVUNSA6JEPyn389VYUwMSyl5xuEH1OH2eg/sWlwKLAGIalp/LM+
	BibNhdIRBXmB9JBEP2rHWE2h2Yw+GyFQQZ9ExaPZyjcOhw9m5JXifRxQ2SJohvBWihkg3+/wE8U
	auJ4QBn3A8JXj4S90js3x3nYI3vQzNlzxXGL2t4DaPZQPg/9hLn5Z/ZE/aSgXigOlTDUaK1lGeK
	/LWX5e4usAoS6Mv/Wrdd++fF04Tmo8bx8Tu/VbpI7OzR2nY4UwA22/debQJZu2eKnKAZ1BG7ehe
	eJF4A1zdOQPdVanNKSNoeqA+I7O2olQtA13uLHnk/6g9aKAaLnjsoVqJiC5rhfYJYepVL0ZzZV+
	Qb3HcUdCdI4L8BpEuy49fEEv6gcyBWPvvTYRy5TnT9O0AJ9xupoehcst0i40unDzgdZ2B1xMPfZ
	wai7snIBu6mqoB6nAxiVAb27YQcxQ1lOq329G5nNzhsnfMnmiDg4w1GlwopWY3RqkB4Va+yFk4d
	e0c21p7XrRolamAUCALh2hGwpkJfed2S2bW4HGOJ9IK7K19AQUw+vkcfc8HGD6bWg==
X-Received: by 2002:a05:600c:8b56:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bc0ed447dfmr66342465e9.30.1796834338563;
        Wed, 09 Dec 2026 08:38:58 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5d60sm7822270f8f.16.2026.12.09.08.38.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:38:58 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Linus Walleij <linusw@kernel.org>, Chen-Yu Tsai <wens@kernel.org>
Cc: Paul Kocialkowski <paulk@sys-base.io>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-gpio@vger.kernel.org, Andre Przywara <andre.przywara@arm.com>
Subject: Re: [PATCH v2] pinctrl: sunxi: Implement function_is_gpio
Date: Wed, 09 Dec 2026 17:38:57 +0100
Message-ID: <cQ-tPVhYRU2bL40NujAbmw@gmail.com>
In-Reply-To: <20261205114659.1111076-1-wens@kernel.org>
References: <20261205114659.1111076-1-wens@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne sobota, 5. december 2026 ob 12:46:58 Srednjeevropski standardni =C4=8Da=
s je Chen-Yu Tsai napisal(a):
> From: Paul Kocialkowski <paulk@sys-base.io>
>=20
> The function_is_gpio pinmux op allows the core to find out whether a
> GPIO can be safely requested from a pinctrl property and requested as a
> GPIO at the same time.
>=20
> This is especially useful to request a GPIO with a particular drive
> strength, which would otherwise not be possible on strict sunxi pin
> controllers.
>=20
> Match the "gpio_in" and "gpio_out" function names explicitly.
>=20
> Signed-off-by: Paul Kocialkowski <paulk@sys-base.io>
> [wens@kernel.org: Match explicit function names]
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
> Changes since v1:
> - Match explicit function names
> - Link to v1:
>   https://lore.kernel.org/r/20260517171405.3697469-1-paulk@sys-base.io
> ---
>  drivers/pinctrl/sunxi/pinctrl-sunxi.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>=20
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.c b/drivers/pinctrl/sunx=
i/pinctrl-sunxi.c
> index bf4ec4665e2b..4c37769d4226 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> @@ -828,6 +828,15 @@ static int sunxi_pmx_get_func_groups(struct pinctrl_=
dev *pctldev,
>  	return 0;
>  }
> =20
> +static bool sunxi_pmx_function_is_gpio(struct pinctrl_dev *pctldev,
> +				       unsigned int function)
> +{
> +	struct sunxi_pinctrl *pctl =3D pinctrl_dev_get_drvdata(pctldev);
> +	const char *name =3D pctl->functions[function].name;
> +
> +	return !strcmp(name, "gpio_in") || !strcmp(name, "gpio_out");
> +}
> +
>  static void sunxi_pmx_set(struct pinctrl_dev *pctldev,
>  				 unsigned pin,
>  				 u8 config)
> @@ -974,6 +983,7 @@ static const struct pinmux_ops sunxi_pmx_ops =3D {
>  	.get_functions_count	=3D sunxi_pmx_get_funcs_cnt,
>  	.get_function_name	=3D sunxi_pmx_get_func_name,
>  	.get_function_groups	=3D sunxi_pmx_get_func_groups,
> +	.function_is_gpio	=3D sunxi_pmx_function_is_gpio,
>  	.set_mux		=3D sunxi_pmx_set_mux,
>  	.gpio_set_direction	=3D sunxi_pmx_gpio_set_direction,
>  	.request		=3D sunxi_pmx_request,
>=20




