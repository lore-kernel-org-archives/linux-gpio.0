Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797006223;
	b=S07kRR/xgJgTj1QlB7zbczK54jXVA9eroFS45+vVNNNLm4Jrf3MgJ7luscdhB8rKAifW
	 0llwqulUeD6CQPhk3fOoQKI8NCsc3B3fALrDzKLEleLR0wduNBfMBYMfo9jJPrIy0INfL
	 gIgaNiFJGFqeQCs9pxKL1tp50iipWPaJKlEQn/CSQkOx+2oKpHLrYZ5YYJrNMIDYT5K6J
	 TC2REpTamaLO1b6ajMuXNUIy8iZub+vYnbXjkhVFS3uWG1KDiSldZJlcvng0wQ3a7s39D
	 WguYc9nqygxiYgpYTi4UnQ6a1+uVqWun7VYEWQNgusKX8uSFXJOLiXjCnB3Z51JqHDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LxNeoXahhKpUM4XMNpUhz7FHPNwmGMrGhST3HCachzA=;
	b=3sC80s29p7UZ27KNd+oin1oChB8+6OuNABgvod1Lh0HLutCWJKte9DQB5ILToWnzUoUw
	 4+vy5zmGz6LZdtQUpMWufMqtQsAQYCI5mCygHcg6juURCpycmL3GNcYfI6qYoP68s6esU
	 56cMUVAKz1XTwEPodCDqNG8/6PtZyPqRUtLwWxUOnJkmx9nIS/aBEFQdSZKfKoELpJQt2
	 Vj+p2xN/meLDpBdileMYxUgaYVfDm+hD7nnLxiQQHngM18oJc18ee//xDYd4Swh/afpjL
	 QfGTX6Gl5Mqlfrdgu7sFEetyCOKC7ruBC5kZ3tc095bCKQw148DveaIx4dpJB7ZxCsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=AZC1yqN7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C2D606A325
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 16:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C2D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=AZC1yqN7
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5578d07096so133594566b.1
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 08:23:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797006222; cv=none;
        d=google.com; s=arc-20260327;
        b=FhDcqmLSNIa6jJN57Td7vTx6PNXhdaoyfSebEcKQOMrS5Zr2A6U4CzR45BIlK11j7L
         +2cnM+/0ArOTc0TNErR+6FURle6SrbKEtnHFoDSa5ewBo8MoNVEo7Gl7OoSTwIrNzFks
         1kn945B6/xyPg6szjdLVW2naBwE/i1lmhMOdLSxEhJwExDcRQWqSni8yMO27i6ZcevvZ
         NEiyu8H0WErSZq4ON05DtYmbpM0F0fGEdcLgrdTJs/AmQ257O7MHVIr5bqEnYqG+QRfR
         l23HXjwdMrCgcGgVK9MG0XGUouvfzvJaa2QpSytHNCzUzk0A/uyiJLa4IDCTNL5d3FkK
         gljQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LxNeoXahhKpUM4XMNpUhz7FHPNwmGMrGhST3HCachzA=;
        fh=5SD/ohujE2YEtjSW/LpI42w0EdDDJ8MCJImmDHX3iTw=;
        b=aGipME7LmStSs1FfXzBiu1OZDN5uyoUlwhWujvOmkMPekKyU9aWqtYTbUs1A/tjPwk
         eKSBa1cU/ntGtTqWSq7U6a8LeGKxgINjshv6JEy/DM5f9kPBBsHwq6mYGGTsNhhmNu+e
         +F85srsu9iGVApEZuJldhLkzhGgb1rKZgrXaoG9WaXQ5eAWkxDKh0hdto/h0RHiwfdRp
         hue+oEVIKFbkxJQ3thoniZovX6UOCxQ/XBVCbfIzhnPevto6dStwCTFUExYvQ8Nyyqha
         OynTG9r/IVuEGDKreWvJPXlZBbh5CLSzTC5HAEQJWV+6dY4LaWxUGzpezuEuneuaVTy0
         L90Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797006222; x=1797611022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LxNeoXahhKpUM4XMNpUhz7FHPNwmGMrGhST3HCachzA=;
        b=AZC1yqN75kN8PXWJ92/swGloaASQoz9UbrlSeOgVVoNjNw4wxYkoEt4DXnUr5LZRbh
         Fag27BcN9xy6CIqNskdl962uP6/8HGNfguPexnzATG3NOVzWcbDmBmWRKABSfC8YEGvn
         qQuqL20jAZ4nqYM7ZdFeTx7xQEgj3aax3FBRkTj2P9J4Qx87ILisEr77JBJnijS8wnd8
         OAFmHM1MI1ReZlN6HvN4Qaa7oRMbPGAIOtjKH8SC09mQVHxrhgkJUjrW/vof5y03J20P
         jQdVl51vvusflQ+t8vhL9yS0n+EuIJUkVxodGbKaYOOSFK2293ZYyo6CZwMxbAOnUl4n
         izFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006222; x=1797611022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LxNeoXahhKpUM4XMNpUhz7FHPNwmGMrGhST3HCachzA=;
        b=Hm593M+6dZpWUUk3oq4Hpg0CZvXlJm81DQ+zr3F3s91giaofszM0om2/ErbznVFr5M
         5Fm9pulce7VxDNUUkddR3zfupORZBKu9HjwExLqS+w/DrgNNxANLdpDwdMm5z+OULgnt
         fh1Poe3e7acU7msoa50axH7Qvq329e42/0YHP5DipMbFRdM+UAn+bS66RLG13U9NEWva
         vU5GzFhiZJDe0qXB8iu+h+ttIbli7bzANzashNMkI7J7roR7KjB2LsKkpvo1YZ7a3lGs
         3X+c3UzzK3l5gvY6u8InZ5nbGgjmjSamrYaKC2WdpLeKk/Ar3Ml9ap7dOANbCe5knDB9
         j1Qg==
