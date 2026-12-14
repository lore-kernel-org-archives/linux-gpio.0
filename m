Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269282;
	b=BvOwpozmELTH3+AtVR6erJorwYhbjSybHJmGrgCpUJC/ZeSAx4hq1dVbwckU9qG0Gz0c
	 72NncAmI8vsX1tYZzYVllw4PFB12B5upew8CuMQdIlasMCtjUKD3Y0jKoPES2FhGhyNiw
	 2p2iw1RT83xUVhu0E7ZpLWYqPo0KiudWXydJQYSfUVmFVg82eMfrZiIg421F6zQxNtZpH
	 yzGaSRngKpRVaDr/uRuU8veGPIQmOLLN6PvM4RfOdlD37NuC4qORFT8Y16htdhnxaLqRS
	 MZW2tdH+n4mqyvaWcP/Ucvf6q8oBLTtBv2yK8SHXDQPlPjuN/XyqqHkeq5rlkOnRANg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+iIjqIzddxSSE1zRDiKUT07jX8gRZW1J6sXzrfLXTtE=;
	b=eH7cJAVnmJos48q1ZztFU7nxEkOHBRqqUQCafwUrZQyg7sizUeOQarbOAK4O5td9hh8o
	 ZdQDneCa1QQX5L6OQbdg+s6jCv2NR6IrLZ3cLb8Nstx7++HDdWW31m0afKPfgrJz8IkHN
	 aWdJHDaSt7nz3I9VPJmqQOfgZb2sOWHdcQlMMPkAmXaadij3QPx+QObloA6L4B027Ktci
	 pPimGWfYJ7PyUmYnnK4Gd3EGcXY+y6imyyRvy2CCYoMRkXa/cGFamNVUtUiWqlq7eYHcc
	 OMn5E2M3VOxIjK9wJVuBGEAAw1GGAngo3MjmGo6TjkFikoMVyrLwNZxCNFG7QHTnJtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bjgpkrZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EED7606A329
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 17:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EED7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bjgpkrZ
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67da62357acso4494560d50.0
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:28:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269281; cv=none;
        d=google.com; s=arc-20260327;
        b=INVZo+Snb1P7YKFaPpmxh6zALB7j7x5/Y+5FjKvVr+PWQTgUW37V7WU2xbAJfFKZhs
         tX26W0D0qqZIf5yyI7095eTkgjYoxISvpToROfpieooGOb7+2Hv/vR9Mpt/MusjXgncb
         fdj65bk7cKiUEhJI7Z/dLiZeBPQAOUvnvDDpG8qpjnzxcwE2R0aIP0uheTjl1YJHHI42
         Uikx6j2Bu7r4jjDfPUrqddnHOgz5NadOejmtOREhS27I23pwPnlJjDdOdynHxBBHCjuI
         NuUP+n6nG3gU5PJdeEM/8ymkSgFEjj2hAdKladp0MPPWOuSfL5a/WprcaOmIa4mFoeb/
         69ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+iIjqIzddxSSE1zRDiKUT07jX8gRZW1J6sXzrfLXTtE=;
        fh=Lpphied0rxykyTfIrwor0lyX9oGc65xo45GeogSjSHY=;
        b=LlJKDwaD0uKAX3DB6zo53bxlHYpTv6eEMGipFMcq1cKz/5/mYvZ2piBAGru5rG61zO
         NMSnmW5wqIzpVhwBTfjeeu8Uduy7aGS2hSvz8D2UNOc2UHNsP3CSprgVf4x1UxE50SHH
         IWoqJrMGO2/h8FiXLLDcfEGKJi8HCw2kzD6q5tWC+JhSt9cDF8lFfrSFry8VhPK+7zp7
         v9053aY3IJY7eThxWqxGmTzvjnHFZXMZAgA7NzAqORaq4lYyn30zvDoig0TLS2Gd3sJO
         ZaTZPsRKPrikM4mFebo6If8230mtAO9Twbboebl+nU4ozqs6U5S+VopY1zIYQiwnGO5j
         w/pA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269281; x=1797874081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+iIjqIzddxSSE1zRDiKUT07jX8gRZW1J6sXzrfLXTtE=;
        b=0bjgpkrZpXnojy7eROSFPO5qcNilUmeXTFXHYUnxug/ZKH5hJFeH3zyNhNwvEbTfRu
         k+mnAR53xaiRtjXqQgeUaSbWnnECfBjbgjmLUc+j71qNjvdHPThtDX1IWx7Cyx/Azv+Q
         n/N3FY4IXBVTV4+OrNkUvZzeNFdbeWvQhM7D+k44ricCJBxk9zvenxbB1S/glh/jCZBw
         1MW3+IZzy0NHir4sEevPcSwagJJt3OYPWN7+Ahw1AcaEByRVC4TFmwVT+WPXw3Jp73kH
         rubwfKvPgVmOvNTISzc7a+YpbCdZccHg69wipkpAPAL7iuRA/OKshed5chjXx1RkJyt8
         Qhmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269281; x=1797874081;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+iIjqIzddxSSE1zRDiKUT07jX8gRZW1J6sXzrfLXTtE=;
        b=vGAuSavCykdWkTzrLn2xEVLLfEzS+6NnpDa1qSFrcfIRVooMN8t0X4zSEofanQi53Y
         saVdRFmhjhSySqePvkOMWMko4BpGt8feYdqVGePwXmQbKUxUYNrkOotghBMb1Ark+0cV
         An9asSnG+Rw2X3faq+ZH1dPtut1rx2peRrKEYSeY6gDG0w7GG7q997Y1NuKhdctdo1xR
         srM+I11PuF2bDlEhyQq9D/JNejgVIdcZx0pUzT0Fi4kyZjVs4J45rKsWr2sAo1xpgBWj
         LNw9jZ4saqFDw4HSWs9dH9vRblj7JT7jnld8MFYCDE6zq/BSbVJDMfFfPlOP20adO5oi
         xBow==
