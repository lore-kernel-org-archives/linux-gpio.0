Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122979;
	b=U9Pk6W6k1eguXiw/LoknVkKAHxJ6v/0OiIGwF6L6WiAZ86ry6JQdIBzRcA+BeTgh/UZP
	 0J6WoVn91nkSVUgWqKrmn1uWSFypb2TbqKmGMMel1y9v8AJ8lkNk7jkTdZB5Swu3II7Ui
	 WMwFvsQMxcIT6HRIYml+pr54n32IYOuAmPCG7+fQ5dNH0zmUgQJ09CzTCpRG7moQenaUT
	 QU/8vHUDQ2KCm5WLdydqo3c4U2IYgUZEvozMgGH3txVjtkkw2zHca/CfXbmOGphe3secu
	 CN3bMuwVBqyM599RgTDt4Mmxm+5NrMPQw7eGxbkzIzqgvaJWh1wYNuM47x3olkJKm5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gp+U2Ox/oWZ/SmnA5uSwtvCCEIuG8XepVNUAdGCwxvI=;
	b=kB4JrFj6Z26gYcEUmjvwotMGPFVduk4kI4wMumGLz2xFfGOIA2ExUUdJK5SutEgPL9UO
	 M1O++fEyH5lML+c8qaRhsc8flvyyH47i6MPmO190Eeut7C7MA4GEa3mMC6cSpXL+rJWyy
	 eZdT5DEFlf/nyPolO8rA+suGWvdMU7XpxcLRu63dF+ZvmLGOCe+CEYSFzF8Y64qiM6qUw
	 T6P1t26Fzz8xg9ZIr1L0l7kpGI4G6yjpEjISpaawuhCw0y9w4KOZztiGY4oIg29UXwAwl
	 5GY+b5vicq8YkK4vD9JlOXJghupm7v3PSs0L/5dufmPyG1hWyUARy7NPWvEMbGEENcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbA0EmJ6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF099606A335
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 11:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF099606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbA0EmJ6
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db5e13b0cso10663428d50.3
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 03:02:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122978; cv=none;
        d=google.com; s=arc-20260327;
        b=LA7Rc+pv2QDYFCwyISlHqwLPp2et5EU1kLB0119n16LSFnWEFUi1y2xz6G5axrzNB7
         E1rO/0ai5L9gQ+h9D/rCPRLhHAackv9KKrg/xkAPDEwW8Bk59If/oB6fLLK5Tjv0BgFp
         kLUx+qc6ng8PdmXQ73YTFSf315uBTM8F95tYcCHCYaiWxAPi0xCjv5CS5uIfMuqX8QKt
         ODtfPQ7GyTuMXGViqMhUkPeMCYUPPHvQLodZFj0Fo3wC1SH6OIwfC6E6Q8iok6SqqNa6
         U/kXxKewtEKh/v0BGwa/GOtb5mdbTt+yhnPRYWJOdPAeA4ZoiHMw9JnLUjMsIf8lsOok
         NoCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gp+U2Ox/oWZ/SmnA5uSwtvCCEIuG8XepVNUAdGCwxvI=;
        fh=8gRg10839RlKiBccqqtlgUttM5B5uaO1x/Epn7Z6Sh8=;
        b=f1FNX1E3p/aIyszkalVJdgUE0EFIP89+7UpncrRaUkm+Fmb+v2jpwPCQJfAtf+tTIz
         TIuLXkjRL2IfYwqpFBwBAAMj8BuMM1D+RvbzgSsNrv4uxBrrrhMT9aGLWm2btDxU2BXm
         jyWL6LBVI6jkpL6ia9OzFKI91HMh3C7fcpt7Ou0WDoBzPyc4R/4DDyGTANnUsGH7fiCB
         rlIqXlzLiQZ5Ui88hNHTvKXLWWTpdKK3t2yb/zFPATGg6mUK6vGb2LlGz/a5+fTobyWI
         9UQXEEmj609EE1JwGSwM903dSN/fkFo33HO5XHzFScB2ymRx+iqnbMSh5eQwEYwvv3GD
         YImA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122978; x=1796727778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gp+U2Ox/oWZ/SmnA5uSwtvCCEIuG8XepVNUAdGCwxvI=;
        b=MbA0EmJ6SqlAY9Sz/XKzDJdANYdPLOOkzA6EbEJ/V9P2xA3OmdLCQDv3RdUwcJpcSS
         Ofh9Who8lwazBtwYwl3p6QGHjLAvANVOxdT0i6MQX/h29ms5mm89/GNVB2ljRC9xtI5q
         0CdBXUJ5rvkvlWsGm0genyeubL/8ilTEHH9C4P8zZqVtYo20/ZoT37G0P2zNvXsFvOj0
         p5sE0eA23mQ/qa9sHMbp8QRWzLsZGqvzEh7bkawzbUewPuxXm6vbTRQpV4N6p0h4+apY
         4OO1ZzOwGB8asHCGkXm1mj6ldlFUJxZ/LcPoW4/tn18GFSiS4VVnX6GFn4qcdDcCVRnH
         dvZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122978; x=1796727778;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gp+U2Ox/oWZ/SmnA5uSwtvCCEIuG8XepVNUAdGCwxvI=;
        b=k0JDm8WB6C4WGumHLWQM/RKEAjG3rLKa3c5X6rCSGzL/6f7fCJk2av6nqL6Vl0mc+q
         odf7Oq9meR5MZ16JhPKXCx15BZTcjwd0r8G7aVKIi6xrEp8GotFHwoGqPocFI/9WGH4G
         h6NsAD8wPzE6EertO5Zv1Ep4Ji/TenHX/XAE0mFNdV38TpE77+VhESsMjsMLP++M/Pwm
         7f5hR36CGnmfYegyzUETSw+afj53bxpn4NeCgIO183Lw4WJrY/cWPUS83aE/IcWY3wbQ
         y+fYlW0CGNVK0iensJoR2Iw9lRUREXWifeF/C/MhCkmk6eU/JnCxBjC7htE1uk7dJRy2
         +cHg==