X-Forwarded-Encrypted: i=1; AL+hErGsJo6vd8GZRFUW9CzkcC+LjQxko8NCF8QexKPPSss3ebpdN5izA06XY6BpcMmH5WFWcFWScHwUlkLa@vger.kernel.org
X-Gm-Message-State: APuU4Z+qtDYZJ6u71ZeSVhNjATfzcJnJ6HTosacnMFqqkoMKIPne427j
	nVQBNz8BWRFp4Rp5QlvWrdBrheyuPaViIrwIJRJyOy8LO8o3iO3bMDrdmc6GUehsmGIAeSwy8q2
	DKzUqc9H9oLVSOz0TuiFWDRUXYZq56Psx++ngeP1Q4g==
X-Gm-Gg: AZFdTZfywxf7uijsfBSAB+3oDixCNzw4qeLum0/e1KhgxSAU9+62X8bFoWMo5Hj+GbK
	0jIEn++P2sjwmNBi60T2UU/V5yHiWcNWmV4qyaoNWYo35Aywgo7KqKPIDBIur/L1c8UwoZecM7F
	xdqjdEVFMOutW1lxBZUCXVqfZt/2QXiW/x1L+cEFwIAdek8KzkV0LXwZVVtEynrfmsstOE9qrNq
	I0CAQ03KS6TsZPi/rZXGh0j42RdjnMIvWmu5yfmC7EAkScQ234IEhCpaVjvOvVGqbGhviHvm8Uf
	BcpbgoWn3ldd5sDc39fyUIdDk7+VOb5Rnj9DOySryjg8f0tR1yEZ64gE49xDxbk8dB0qiIFZwpH
	TsWFDb9gOelOG/AgBAzqxwp3P8VABJoip3CcJ6JHCL0QsNOPQZc4CXEPleye5R0ptDKtokemKgG
	KW3kzxTOUg6siEKqU=
X-Received: by 2002:a17:907:2d28:b0:c55:88ad:b5 with SMTP id
 a640c23a62f3a-c55d7025d31mr202233766b.19.1797006221697; Fri, 11 Dec 2026
 08:23:41 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net> <axwVjG6b-BKj4qwj@ashevche-desk.local>
