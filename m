Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330910;
	b=oQITh/x3WknTySvNrmxTjkJXlXgjyAc84BbakB29A/3ozYOCWE9usJcI8B4x/7/ZBZqI
	 +SORbyBypIINxfklbsOMUoJ42LTYnP4GCjsfWjcJWB+P+SZJMbkLSRwMksCQD5EPBmFMC
	 nQUmq+JPLQsK1vPViRD6/1gED3Tbl2clDB9VN7WnuGdXh7OeUN1A+o0kepp61A6zb6bJm
	 R+2uahaov2J+4KaMCKQr3taMPWD36ak3YRP8RhOWV7dDIce7qy2DaWn8UNBlnRpxKjG2Q
	 IBvCHofU0zFpt+WeD9QUpmuFja8b99W0oRXIP7Wb0mn10pu/vtbPQORu1BADwzcLp2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FQCVlgt/G34jJwgBskVbirhldNIs6m/vCD1Xn8qqGPA=;
	b=GLsNIBf0EIkc+Vdq7MfFOeRNoZ1qaIdIAvpjxuORDkHLZc50035Z3vk/xiCwCVXkqx+5
	 JJt+44R6d38qsv/RkIlGgB27vwHGGICBBkpA/xb8Jjq2NRTqwPISZ55+oXEYPp7kGyNa1
	 hpdFoGdmFqA2+T3x6wryjoxObxAhqvQCmVy/PgmynH01kq1phToQ+VOj651D1c4NJNx9b
	 bnjDOQGTyCXvxtJKmnsZefMxgPiRF/Rr1vUFJxdn6Vi8QU1A3BW8S6Z1T0DhvUJj0GKzl
	 9sykxmlrpmntbf+gPtAybC3wJUo84oltWKDZ/f+utaa1NO/5NjF6vLUhUP3l385vseQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIAY7HFF;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF02606A31F
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIAY7HFF
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a358881793so352824f8f.0
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 02:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797330908; x=1797935708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FQCVlgt/G34jJwgBskVbirhldNIs6m/vCD1Xn8qqGPA=;
        b=WIAY7HFFg6Wr5eKqJ0i1VbzBFWHom02RgndcZ4qbp5ziCl2GyX3+mXPC59CuSnYG6N
         rYUmUXyeUAE6lHGWh4XgtoWKgLe35Q413fFl+DjjoiIXMYbBmuirEgzgcD2L4jlKOv5Q
         ywzbJB/CM3W7f5hUxehIxWIFMDQ54i88d3hONkg1/t6xZjTbCqoKc380/7MvH+5Im7p+
         bKLoTow7lR/1a+mHtCLxizxACQrObbajD/0QLc++ORoWCD6A6E5Dh78P4TgPi5cDZ/g/
         y22Xl8Yph+WsxvgBXJPhlbZ74XfkQgZDWxTvjH0OQDJHa+bnxg7BW/wrVRNc7KYWca8L
         zZyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330908; x=1797935708;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQCVlgt/G34jJwgBskVbirhldNIs6m/vCD1Xn8qqGPA=;
        b=o7gua0/Hzy1Ad3Jo4bPxQZG+No+IeqbFGeoJ013shn0DR3M+IhmbpTsb0b4Azz5w7L
         eJl5FcmuVX0szQrEc6suSalbT6GzO3NwJpJ5E1IdZ9hK97EkaD3+59uVy1fZQ7MAm3rQ
         30BA1R97ILuU7xq5EUhwRYeRYsX+/6b8yp9JBCgMhQBY4R9+oMfqEdGiNT8n0a6BPMYm
         6Qt8ChcgAALFKLnOAO3JfdHdHsAlNYdTHRnppmHDvRJyCgCi/rLceRqgbM3cbp1TMwYE
         jml4tMAMvgrDpYvW+m9u1mpwLq2WrliHWuUTMhS8PfS4qo4wkIjn/PZqlQTPfVDiRvfH
         vaLw==
X-Forwarded-Encrypted: i=1; AL+hErF8AwBEws1a9I5ttMX2LFKfJHLifW9v0z2UmoQ5ZUQOzOxlMXKI7E57HK0PGdvcGcIOZ6MB8JXvfCyB@vger.kernel.org
X-Gm-Message-State: APuU4Z+x9oG4i1Cl+RTcMVFJrE5HZAbC9HRbD3fvu45ZivchkIrzvvv7
	d35+XORC3E7MV/udyWfHYBlbKL/hmLz4xsHEohGzVyjD2/wVz7ZhIyc=
