Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037518;
	b=jWCuMrKauyRBZL7CqJRjyr47ZSrSqmZKL67clRLx1Y35H9iJl9MvziMbd2GX0rUZKi08
	 xRJuHgm028zEl8cy6A0MDvUs8dc47SbqS2iTrnJlJulCdJ40zUXSpT4we8soKLzt7XOIj
	 7DWD3ODfc+dgLxNnxHP2OO0Q8HLj2BzJRAautyHTxPPl3rdhZbmZIY4Zd2oMr6wijrBs6
	 pljHUEX19+xenia4fEHB/fJK2FLlxNqGWLXwNfZDJUGbXLgWm83mdvwB+ewDYUbgvp5QR
	 ZLnJX93UPyQhkb8BgG6+jjZAGOdD2ppnCOjxhHN+CoiMyt0PYfWCKNZNnD9UIYjfzDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037518;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aTYHh6FCD2HglRLMVjzTWxsbSuAhfENuldPaXvOXv7o=;
	b=coelIXvc2H3O5RbBMO3xU8AITmbxPL0AfyNYsAnjzGCr6z726pNyxI/ISUzUey5AVY/t
	 il7OyR/ITqbAg+voRMAlYTbkvNHVSUGQ4Bt2p1pRdEBIuAbOWETv8vAyqWlYPnkq6UeMg
	 LXe5KbPai3zJY+KBJJZhiOmozfvWV+s22JK1vFgOvqbbj61Bl+0A29T9g5aXyRVR/OLqc
	 Ne8iCdG73tvDnaaU7mGPC0Ao9do1hDP59tTyKTWckHZhdRWqa7fiI+Rb1S6mc8ZDtAuWS
	 PG3UDmh3vI6yxVt4x5cjwCwDafdxfZP762+Mw7kBIzpTY5Fo5waIvN6Rn8498c0lJtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1LfqiW4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E348F606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 23 Dec 2026 14:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1LfqiW4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 911EE1F000E4
	for <linux-gpio@vger.kernel.org>; Wed, 23 Dec 2026 14:51:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037517;
	bh=aTYHh6FCD2HglRLMVjzTWxsbSuAhfENuldPaXvOXv7o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=e1LfqiW4S8MqHR7AKgtRtgm3z8NO8sIH2TKOnpIHc26qdK3xKXX7KF8775eyiaCZW
	 8qtqdDZL3S17lDkItloX+dwHaSH+ITZ3kSAhV5qDkpeG1O9mCQmRZIGcNLvq4wqrly
	 usZGyQ1bM9YgGAPi8CO9ZuPKkV/KwlLVJNyu3tlDlN+mFfhnZpmWQ7CTHttxTBEFav
	 iwJ16UenJRGbYM47QSYUzwrdHQeOsLH6dToBxWqcz1U3VCs14pfu8oH/eeNXQ8w4jn
	 izmcRBKddFEkN3aavywobwsOlSCK/cchCih7cHRjy9xeYpoLds8utMeSVwdNApFopi
	 wfi0vui2eB1Nw==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3bc6a51ef9cso17036161fa.3
        for <linux-gpio@vger.kernel.org>; Wed, 23 Dec 2026 06:51:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErErvEv1yCe+nF+W+lXvEyx4RGTv9ntGcMLk0yq4MW0itQx+DUyrHuq6EUQzvVLgNWfDObOEk0ByCp+y@vger.kernel.org
X-Gm-Message-State: AB4q+uG6/f9Dwip3VKF7jIb37cgFQ7/6fPNADVWv2R7iyxMko8UkgPv5
	D4leRmCs5cMnwPsQ6cdD8DvlGSCclfO76UdjwmPJ2ExrGJBtWB5Op2QxCoSiTfG2ukFHg2oigaO
	/gMheAkjBoL9Wu2i4t4+CnRpT5PEgSL0=
X-Received: by 2002:a05:651c:981:b0:3ae:bb4:ce29 with SMTP id
 38308e7fff4ca-3c253589925mr15317421fa.6.1798037516356; Wed, 23 Dec 2026
 06:51:56 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-rt-gpio-nomadik-v1-0-20f2845369c3@bootlin.com> <20261218-rt-gpio-nomadik-v1-2-20f2845369c3@bootlin.com>
In-Reply-To: <20261218-rt-gpio-nomadik-v1-2-20f2845369c3@bootlin.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 23 Dec 2026 15:51:44 +0100
X-Gmail-Original-Message-ID: <CAD++jL=NMsMoO-fWQ6d1s3FaiJ5mkwJjychtq1tBnQYE-zgXxg@mail.gmail.com>
X-Gm-Features: Aa3M54qfrfkBxL12m8IfZjwpasljts0vYVEpV_MBSYVI0Vlc7CmYXaIFsKk4fWI
Message-ID: <CAD++jL=NMsMoO-fWQ6d1s3FaiJ5mkwJjychtq1tBnQYE-zgXxg@mail.gmail.com>
Subject: Re: [PATCH 2/2] gpio: nomadik: only take the sleep mode lock if there
 is a sleep mode
To: =?UTF-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 6:51=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:

> nmk_gpio_slpm_lock is a static spinlock which serialises accesses to
> some registers. Those registers are for sleep mode and wakeup config.
>
> The EyeQ5 platform doesn't have those features but it still grabs the
> spinlock anyway. This causes trouble on PREEMPT_RT kernels which cannot
> have sleeping spinlocks in irq_chip callbacks. The lock in question is
> acquired in nmk_gpio_irq_maskunmask(), which is used by irq_chip
> callbacks irq_mask, irq_unmask, irq_shutdown and irq_startup.
>
> Make the nmk_gpio_slpm_lock spinlock optional by putting its pointer in
> match data for st,nomadik-gpio but not for mobileye,eyeq5-gpio.
>
> Also, nmk_gpio_slpm_lock is moved from pinctrl-nomadik to gpio-nomadik.
> The goal is simpler code: pinctrl-nomadik cannot be compiled if
> gpio-nomadik isn't because PINCTRL_NOMADIK selects GPIO_NOMADIK.
> The reverse is not guaranteed. That way we can drop the #ifdef and only
> define it once.
>
> If Nomadik/U8500 platforms want RT support, this won't be enough.
> It only helps the EyeQ5 platform.
>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