X-Forwarded-Encrypted: i=1; AL+hErHN9M7X2C+N2XPVYs0uzo3TzeTQqpCRVvJzzpwj1c/OCSWrPRHysypXgRLM7sEnqMlrxmNcYubczkR4@vger.kernel.org
X-Gm-Message-State: APuU4Z9z41nMilJ4nZZ4tpQZx8FFpPzRhQNN4fttycsvTHVFWCQ6E9pD
	Okocjh5He4YkSrhrJtVNH0Znq5CiG72Qe971NArHB1V7eG5Bll8qDhFjQwOgZvUgYuGtWRbJfjf
	AnzxhOMvQuICrdlQlWkf0+DACJYwoB5Y=
X-Gm-Gg: AZFdTZf7SczBmaDdFk+XhaQ4u2WO77uFID+8MF+xjdQaFnDDds5kcaUFBmEsFHSB5Wc
	L3SWlLso4pXbslQxJ4mi9guzP08k8Ap6Bd9faykRW2497tgqaBBrmJwf0fGWiYflAZM2KJN+roc
	IGr1ImSOUbqF1V0Sbu2bRYPrhxzMbXQ3+cs08oYQQFSVycM0Vvi8b2s0+hU5F3l5+cvIgaHSVZU
	wp7PNVv4SOZn9yha2uq0woxHpHwIzDCHm2cqWKdFbd3RuCJn28WT0KDfAUrAoWYs5lPXQMRuqMy
	5wDvOOuhwjmSXLtVG3rci4ob8+kUELN/87ZMhLHxryGeJzVQD/yA5iTfsAoDwdiKB8vGmQHorcA
	heGiksUU3Qibar7H6L+bjMLzDrsM3nXmKux9Qxfi/k4yfKY3R/m2xkhsTwqWOLO/kDkqyHGXQRn
	DyZbj8Bk3enDy5VQdLFiY7ub9DgptdX6NkxQP6WDEyyIlOBbpdUs+CmJo3ZnhrboxPFjaTnBjv9
	+8xH1zc5x9SE1buo9KWPrSeZ/yJnWWhQxGo0llwNXQmzxCzwh6EtDuw8E5nzg==