In-Reply-To: <axwVjG6b-BKj4qwj@ashevche-desk.local>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 20:23:30 +0400
X-Gm-Features: Aa3M54rgaSutCffNVEDoTfT43lGOyLV7OwrKN8_8dOwwkrDLtvrOcUlHsDi3BIs
Message-ID: <CAKTNdwHJxh+Socb8cx1NTmRCpJ=dXXNiF8ZOUVicgb1tomUS+A@mail.gmail.com>
Subject: Re: [PATCH v3 0/6] gpio: pca953x: Re-check level-triggered interrupts
 that stay active
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, bui duc phuc <phucduc.bui@gmail.com>, 
	Potin Lai <potin.lai.pt@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-gpio@vger.kernel.org, linux-doc@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 7:24=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Fri, Dec 11, 2026 at 12:39:31PM +0400, Alexey Charkov wrote:
> > The pca953x-family expanders only interrupt when an input changes, so
> > the driver's emulation of level-triggered interrupts misses a level tha=
t
> > is still active once its handler has run, or once its consumer enables
> > it again. On a Rockchip RK3576 board where the interrupt of a FUSB302
> > USB PD controller goes through a TCA6416, this loses messages in most
> > USB PD negotiations. With the FUSB302 handling its interrupt in the IRQ
> > thread [1], the driver stops getting interrupts altogether after a burs=
t
> > of USB PD messages.
> >
> > Patch 1 fixes a deadlock that is already there: suspend calls
> > disable_irq() with i2c_lock held, which waits for the IRQ thread, which
> > takes i2c_lock to read the inputs. Sashiko found it in review of v1,
> > which made it far easier to hit, and the rest of the series relies on
> > the fix.
> >
> > Patch 2 splits the IRQ handler and bus sync into helpers to make the
> > following fixes more digestible. Patches 3-5 are the fixes themselves, =
all
> > candidates for stable as one batch. Patch 6 adds a brief doc paragraph =
on
> > what the emulated level-triggered interrupt logic can and cannot do on
> > these chips.
> >
> > Note that the rescan in patch 3 is deliberately uncapped. A consumer th=
at
> > returns IRQ_HANDLED with its line still active storms on any
> > level-sensitive interrupt controller as well, and a cap would drop a le=
vel
> > that is still active, with nothing to retry it for an expander nested
> > behind another one.
> >
> > Deliberate limitations worth mentioning:
> > If an expander resumes while another one sharing its parent interrupt
> > still keeps it disabled, it handles its active levels once, and leaves
> > one still active after that to its next interrupt. A level-triggered
> > wakeup interrupt that its consumer enables only after the expander has
> > suspended does not abort the suspend, and is re-checked on resume. Of
> > the boards in linux-next, only TQ's MBLS1028A and MBa8Mx have a
> > level-triggered interrupt (from an Ethernet PHY) on an expander sharing
> > its parent interrupt, and a PHY clears its interrupt in its handler.
> > Only two Facebook BMCs (ventura2 and rainiera6) nest expanders, and
> > nothing there takes an interrupt from a nested one.
> >
> > Tested on a Flipper One with the FUSB302 interrupt going through a
> > TCA6416: Ping floods from another board at either power role, suspend
> > to RAM woken by a single Ping and under a Ping flood, and USB PD
> > negotiation with an iPhone 17 Pro. With a 50ms delay added after each
> > nested handler to widen the window, v1 hangs in suspend under a Ping
> > flood, and v2 and v3 do not.
>
> It still looks much too much of AI slop per patches 2, 3, and 5. Can you
> rethink the design and try to make the approach cleaner, please?

"AI slop" sounds a bit harsh, but I agree that it's now quite a
snowball of incremental additions. I did indeed react to Sashiko's
comments by adding stuff to fix gaps it pointed out and not by
rethinking the whole thing. I will give it another try, thank you for
bearing with me here.

Best regards,
Alexey