X-Forwarded-Encrypted: i=1; AL+hErGIHPFZOLrAtE+kJ7u8KJTDJRyVDV4nquVCcDdtmBSaujswYdpuYP/qdANuwnnlgAx+QLoO4asjDtYM@vger.kernel.org
X-Gm-Message-State: AB4q+uG9JZ2pKPZyOZFeODNZKRGNVfhElXy17MK60kxmDCNj3aeauca2
	jBbPn+oXrquypRcSahhw3PmT039ULuJHQ71m4u7vG014bxqGsn5umKJYXDgaY/9TKfO/qDd5FEu
	r8GLoBViYYJAvfMvy1XPzXoR9cY+0i8s=
X-Gm-Gg: AZFdTZeI0x8Dfvyc9gx1ULFj+/RPQ9mR1YWZmlOYCMfoQbyh72hERPbFTgeLbQwpnnH
	mqLOo5w5uNS4s1rd7z9RbF8sA2aKjaoP5qnWKRy1e0bjHyX8lWABxB7c3pZzIgp61RRwl2G5hm7
	o5+PtPTLke6y8L9VNbRNL4pLDR5RUmCljCtzZruxRGbMNVqvdUQ23tKPREmF0lC7ndnJrx0Iu5E
	IzXbpJEgN6wuJrO9oTqDqLdWoMtQWJhnvEELd5brCaaO/JD044BWfZmxg5zXN1aeSTETcifOHgA
	6+ze6MMpJTylSjcIMOMtH8AD159avOWEXIS3Z6qhmz/Jc7X/J3VySy6GLK3Ka12a5J+ocCqJMf9
	efEb9P8ouhdjP/H+NNqyKjASEzWHxq+ZhR9pNMEK4SrcKDX4ZATvfkuqYYJMTMQfndcmxoqX6ep
	xWOWlrRF/7eqmdZi0fnDuQ2ahGFGrilEKkU3+CaJxH4sXlALU7PESQElBYNOLLLSfQhY4blYsfe
	ysaCKJb/Gd9AUsAyz2uS0fg9+nsCiri+7LxjpxHKYA2Bjjye82HBEoST6hu0g==
X-Received: by 2002:a05:690e:439a:b0:67d:99fc:2e40 with SMTP id
 956f58d0204a3-680645e43efmr2064483d50.88.1797269281589; Mon, 14 Dec 2026
 09:28:01 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-2-gianfranco.mariotti94@gmail.com>
In-Reply-To: <20261214170603.121255-2-gianfranco.mariotti94@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 14 Dec 2026 19:27:25 +0200
X-Gm-Features: Aa3M54pRR2JrO0-8KXlA3qi7yfvJQHpnAtrRGGq-LWRVYyhyOK8jAXgpS01OpMM
Message-ID: <CAHp75VffHUre=AeXp3f5Xb9mVTH7=sKBW5+fuv+WWY-w+dviyA@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] gpio: fxl6408: Fix reserved register access and
 disable burst transfers
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:06=E2=80=AFPM Gianfranco Mariotti
<gianfranco.mariotti94@gmail.com> wrote:
>
> All valid registers on the FXL6408 are at odd addresses (0x01..0x13),
> while all even addresses (0x02..0x12) are marked Reserved in the
> datasheet. In addition, the FXL6408 datasheet explicitly states that I2C
> burst read and write modes are not supported.
>
> Currently rd_range and wr_range specify { FXL6408_REG_IO_DIR,
> FXL6408_REG_OUTPUT } (0x03..0x05), exposing the reserved register 0x04
> and causing REGCACHE_MAPLE to group 0x03..0x05 into a contiguous block
> that regcache_sync() attempts to restore with a multi-byte raw I2C write
> on resume. Meanwhile, the read/write OUTPUT_HIGH_Z register (0x07) was
> omitted from rd_range, and setting num_reg_defaults_raw without
> reg_defaults_raw causes regcache_hw_init() to issue raw reads across all
> addresses 0x00..0x13 (bypassing rd_table and volatile_table) and to
> snapshot pre-existing register values as hardware defaults, which skips
> restoring OUTPUT_HIGH_Z on resume if it was already 0 at probe time.

I read this, I saw in the cover letter that you have a real HW, but I
still didn't get it. Does any of this (except maybe Hi-Z case) doesn't
work or work in an unexpected way?

> List only valid odd registers in rd_range and wr_range, include
> FXL6408_REG_OUTPUT_HIGH_Z in rd_range, enable use_single_read and
> use_single_write, and drop num_reg_defaults_raw so the Maple cache is
> populated on access (priming FXL6408_REG_OUTPUT during probe) and synced
> unconditionally on resume.

Yes, yes, but no reason why. Datasheet may list reserved registers and
so on, but is it not working?

--=20
With Best Regards,
Andy Shevchenko
