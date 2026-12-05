Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796440373;
	b=kWd6cseRz06xBiSx4cZUtNhFGwQucfs1zb/2nXmRsV9OUjQPS5n6g7zwm8i33A+C9iM2
	 Db6qv6TT280s8nZ+52vOTQGd53maV0f3gBLp8N7L2ugbh5Lu9vYTO2/+m1DJ4Wt6WlVHH
	 CVfOS3qgIrFzuoYeXuDDt/lWNQGTXsa12mBEdgXJpGUScsWgo9rvu6/ZCw7+rcdFdPOyL
	 wHJlOzAZ4dTdAF2J43EYHyUUURQ+kElNw3OamfOC7o8Hi/lVcf/V4I2HYJ5GwBwlN3fKC
	 YlQVrNSpjsC7FV7223K/Ga8+A4NjKEKEBtHNULInrfRjqDGr20RWoVi8D/WbN1ZhZJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EmajhGSdpAGpR/jv5w+SkKhBS4xJYbESeDQ/WZRdpK8=;
	b=xfUZn0AL76H/jOiW99trM6+DQMCJmsC1cD0tSB/JIx3nBgGZIlO5ZdgpN5I2wFEQvfdj
	 GTpYGtD6zEMQLjh+igVI/wvoVf7x+OxX3Ox9fSix+T/VVkk3SlukyCS+qNH18mXvC2acN
	 DaP764cZhiKkQcTHua7Be5virsmOj5fmQfniui9B0BjWCcC+RYyS233Go7x6R8uLi5JPg
	 1BdLQv+DeBJX8EbMdxe9nTdPDFJTuiwBGSZfGFoTg9zX1PKaZDB7A9fIxcNRszHmoPjlN
	 1rKQr65MnifVH0g/xrp+bvgh5YAOh8mcUgq/mBLs01fgfM6YSfGVXxVmIBm9zG/e3LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KG8u9+tI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A556606A32D
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 03:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A556606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KG8u9+tI
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso4335808a12.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 19:12:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796440371; cv=none;
        d=google.com; s=arc-20260327;
        b=ksOKLutZQxXhrQze98t9AArZu7ABoWBHgm07ylC/9whRlbCMOsGJAQI4W0ktkQ5TKA
         JqQF2xZBOid3bExDQidfOr1dKPDliRLZB2JbN/c83QHjFGppxpt6O/GjEyNI/k1VZ+0E
         HiB+wz07AYCKg+ehoHWZ8RMmV5YZTHerU72hXRUsf72QHyQwvQLlTDnGyBzZKEAnNyPk
         10J4GOxC7dye2zqi5fLXhcvDgcqLWmnxA/ssQuUis/2TMPpH9K6cbrAOBLgtYbf5rNQI
         99bIBQkzs/pRBTSz0OfVzD9GMbu2zQO3EYmRNXhJw97a+ggmUlse5O2MTAp8MmDceHIc
         RdQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EmajhGSdpAGpR/jv5w+SkKhBS4xJYbESeDQ/WZRdpK8=;
        fh=CXZX1XwU2UaTH2yEjcwHcp+YXEXCecJVnq9feHuJZro=;
        b=WWZhR9YOoKGXIHbA0ED6IUj76VVwGIcMAR5/UAcbNITcecxCgqUysG9Dve2fC0JWjQ
         AazRtC+s+0XrvHBG78x8tVurEgEIV/+ye/v275H6kPqdU3xN9XmTjiLuvldU0/nJkTSw
         OJgrRX2MzAGNaAVOdm9UBkODpPOfSLANNP7Uc6RmPxeDQEPH5bn1d2euswh0ijIkNUhS
         wHhULitjWawW4IuKjpj1ms0NBB70PntG3dK7IgDxPENnOQbp2+JX7C7egxVeETi9eXq3
         xkLfdhFVtt9fR+Q23A3/8gehf068lH7UKG63RG8wG290zMudbZpdkaDluXo4SWY02Gqv
         E6kQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796440371; x=1797045171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EmajhGSdpAGpR/jv5w+SkKhBS4xJYbESeDQ/WZRdpK8=;
        b=KG8u9+tIl8oY6J1j0WqpMBu7vUWSxFAfN1CU/bqxu/KSlC3JEpprYc3dNuoXQm0ghE
         1kBGqVnj2NrzMFQoQsNBnlcHGoWqD6LLM+N6PSF3Lj8yROAKyZ5LPCvg/ImB7j7i2wFv
         DJZyNNv9uGsJkPkTxfZ7mNP9+Z12rJX1/eghD2Gopp4+lzD02ZMch47nx5Y71z/gwIE/
         zk9Pu5wr1BB7wxvMURuRb5sTFYeDIXOdZeML6BAwG3mh+Vez3BA/0rWoFLO6q0/lUw0+
         nQ+dSJDLVqX0n3GMX9E+eoOt2wvXJtVM8sh+rUwKnoCgflcxT8sZDlg2Po13mVoRUD8f
         zbtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440371; x=1797045171;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EmajhGSdpAGpR/jv5w+SkKhBS4xJYbESeDQ/WZRdpK8=;
        b=nOH8Gz7lH54NRWVmbZasNXtxw7WcEsr/imVcVDbRpkJmPfCZbNkTHJh4nz+KMjIljp
         xS5V96Ij12WTCFObkE9qCv0JuhFyVXTsNaH8p9dAhLgTPnkSwFDrD4uQXyZ7nJeL1FiR
         FQxHjHWwzLB1nkX6S0GjhiIo863MFdW9oSjt2sWAfXKUGkUQ4adRpKm1/P2TyRoY1an7
         vskK7Ni5B8iVs6kSLLdnyqiSbyNasy/5zG55NJ+KJfbUZghwWen8NJRvzaZExp14CN0j
         iaSA5pjUL7AxJHzofjtwo+4yhy3YrSVe+MLkpFe1zlhgmEXobNIrd3ih2TdfwzRq7maD
         ropw==
