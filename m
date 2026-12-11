Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997729;
	b=MOQ8fKeNhg0bxMbc5vHYwWSaAanATel+lX2Bt3naUFJvd6CuksXI+zJcToWoi2IGGnT4
	 4qrMXmcV4K8CLQREBrNzM+kDCsz31rLPXZypm1Ae8v9cAwNK0DnFjRsk5+Bq4/BjxvVN/
	 uAw2Nn9P7nuxzDNUYbMoFWDd694ipgnIWR22zqh1H0q56LeFb1zRNlM1FW5cBw2B3ybWa
	 LllBLBt0n35uAMszHJHHCjvSloi0TRFo7AGMjvZCu4LcRzit19aK8gVSI/BPOJeikoPLu
	 4+mzYNBwajhrzX0oEZzQ/Ecv4JaU1amMjXHk58wu9FJauUp/fsl28BxiQDaOATOORrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997729;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OdqvVtpmeKHzTy+oIO7ecrHUR4xd/mu9lV4RfIcdl+g=;
	b=JiSeAFk8vRXpTRg5Wcwz+g5ALrxsbos6+GjQvXNXk/vq+i28wb+ari24e/dxvGWZqMNI
	 24fO/DCxtCFGDOyyC1fL2IuKHFUClAyFCEFyrNk3iawIyVCfu6mhL2Br7GAJ3flwUQdNA
	 q78XsLnqI1wNi9N2HzI3ipvnZlajSgfGyL4HnMQwJpHrwjEdyUkXyAMhM3R865VQBUU8m
	 cnyAY4K1V3Jt//9rtAjr53KnocW9WtAbdYIdx3+jrpO43YDGvLLFv9l4f5mebc/N9jt84
	 OXigMND/UIH6ulHyKZE6kjgBG2ZKxf1b7oGIGHyp7VW5npqUmn+dBhrL5yQZjTGhc7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGBHI6my;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEC5606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGBHI6my
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B92A21F0092B
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997728;
	bh=OdqvVtpmeKHzTy+oIO7ecrHUR4xd/mu9lV4RfIcdl+g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FGBHI6mydCXc76GWv8+V67kuBeh5NBnDIbJVEFtQbQPuamrdFf0hBYxJLLzTLBj1x
	 VCVbJPoKRiC3OUvINJa7azmv4K/bLUMAWpW5MWhl2nr5G8CxVn7OisKf/68WNZ1hF+
	 0XVWWRcamHmEzWKyhT+bv8CpuswtFfsX0vEJI0cdgAJRZ1jw3T6Q15JhQqKFDD5M7Y
	 0Jrj/8vlTXnylZ5bWswxRqHjBl/pnpmetrIW74ozS/kqkW2zLGngOnQbimDfEdRrmG
	 LsOC8aFwAb2sju+B0xzkv4rZ9gfP+RFVAOFi/RYUpS66mlCpHuSkhjvNuexB3+vOht
	 d0UiIvSnIoDng==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso701019e87.2
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 06:02:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHWxbL3h5h8SCp560KuX22FlJAGSDIWtkH14+4iy3KTfEihvCbh2lG0/6PmoV5HxpYwFV87W09/Wq82@vger.kernel.org
X-Gm-Message-State: AB4q+uGW0pqmFxPF3zNN3yBI6WRgn4J34KGPvEs4SXXoQi2V0Lh1msFf
	xxXE6qEbfbtLc3wL6/WOo7TUBF0VR7tyEiYlGM0iSAhmpMamhShHLlBTe7eaUzvQG9PBiINOhaj
	fLuz+HCQKcU5VfAORTxsnX8+uO6uJa9I=
X-Received: by 2002:a05:6512:1590:b0:5b6:1a7c:59dc with SMTP id
 2adb3069b0e04-5c505569a20mr604654e87.54.1796997727575; Fri, 11 Dec 2026
 06:02:07 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <13f36888f308127fdfb0ab44d568bc484369a4ba.1796897263.git.hns@goldelico.com>
 <e423822584057536d515b8073b0256a812c977d0.camel@crapouillou.net>
 <B617857D-006D-4373-99E3-E98D5B5B0800@goldelico.com> <6A0B2143-1F55-46AE-B615-720BD83E9FA8@goldelico.com>
In-Reply-To: <6A0B2143-1F55-46AE-B615-720BD83E9FA8@goldelico.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:01:54 +0100
X-Gmail-Original-Message-ID: <CAD++jL=eeFvf=yMP1Z10dZRy5iOFzsF9f7Rb9pVcaYey_6t81w@mail.gmail.com>
X-Gm-Features: Aa3M54qUgr_JGnK74kBVmtP5vOwGWYamgwj6YJN9mqdZGD7Cbg81M9lMmHd0F4w
Message-ID: <CAD++jL=eeFvf=yMP1Z10dZRy5iOFzsF9f7Rb9pVcaYey_6t81w@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: ingenic: Fix X2000 MSC0 4-bit pin group
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: Paul Cercueil <paul@crapouillou.net>, linux-mips@vger.kernel.org, 
	linux-gpio@vger.kernel.org, letux-kernel@openphoenux.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 11:29=E2=80=AFAM H. Nikolaus Schaller <hns@goldelic=
o.com> wrote:

> Well it appears that I made the same omission as ShanShanZhang did for an=
other patch:
>
>         That's an old commit, you'll have to Cc: stable@vger.kernel.org.
>
> Should I send a v2?

No need I added it when applying the patch for fixes.

Patch applied!

Yours,
Linus Walleij