X-Gm-Gg: AZFdTZe3OGvpKDUZW7oFpBBsvKwf/4i9IfnfCGwyAx2QnxNVy0QG/XhFh0NU8xIfFXR
	EwnRWnEqc3BBgKyBXHJ4HYZuXL4pqvJN2b2a2P0gCzNuGSykbmZWqaQCPuvv2G17txfxqXF8wxZ
	QZxOxXCS2loj/6OF1DxfwxHOPkHuA9E9ayWOn/0n/TCrr5+JHdlA2edpa9mdw6gFMYGpSqBu2QD
	vLrwygXS5gMoDA1DILvhDe7kt3VvrEbaBwPbYAOGK1mq9W32HBnt39kF7mev4XPQWIGEYwwuufi
	DFsw7NQMKxnQZHyCpEWOx6DQWGuiX8WUrNLUrcVYEglGvos67+wwcVIFx50TV8MmsCz3MbpFDyP
	xnuEx3gc16PIauWRp4R2c8QSjqVWh9M6SrqF6AYUcqZ+XmQLC6JZ+aN/WXXzDdCVeeGMK12rbb3
	Gy+yvExy4h3KCvutJyyxKpn8VXqbhJAIIbqJcOLBdxmRfrmc09H0g3Rm8l9gKMlxQXIr4rYtqzS
	9l+9ausHW9D7QlBkyBYqG2o9Pi7rtO05Xd1JSYTmyYVRCdr2F3YfD1UBLJ+2ISCsxeGPdot3XGP
	8ZopSBeEc7GhF9qpOaWMHjsE+pjsbUP1YaDix3bdZO1W50WpPWWR+JywPLQlhA6+n1VyqtFI1bT
	iFKwPSbV6ETR/Os0cdyMcOlrv3JJ4zox8HuLKJZq4
X-Received: by 2002:a05:600c:1d1e:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bd8c4ee649mr28520235e9.26.1797330908353;
        Tue, 15 Dec 2026 02:35:08 -0800 (PST)
Received: from gm-5411 (host-94-89-17-99.business.telecomitalia.it. [94.89.17.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edca3b5sm2726550f8f.44.2026.12.15.02.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:35:07 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: francesco@dolcini.it
Cc: andy.shevchenko@gmail.com,
	brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 1/5] gpio: fxl6408: Fix reserved register access and disable burst transfers
Date: Tue, 15 Dec 2026 11:35:03 +0100
Message-ID: <20261215103503.10580-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215060043.GA6383@francesco-nb>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-2-gianfranco.mariotti94@gmail.com> <CAHp75VffHUre=AeXp3f5Xb9mVTH7=sKBW5+fuv+WWY-w+dviyA@mail.gmail.com> <20261214203913.140479-1-gianfranco.mariotti94@gmail.com> <20261215060043.GA6383@francesco-nb>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Francesco,

On Tue, Dec 15, 2026 at 07:00:43AM +0100, Francesco Dolcini wrote:
> On Mon, Dec 14, 2026 at 09:39:13PM +0100, Gianfranco Mariotti wrote:
> > Yes, multi-byte writes actually fail on the hardware with -EIO because
> > the chip NACKs after the first data byte:
> > 
> >   # i2ctransfer -f -y 6 w4@0x43 0x03 0x08 0x00 0x08
> >   Error: Sending messages failed: Input/output error
> >   # i2cget -f -y 6 0x43 0x03
> >   0x08
> >   # i2cget -f -y 6 0x43 0x05
> >   0x00
> > 
> > So when regcache_sync() tries to sync 0x03..0x05 as a block on resume,
> > only 0x03 is written and regcache_sync() aborts with -EIO before
> > restoring 0x05.
> > 
> > I will include this in the commit message for v3 so the actual failure
> > is clear.
> 
> For what is worth the original FXL6408 chip this driver was written for
> just works. It seems something specific of the new (not-so)-compatible
> chip you are working on.

I tried the same command on another board we have with an actual FXL6408
at 1-0044 and got the exact same result:

  # i2cget -f -y 1 0x44 0x03
  0x1b
  # i2cget -f -y 1 0x44 0x05
  0x1a
  # i2ctransfer -f -y 1 w4@0x44 0x03 0x08 0x00 0x08
  Error: Sending messages failed: No such device or address
  # i2cget -f -y 1 0x44 0x03
  0x08
  # i2cget -f -y 1 0x44 0x05
  0x1a

The FXL6408 datasheet also says under "Register Write / Read" that the
chip does not support burst read or write modes.

With the driver as it is today you do not hit this because normal GPIO
accesses are single-byte, and on resume regcache_mark_dirty() skips
0x04 since its value still matches the initial num_reg_defaults_raw
read, which splits 0x03 and 0x05 into two single-byte writes. Once we
drop num_reg_defaults_raw so pre-configured pins are not mistaken for
reset defaults and skipped on resume, regcache_sync() tries to write
0x03..0x05 in one transfer and fails on both chips.

Best regards,
Gianfranco