X-Forwarded-Encrypted: i=1; AL+hErGSjNPbTYy/M34MEz11J2l+9hiu4QtynwW3XX3pSZR01U713uoh+FeRVkIZN6SsPdkO3S9T9KsCQr5k@vger.kernel.org
X-Gm-Message-State: AB4q+uE+cxS1KieeiruZGBkx3GVNZDHN5p7Mt/yUuNQAUui9JzBtCRxY
	cDU5npMdXcg6bNiAyG8wkoVgGQFn9Sk4kYqw+Bny6HGVKGSRAa1ng2uE7raYhgwGWW6mAnFVgyO
	bHFX8AYBBwTbRWIgDF4TWlp48U1IwXzk=
X-Gm-Gg: AZFdTZfeyx+eVISUa2yUsADyaFBbVWpjk4Ae+YGHiI07AtlVMF0NhjVtzPD3P3s6RBI
	u06NncdpJPE17u5FysDiiucomwpw5RCPQ12ZDzaWiGZ/5iU3g0czG7CgMNiOfvbzTIBZGCRGGfn
	wS8VzFFQPyAD7FH2QGrqvq8nwlSOsUCYBILfgZzgDxm99rkuI5oJ4CWbeBFwEJvPM0KUqh8IRgY
	e5HZgiREGbTAoJN5xFFGUeDH0a4u2lEzgl1HFz8KRZ/lOI4XaC+R6xjVH7Rza3kCKuTU+LuPTrp
	JrC6W1gWO+IwXm13meAkkYnEiWy8/GmxBG8mxyzciKBFFNVFQ9DGcsJW8GOrD56T+Ne0AIFoFuj
	IYLllQbmOeVCQeU0pAIeAeLjbrls6W3q9SQAapKyfW443b4ULIJf4ep+vKcuIJmkLFJ1Xz1r9hh
	0iFr580FV31u7Dn6jDC+y5u2MfSec1Ck/Wsqsn+AlM39IXefM0uOiOEwnWtQSbLR3Dw71LxHe1A
	OdVsTiWpqM18PhqQ+lAv4mA4MDb+H21p+j52ykAw90RKw9ZZg==
X-Received: by 2002:a05:6402:370e:b0:6b8:b0d6:53e4 with SMTP id
 4fb4d7f45d1cf-6bcc0c2cab3mr2280750a12.3.1796440371308; Fri, 04 Dec 2026
 19:12:51 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203205606.3905705-1-lee@kernel.org> <20261203205606.3905705-4-lee@kernel.org>
 <8d62ea51-d733-4720-b6ef-96ce81a3cbd6@lunn.ch> <CAKxU2N8KdVR34K7nM68D8m5UMHkE4bpsW4OkCfYJSAdGO2ns=A@mail.gmail.com>
 <765b6606-a22b-4a03-a308-f42336fef91f@lunn.ch>
In-Reply-To: <765b6606-a22b-4a03-a308-f42336fef91f@lunn.ch>
From: Rosen Penev <rosenp@gmail.com>
Date: Fri, 4 Dec 2026 19:12:39 -0800
X-Gm-Features: Aa3M54pEaX4wq2O5baBblMhmfaC9clj9ZAbMMYHKNYo-7zjTRdydCjTS6ZD0u04
Message-ID: <CAKxU2N8ysHQPssqPfAsO3DNE9J_7g7KV8rN5nUr373PayMv94w@mail.gmail.com>
Subject: Re: [PATCH 03/10] gpio: mvebu: Clear chained IRQ handlers on unbind
To: Andrew Lunn <andrew@lunn.ch>
Cc: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Arnd Bergmann <arnd@arndb.de>, 
	Jason Cooper <jason@lakedaemon.net>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:17=E2=80=AFPM Andrew Lunn <andrew@lunn.ch> wrote:
>
> On Thu, Dec 03, 2026 at 04:05:36PM -0800, Rosen Penev wrote:
> > On Thu, Dec 3, 2026 at 2:11=E2=80=AFPM Andrew Lunn <andrew@lunn.ch> wro=
te:
> > >
> > > On Thu, Dec 03, 2026 at 08:55:01PM +0000, Lee Jones wrote:
> > > > mvebu_gpio_probe() installs chained IRQ handlers pointing to the
> > > > devm-allocated mvchip structure, but neither sets suppress_bind_att=
rs
> > > > nor removes the chained handlers on unbind.  Unbinding the device t=
ears
> > > > down mvchip->domain and frees mvchip while mvebu_gpio_irq_handler()
> > > > remains registered.
> > > >
> > > > Register a devm cleanup action after installing the chained handler=
s to
> > > > clear each bank IRQ handler before the IRQ domain, GPIO chip, and
> > > > mvchip are torn down.
> > > >
> > > > Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell=
 SoCs")
> > >
> > > Does this bother anybody?
> > The issue is, Sashiko is enabled in most places. If not merged, it
> > warns on other unrelated patches, preventing merging for small
> > obviously correct patches.
>
> I'm not saying it should not be merged. I'm just saying it should not
> be submitted to stable. The stable rules say:
>
>    It must either fix a real bug that bothers people or just add a device=
 ID
Counter to this would be that it would get backported anyway as a
dependency of some fix.
>
> I expect this patch to be merged into gpio-next, or whatever it is
> called in the GPIO subsystem, and then into -rc1. That should stop
> Sashiko complaining.
>
>         Andrew