X-Received: by 2002:a05:690e:47c8:10b0:67c:3a93:628d with SMTP id
 956f58d0204a3-67df442315fmr8213298d50.26.1796122977886; Tue, 01 Dec 2026
 03:02:57 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120165908.3204369-1-shubham.paralikar@mediatek.com>
 <CAD++jLn2znz5gRT9DENbzrnwD9ZaB6QaKAH0Zeao7Oe_uSrrJQ@mail.gmail.com> <20261201104214.GX953667@black.igk.intel.com>
In-Reply-To: <20261201104214.GX953667@black.igk.intel.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Tue, 1 Dec 2026 13:02:20 +0200
X-Gm-Features: Aa3M54rxH9-yr4vow5s0f03sKz-EcMdlpr6lbnWpUZKs-GT-7K5lK-ZANPwwmF0
Message-ID: <CAHp75VcuZwh9_VGbX5vaDDARPS+Uwuy3C79PtN9qtW2J5mTYXg@mail.gmail.com>
Subject: Re: [PATCH v4 0/1] pinctrl: mediatek: Add MT8901/MT8971 ACPI driver
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Shubham Paralikar <shubham.paralikar@mediatek.com>, 
	Andy Shevchenko <andy@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Sean Wang <sean.wang@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Arnab.Layek@mediatek.com, 
	Fred-WY.Chen@mediatek.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:42=E2=80=AFPM Mika Westerberg
<mika.westerberg@linux.intel.com> wrote:
> On Mon, Nov 30, 2026 at 10:52:11PM +0100, Linus Walleij wrote:
> > On Fri, Nov 20, 2026 at 5:59=E2=80=AFPM Shubham Paralikar
> > <shubham.paralikar@mediatek.com> wrote:
> >
> > > MT8901 and MT8971 boot with ACPI firmware and both describe their
> > > GPIO/pinctrl controller with the same _HID, NVDA9221. The existing
> > > MediaTek Paris pinctrl drivers only probe from devicetree, so neither
> > > SoC gets pin control, GPIOs or EINT interrupts.
> > >
> > > This patch adds pinctrl-mtk-acpi, a small ACPI probe helper for Paris
> > > pin controllers, and two SoC drivers on top of it, pinctrl-mt8901 and
> > > pinctrl-mt8971. Each driver matches NVDA9221 and passes its own SoC
> > > data to the helper, which reads the "ChipId" from the controller's
> > > vendor _DSD and returns -ENODEV when the device belongs to the other
> > > SoC, so the matching driver binds.
> > >
> > > It also extends the shared Paris, common-v2 and EINT code for ACPI an=
d
> > > for these SoCs: resources mapped by index, ACPI _AEI event interrupts=
,
> > > fixed-stride pin register layouts (MT8971), skip-listed EINTs (MT8971
> > > PROCHOT), wake-event EINTs, EINT-only virtual GPIOs and bus-hold bias=
.
> > >
> > > v4 reworks the driver structure following AngeloGioacchino's review o=
f
> > > v3 and fixes the problems reported by the Sashiko AI review of v3. Th=
e
> > > full changelog is in the patch.
> > >
> > > Known issue: MT8971 suspend behaviour of EINT215 (PROCHOT, owned by
> > > firmware) is still under investigation.
> >
> > Interesting. It would be great if the ACPI experts (Andy, Mika) could
> > have a quick look at it at least.
>
> I looked at the pinctrl-mtk-acpi.c parts and one thing that stands out is
> the custom _DSD parsing. MediaTek really should be using the device
> property UUID but if that's not possible (e.g the systems are shipped out
> there already to customers) then you should add them to
> drivers/acpi/property.c::prp_guids[] table (as a separate patch) and then
> use the regular device property functions to parse it. Then you may
> possibly get rid of the pinctrl-mtk-acpi.c completely.

Thanks, Mika!
I would urge MediaTek to admit that they made a mistake with that and
they have to fix it in the next version of firmware / platform.


--=20
With Best Regards,
Andy Shevchenko
