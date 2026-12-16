Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797459770;
	b=bGg/JBm6io+Vwd5PPxGKrEljfScsra7mWONJNPisf1rdv1nWI0uFGFriT5c0jq2j5B9J
	 6FR8AJOQJgyuq+6k1U8IZpvaenFqI9Xl4hDPyZXg0lU0sXdvhq2Q+BCiYdRuzfwxs8OOl
	 J2aNA4dxJ86tuuXQ9Zg8DtVHHPk8yaFzQub3HlHPshp+lnUK0COZyGY3Y4L+NYsttIZFD
	 O3GZ6uC3xtv4ha8/AiDp5bJN3yXFal2eVBNeLCuEEF8PFdBcmbGeFIqq12wEfv+I+D5PN
	 v9pjuIGBjpB5CHrmU5D0FvHux8yzxjaWEuYw7z1BEbSHrY/ldGXqhkcwDIyPzhAIoPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=spoWmpsEoH02UuvpXBYUr/kgxesJ/oumSnla4isGOow=;
	b=pmKSPuldZBjzRuT0KZbLSUgerxznpIVDu2fL7OBdgt2LC1prZCjcG++lx349Eyv17rY5
	 XGveX+RQ2mtL0fdQkHONR+kLwjbCgkkh2jOKRY24uAfsjecr0+QLBabTMjOjl9AVI2KEp
	 saliIyU/U0m5LsgGjpLtwF+EU1lifRLhwkW/E//HmZT7mtY7mlQ5lcqjPP1W00R7Mje8G
	 00msFH93AdxgnMR/zLrPSnF+qVEQbo/365WQGzmX+lk2zFwSxQA9cdhycyMhXnZyGdfha
	 XtR8Z5zBkvI42ZSkeFo9bP+QkB18IVZT58fpEZn5hGfAJUeDgottu7KUQHbqm/uYsjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QOcia/Vr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA01606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 22:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QOcia/Vr
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so99974a12.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:22:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797459768; cv=none;
        d=google.com; s=arc-20260327;
        b=aMRUJSu16iILl04ccs0FWux2wUiekwbxMws8JENvTnyhcvL5JdYgjtAMachwBX+Iyt
         1aSvBOdv3PXovRn6L+2G2yztYXIyqBsQcEIYnQvuYzfZVQVZTjVjQ3SvLtmajbqV5wFK
         Tv1/AQCbPO9CJAVHZWNzWQPL7mNJTNp2JEHRTkIctjBkTtm/dz/SJ1Z69GREQqy2E06g
         t5bHJWexzECgrLRQIrezk/bKr7/oZL2KA13KMTGpROR0V7TKuvvki9pFpvOiNeVaBlHh
         r2xZIFCRdRHWVocgwwwXh/BiQ0IY1QtK2yiOaTG8ddgSoV+LBs5i5vpkY6buoVSqNyAk
         m/rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=spoWmpsEoH02UuvpXBYUr/kgxesJ/oumSnla4isGOow=;
        fh=X5d//q3SDd7NTblmUClGnfePeD1XWVRwi8fNuxCRpfE=;
        b=sYxHmzNTiU4vsyG7SbaIGj4Gssv15/w1/esKA1m7ncxya1xXwFSbIzDsbuUhFo1ENS
         62zdMDZ4YAwfPM1oqLiioY9cCSpi+0QUCWPsicbO16Y1cyxbthYdEFy3fL6weLbzCAJD
         K/1WpuviuE5NSuSnUDGaSOXb7hPWPaNCjcDYmr3lRa9m0faUkbOT+imJX2x5Ew4BYtlN
         kIpIwi4Qqmq/kS0Wb3ryHr+r4QuVxUVnZAn4l8byPgwy8bbPKtRE3uB2jT4ZcvVDWCET
         VzXue7f4ypEqlF06BdUFVpvdV1W0Lby5V8z8cdcOc7I77GDfLRI2MtQW+1xlCala8Vkc
         tAeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797459768; x=1798064568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=spoWmpsEoH02UuvpXBYUr/kgxesJ/oumSnla4isGOow=;
        b=QOcia/VrWe0CLtSZs5JljRODtaDDgwHuofI2KxiJ2U52kcrkaLXs5KaisCMxHM6Rrw
         F70bfeiplpdusHsAzOu83+vVpgncngddKs3dT8ZE156cYP6G89Shhi+4i7AISw7Vgt34
         qTreslesCMVco5SzCzoLN8v13FjnvQtdVO42BvPfXeH4zQ5TcD7zb2fdOFkj0zR3uZ8U
         g7UQr5C3vW8NQ6oVUxaOG9pegPncygmrpUkisfcf6Yjpl59w805X0oIEwCMFdsUjS3qj
         8W0YnPw0w6QWr4eMW7+oV1SsbdtCvF9uz0OVK0/aDduPoMIXCC0WpZLHZvrHs9AyBLuR
         fQuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797459768; x=1798064568;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=spoWmpsEoH02UuvpXBYUr/kgxesJ/oumSnla4isGOow=;
        b=RW9Oi4E+Kw6iz9XhJmRU9I8knc96OiFEO30gGKQ6tKh+xjeGQiprq6cT2G059DtDxk
         hPCnUls0JPRVQev+PU6sQ+CdjS1EJvv5UfTqWg8zqXvnMTeaIGI6OOXnAHqVV2DiNHxI
         FHr/0G4voeiLb1Nvvi0PaeljMeanIDVSVrPoKCAOPfMniPB9PuWYfDJpKsqtcB/2Tg+p
         i3wTZ5O4sszPgv6s0KY+wd0YavZyMeDIcWLPajuMc+fCWvZmNTzRd7OA1pPB6SPA/R00
         t1wKA8cdDsfNDdKGwCm81GjD+zs92d1pxozRr9LYtgMSf581uRmYXeNEbrpytmv3fI4o
         38jg==
