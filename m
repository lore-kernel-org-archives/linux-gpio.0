Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280764;
	b=pHlpeaIsasfPY66Xd9VDt5joZmegHf3PhnJYwi41I90MFwJyTbuB51OCdkpvkwqP3SZ6
	 nOo6q4Trz8RAh2gYr4h5McnPY56kXPbF3Oq+dlcR42Yp0dc7fBnJ564UwQP0ZPTAvetXN
	 58umZh3RS85lLpEPAPwyC99g8staG85PjB7NkUtJeDDeuwFZ7a5/87E9qtYOLM/zwuuhO
	 BbnVFGm+/lztXATqPUp/6xSnynFRQUpqZ1uZGKqPEW13DZnR4arQuJcGY+tsADeqSUQ/z
	 +8CDaavyjHvr/B2rl81PWGl37LVo3+f7C7RV4jf9lc0CtU4sA/jCo3gRJ2M9rmZ8l+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SQtcO4W6aah7hAMaJXURSog2nJCZQHGlNU48WTwJbRk=;
	b=CWyi6dtDVqxMOYIOJureKvi4mCWJHBW5umVZn6pn02mM8wC2NER+b2/jxP6+1NBWuK/Y
	 CAOeoZYVXsH7QyzMMr0JNgxALuGgzTy+lUxrFKk2tmnIIXnyI/u4pLUVbAH+8xwZe6orw
	 OWTxjZRwFF9o/hBajv2Yyle4QyRQIddvJIcswijVRuNmlTXn+ivtXVhxoUNL+cNYduBS0
	 wGxn8QoIHXjEZnDJpkZIoZall694rkiBx0boAJhNdmPl/xdwNP+6OmTJG8tnpgBbxA3WS
	 BWO966fPMqw6DpeY+w2FHAzEBRBRoAmgxvZGNEIRb6IhZaZ2UitPEZtXo9qaD9Iwxow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdILQ9nV;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C135606A321
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 20:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C135606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdILQ9nV
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so302605e9.3
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 12:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797280763; x=1797885563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SQtcO4W6aah7hAMaJXURSog2nJCZQHGlNU48WTwJbRk=;
        b=AdILQ9nVh7a7yS8+HJUVK5hqoEyZCErU4oUKlNUgjfofW4k5dJeUbpeluXxmJ3DtSL
         3FAGC1GZCqVtvHlkTiBstBDbyoYY1RDWKU6Ug7xV6gJwvq/YxZ6khmKzXpg0k7/IMrcb
         K1Ui604FcoCr2vMUNuyekuJDOWA8fecqY0W9c6G/BwuWNgYbnnValEly+zjvmsQ4BcOg
         HlfDzYqOfrc2Q8Wq9wXa2AWJcBntPb0DRUaXzAvs3RunEnXda6B+ILrkR8GecXtL3ZbU
         QGjcv4UbN163hGoymCn60USh2h7QHMB95XV3lEcvamaz4maiiKEzpl8imZPeRBB9XdPc
         fuOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280763; x=1797885563;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQtcO4W6aah7hAMaJXURSog2nJCZQHGlNU48WTwJbRk=;
        b=fLSyxyvgsWgU6zBzlI+3SzEKSZAKCfkB/V35Kekdf7OVxyp6qZA/kdBo4iPeFb5sRV
         p0+kTDOd1X/pO+mJThxdoSaHLYusMz7hrZbhuWCU4hNdqKCW4FgQBJVrLOHlQVA9UDL8
         bYwT3XRel9meOUH/Iy3BkQ/Rj4tbqQuz5GuoZ+1MhKDlYjwpm2LR0/PhW1DAcNeUVGT4
         +aVra8ANshkM+xwUQPBlD76I/v+6gpDwyEjpg5ztZDRCZG/uF+u+3RCwgzTu5zif0rCq
         3z8fpainyJmuEaWgzSZrhfi+ybq40bAphHOBjao00bMpqkL4GsyEACfa1msU7e91n36Y
         TUng==
X-Forwarded-Encrypted: i=1; AL+hErHDktvVwsdUIcjXPOK2CERKmWyhzbpiBWas2574ecChbusuJUPGtbLNPgUxWpcZsfO8u34xP3hqcBv4@vger.kernel.org
X-Gm-Message-State: APuU4Z/S7pjZ+Z/SRF79mYaAWGCEj8yFFYeCDEEWoCQgCczuMzuj75xL
	25IM9BEiYC79vIAqa62oVQrBccrGa5uZN05BYFbD/8Lv696PBa/mb8A=
