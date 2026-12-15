Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314453;
	b=bFk5oKSUIqz5+lOsmuPqamGhTDCKUo0DRcVfMsCfRaVSOyYO/yw5Dh3hKznvJputABWD
	 QH24iR70ETmqLjguGnI26bX+zkVt1gXo4NyH6F7fmrANY3SzXRV3Y8IRs7w82Q1T3DxhP
	 4stu/JY6EN1U8je/DzO6zXEF9IQ1IHPr0EzBI8KeGHXx1UXpjQUtTEO7NfFBbCJ1EOYEX
	 v/4JyqvoOvdConYl+HqcwVxTo/tT9jxhoXFDFh3S0xQ2W8sevd7Ii8O2VGZwuLsExlGMt
	 rQ+dnDZxZ8nmfjdAYC6Tl3C5y6Q4BIB5ZidkGFEu9t0O0WeYn5J/XIHHJi+nSeMZW4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314453;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=6M3R2/444oYNIjuBkcCu6iZU0xdg5oZ3j4XLN606xFM=;
	b=KpL7qkCdEjBxQlWIYnMMlnOpu/lOU1tGtAzr3buVKijDUatswEf0wlZsncflka6fw4xV
	 jajwnq25GDSemH1/cgNbKMUYMbh1Hx4bV+3lonQmem8Wp2xe6PxTQwyyOOA2D8JVCii2+
	 Rwr9pvd/62E5eRx6fvwny958dK4zSTLKreyJ/+SncI+rGR0MUAX/gIH80QKbOsm2z9dqU
	 RNfVkJQGaitV9hZTp+aiXnFzS0OHJknqVFMFB0+lr/BoeDZ3EVVrqXOHikxCYaruioTSn
	 MGZZUVm4S4SSFVIEu4khVJ7+Wezd1QAEjQHuEn+fnXdJa0lKVOzIbma8B5hGyjq9nUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=I4xo2tGF;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2023B606A31D;
	Tue, 15 Dec 2026 06:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2023B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=I4xo2tGF
Received: from francesco-nb (93-38-165-215.ip71.fastwebnet.it [93.38.165.215])
	by mail11.truemail.it (Postfix) with ESMTPA id 926E32195C;
	Tue, 15 Dec 2026 07:00:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797314448;
	bh=6M3R2/444oYNIjuBkcCu6iZU0xdg5oZ3j4XLN606xFM=; h=From:To:Subject;
	b=I4xo2tGF1cY/GL4aAVBSt2v9f+CkHym8+pUnVgSzenjv034wLardZnUImVq407puH
	 7JMIy7+6qYu2BxQc1Qn1vgQLw+/l5tXnzwAh+JpTbcyFw9eRXXxm8E6GAk9kCwDBYY
	 IJqkYmBTBMDPjCgEgFy2b/C7p27vEjDKRlzFbva5lNAzSg+j4IhYOe7GHUuuTJELqz
	 8qutSE1D+p5Xq22CeINfi2ONCxWOAzMhLFL3MuLEXw6vUGA+A/yq6S/cvsx7+fdaQn
	 GFx48hBeom03dIGVrRPWaMGqHt4IP/lGO7YMJ3Fj8MMR2pwLF6SclWfT/NLiGK/eQ1
	 XMhcl9izeYv6w==
Date: Tue, 15 Dec 2026 07:00:43 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	andy.shevchenko@gmail.com
Cc: brgl@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com, francesco.dolcini@toradex.com,
	francesco@dolcini.it, krzk+dt@kernel.org, linusw@kernel.org,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	mwalle@kernel.org, robh@kernel.org
Subject: Re: [PATCH v2 1/5] gpio: fxl6408: Fix reserved register access and
 disable burst transfers
Message-ID: <20261215060043.GA6383@francesco-nb>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
 <20261214170603.121255-2-gianfranco.mariotti94@gmail.com>
 <CAHp75VffHUre=AeXp3f5Xb9mVTH7=sKBW5+fuv+WWY-w+dviyA@mail.gmail.com>
 <20261214203913.140479-1-gianfranco.mariotti94@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214203913.140479-1-gianfranco.mariotti94@gmail.com>

Hello,

On Mon, Dec 14, 2026 at 09:39:13PM +0100, Gianfranco Mariotti wrote:
> On Mon, Dec 14, 2026 at 07:27:25PM +0200, Andy Shevchenko wrote:
> > On Mon, Dec 14, 2026 at 7:06 PM Gianfranco Mariotti
> > <gianfranco.mariotti94@gmail.com> wrote:
> > >
> > > All valid registers on the FXL6408 are at odd addresses (0x01..0x13),
> > > while all even addresses (0x02..0x12) are marked Reserved in the
> > > datasheet. In addition, the FXL6408 datasheet explicitly states that I2C
> > > burst read and write modes are not supported.
> > >
> > > Currently rd_range and wr_range specify { FXL6408_REG_IO_DIR,
> > > FXL6408_REG_OUTPUT } (0x03..0x05), exposing the reserved register 0x04
> > > and causing REGCACHE_MAPLE to group 0x03..0x05 into a contiguous block
> > > that regcache_sync() attempts to restore with a multi-byte raw I2C write
> > > on resume. Meanwhile, the read/write OUTPUT_HIGH_Z register (0x07) was
> > > omitted from rd_range, and setting num_reg_defaults_raw without
> > > reg_defaults_raw causes regcache_hw_init() to issue raw reads across all
> > > addresses 0x00..0x13 (bypassing rd_table and volatile_table) and to
> > > snapshot pre-existing register values as hardware defaults, which skips
> > > restoring OUTPUT_HIGH_Z on resume if it was already 0 at probe time.
> > 
> > I read this, I saw in the cover letter that you have a real HW, but I
> > still didn't get it. Does any of this (except maybe Hi-Z case) doesn't
> > work or work in an unexpected way?
> > 
> > > List only valid odd registers in rd_range and wr_range, include
> > > FXL6408_REG_OUTPUT_HIGH_Z in rd_range, enable use_single_read and
> > > use_single_write, and drop num_reg_defaults_raw so the Maple cache is
> > > populated on access (priming FXL6408_REG_OUTPUT during probe) and synced
> > > unconditionally on resume.
> > 
> > Yes, yes, but no reason why. Datasheet may list reserved registers and
> > so on, but is it not working?
> 
> Yes, multi-byte writes actually fail on the hardware with -EIO because
> the chip NACKs after the first data byte:
> 
>   # i2ctransfer -f -y 6 w4@0x43 0x03 0x08 0x00 0x08
>   Error: Sending messages failed: Input/output error
>   # i2cget -f -y 6 0x43 0x03
>   0x08
>   # i2cget -f -y 6 0x43 0x05
>   0x00
> 
> So when regcache_sync() tries to sync 0x03..0x05 as a block on resume,
> only 0x03 is written and regcache_sync() aborts with -EIO before
> restoring 0x05.
> 
> I will include this in the commit message for v3 so the actual failure
> is clear.

For what is worth the original FXL6408 chip this driver was written for
just works. It seems something specific of the new (not-so)-compatible
chip you are working on.

Francesco