X-Forwarded-Encrypted: i=1; AL+hErGHVB+Fmj+/Nsqg3y9OYZl2kgPiwrAYNMIRVx5shLdVgVjxCy1tMoQB6q+V/haYzXh+SlKfDYlZjWcS@vger.kernel.org
X-Gm-Message-State: AB4q+uEg2w06hkLslZVWpptH/3IXECTo/hByVhPATVhnio6dbHKyEfqN
	yP+RenZeaqRgpe1AjWQt29tdihD8ertynawsgNR7TLHOo8o/e6pE0Ho0Gj4Rb/98VtQ1a0J5aM5
	MYY6ULqwXLj2PP1GVcBx7WymtQ9Apx7Y=
X-Gm-Gg: AZFdTZedn12F3UJXEicQtZhu0leDIfL2hUi8xKCoXaOAmAvsDoSy+HFODPvXd+rIfw4
	F14vWS1cebO6uqpkVY51v4m3BwIcL+olV9f+l7VEk6Bl3aAOAmsKU7pnB6mBLzxGXYEt3TzxSqh
	0JlNf2CCSI1c5nolYYk6xO3ffA6sEf2UD0rAo0HvqYVhxno1En8tPSzlOPpl+S8rTTx9WRlq2te
	PftZgGpkcgqJS8YHnpsSgWEVmKy2sqfYrjwS9DdO/OKlg+UXNSZdmJGtcsrGqLL6ZdOOSHfco1S
	MLf/0PyWH3lMg8ymA1qeJ/JJvCQUdcUrqb6UAMH5TkXPcwQlYGkks0Pj/INUPDoMQkDUI28wm6L
	CbZXiQFBrV8Y/TAr9sZCy5qZhh8Wh7ygyVGMOQrGCqfyQXQgsKA/ZT+ubjeEp/mjJyAZnfai5hs
	ZflQ71llir8m9L6UJzjpqFKCGI7NAjtzNjhRRlq4Nnqn2HDNboGaPqUeZyjudzMAnt6NH09yzWE
	BFStf1VBOvYO8vq/w2k6uxlDhHzAKOnqAqfKSC7s0jjOsfgZiJJXBo8cjNHHKusXODhX7OtVrg7
	XdIUhQ1ClK4o+Z045E0v0/yPKO0trjg=
X-Received: by 2002:a05:6402:438b:b0:6c8:2c89:5c1a with SMTP id
 4fb4d7f45d1cf-6ca905b89f9mr779679a12.5.1797459768012; Wed, 16 Dec 2026
 14:22:48 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216020641.12973-1-rosenp@gmail.com> <CAD++jLmEsFYZLYgyR0ibMv+oD=5AUUokrOVRscBtqFu6ZqUucQ@mail.gmail.com>
In-Reply-To: <CAD++jLmEsFYZLYgyR0ibMv+oD=5AUUokrOVRscBtqFu6ZqUucQ@mail.gmail.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 16 Dec 2026 14:22:35 -0800
X-Gm-Features: Aa3M54qMqMXs_eM7YE2yxULnGxL3906qUNGwS14DuT_YxhLkTC8lBtPc0duhxsA
Message-ID: <CAKxU2N-GZxyxLb7QJmwOD9+gY20pfK4ji6Mx54HEEOqLtoVLNQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] pinctrl: armada-xp: fix and move MPP suspend/resume
To: Linus Walleij <linusw@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:33=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Wed, Dec 16, 2026 at 3:06=E2=80=AFAM Rosen Penev <rosenp@gmail.com> wr=
ote:
>
> > Patch 1 fixes the soc info lookup in the Armada XP MPP suspend/resume
> > callbacks. They read the driver data, which is the struct mvebu_pinctrl=
,
> > not the soc info. On the usual 32-bit split this makes nregs negative,
> > so the MPP registers have never been saved or restored.
> >
> > Patch 2 moves the callbacks to the noirq phase, as was done for Armada
> > 37xx. Today the pins are still muxed as reset left them when
> > resume_device_irqs() unmasks the GPIO interrupts. This came up in
> > review of a gpio-mvebu patch that moves its line configuration restore
> > to the noirq phase [1].
>
> Looking good and Sashikos ramblings are on the low so patches applied!
The Fixes: tag seems useful. Sasha Levin's bot will probably backport
it anyways but might as well add it.
>
> Thanks for fixing this Rosen.
>
> Yours,
> Linus Walleij