X-Gm-Gg: AZFdTZfen6b4LDT0sGaJ2ZKbdKYsO9+0YDAHZSKpYRXRqjuqchm2aim/Lzhoax2vErl
	FiVsGr94EjpV8sMNgnE4rzqHD1nNFQgyRdfz/A+Nf8uRtHhwM6QYZjPwqfhIHp2W8FX4X+BaDvd
	Ef7CM2q9uL/52yAYC0WHtl0Ibg2LgcCWKlWh6dkQzfWOU9W1GA4jtP8NljqHw1FYfK/Y3hM/SpB
	UK3GEgsaSnzKS0dZL2xMWzOgDkMT45BXcJafq4++jnbV1ldq0iV5TerBSBBp0LKvpVIVSF7xlqz
	qYdd1V6mVQbCHhwUxG7FyllDp/LqbIa7Db4dcj+J6/kZQrYx6b8QReh9JbtmAys2yoPx42Z5meC
	EyMd2oEZPnGd7rvnf60mGtBUIymHlm17d3TZrSdvfXGd2oVtgHV3wDd8VZMa47jwwaIiUv6lw3/
	E54phCVolV0fLWlOPDd1FN9ZvYjLsqLFN7TWAA+o/OGRax3xGtGHsXuUsUBgXhteNYfVODs9tqA
	ywL00KdbrwXFWhpkwidTP+m5BPvLgZVstIsyczFl0JRvySXcYjmgyerxywe3IfxMG1o12+qMgag
	kYVt2veJEKQz95LWvF0Zt31xxBcTq9TgVmTOv5ZJG7zj05PO4BYnRhKOrCacwe2W1Javs2QR
X-Received: by 2002:a05:600c:8b12:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bc34d2cca6mr152510695e9.12.1797280762559;
        Mon, 14 Dec 2026 12:39:22 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8ba914e7sm3116865e9.2.2026.12.14.12.39.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:39:22 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: andy.shevchenko@gmail.com
Cc: brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 1/5] gpio: fxl6408: Fix reserved register access and disable burst transfers
Date: Mon, 14 Dec 2026 21:39:13 +0100
Message-ID: <20261214203913.140479-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAHp75VffHUre=AeXp3f5Xb9mVTH7=sKBW5+fuv+WWY-w+dviyA@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-2-gianfranco.mariotti94@gmail.com> <CAHp75VffHUre=AeXp3f5Xb9mVTH7=sKBW5+fuv+WWY-w+dviyA@mail.gmail.com>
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

Hello Andy,

On Mon, Dec 14, 2026 at 07:27:25PM +0200, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 7:06 PM Gianfranco Mariotti
> <gianfranco.mariotti94@gmail.com> wrote:
> >
> > All valid registers on the FXL6408 are at odd addresses (0x01..0x13),
> > while all even addresses (0x02..0x12) are marked Reserved in the
> > datasheet. In addition, the FXL6408 datasheet explicitly states that I2C
> > burst read and write modes are not supported.
> >
> > Currently rd_range and wr_range specify { FXL6408_REG_IO_DIR,
> > FXL6408_REG_OUTPUT } (0x03..0x05), exposing the reserved register 0x04
> > and causing REGCACHE_MAPLE to group 0x03..0x05 into a contiguous block
> > that regcache_sync() attempts to restore with a multi-byte raw I2C write
> > on resume. Meanwhile, the read/write OUTPUT_HIGH_Z register (0x07) was
> > omitted from rd_range, and setting num_reg_defaults_raw without
> > reg_defaults_raw causes regcache_hw_init() to issue raw reads across all
> > addresses 0x00..0x13 (bypassing rd_table and volatile_table) and to
> > snapshot pre-existing register values as hardware defaults, which skips
> > restoring OUTPUT_HIGH_Z on resume if it was already 0 at probe time.
> 
> I read this, I saw in the cover letter that you have a real HW, but I
> still didn't get it. Does any of this (except maybe Hi-Z case) doesn't
> work or work in an unexpected way?
> 
> > List only valid odd registers in rd_range and wr_range, include
> > FXL6408_REG_OUTPUT_HIGH_Z in rd_range, enable use_single_read and
> > use_single_write, and drop num_reg_defaults_raw so the Maple cache is
> > populated on access (priming FXL6408_REG_OUTPUT during probe) and synced
> > unconditionally on resume.
> 
> Yes, yes, but no reason why. Datasheet may list reserved registers and
> so on, but is it not working?

Yes, multi-byte writes actually fail on the hardware with -EIO because
the chip NACKs after the first data byte:

  # i2ctransfer -f -y 6 w4@0x43 0x03 0x08 0x00 0x08
  Error: Sending messages failed: Input/output error
  # i2cget -f -y 6 0x43 0x03
  0x08
  # i2cget -f -y 6 0x43 0x05
  0x00

So when regcache_sync() tries to sync 0x03..0x05 as a block on resume,
only 0x03 is written and regcache_sync() aborts with -EIO before
restoring 0x05.

I will include this in the commit message for v3 so the actual failure
is clear.

Thanks,
Gianfranco
