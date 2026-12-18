Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620615;
	b=pmap5j7By1VZDV0BUtIO6jfjMtfT1dh4nMOBnJnzMJoF509+wDn5PJkNpp2xqpbhodC6
	 /9gAv8TUxbIxJcTSduokLx4IUNYNJiUi/JXmsknVO1gYnCrG1CUMdTI6PlCycvYxgLGKU
	 93FZY+yJOvH36prUN4m4Z0f/DcTLOp3/nblpDPrxn2Fl9U0nmffXtAFmwxyiHHe0Rjc7W
	 jWIZm3HJh0Xako4zZr8vTOCYVSwknHN4pKbb+FsjrBg/D30lm2QLys204+qq75iCqQuD9
	 L0V++3n8KF5i2NIcGPH7NRt/jfXJiHSmIP5n19rC6qfxmUI1IG33lINznLXtO4d9FTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZHcq6EQICsHZMypQex6VgFIZppdvpqFjg7Fre164XRM=;
	b=hVKzXzKGaqBwcbP9KzGl8GC+Z0r6RDH1aI8hbjdpVaka6GU1njJJRGebIwiRdT7imj1h
	 l62ZMqnwupq5Wf6Su+PgFNmbvt0hbY8/MRDpXxbsj9/SogwoM/tjTldsXMEBxJLoKonlR
	 DPw5JFmRsyArtBrfcL/H/p7SyjYnzz0fA5e2kyDteatNVuldKzk0yOhtL3AXlXZt/ETV4
	 wY1Wsr6Drfdn0TOiuT2m6NPUYHxe53w/Ga9xHPh1Zq5e3lAlo5UWbsdW6O/Lktq4Ro0Jz
	 hU+HmwPUrb6mGUQjadFGUDkILpcxTnPoeqLFyeRZZVlBEelv16VWefXkivepVpSGVVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqLQzxoe;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7188606A32E
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 19:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7188606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqLQzxoe
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so20717865e9.2
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 11:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620613; x=1798225413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZHcq6EQICsHZMypQex6VgFIZppdvpqFjg7Fre164XRM=;
        b=AqLQzxoer+5NEnmQjeDcE+hBB6ULvYhppX/ympQ5w2uKNC5ldR0qT0uR13Q44+TxGc
         cHBdW0fE2vC/kiJbevmVwZOOOH8MBrZoVVcUX1yocaVPE63D5hE1LNw0tZSPEsLJBScv
         +MWIGpRt3xILw8Mf7mWDhebxyba94hexQrKcAm8oyvAmt4b6xUJnd6m7qw/2FUVFLgc0
         LJnjh8sPvW/K+yZxwgaRSck3bTBBvTbDeB8CsMGsBZdCpeTOhmojyOFSczIa5xfSG46e
         Di7GmwExwMdhwMwSO4PxSKAl8FxAtOardWAbqh+H8MdPb8z5oWdOVOV90MycX8OkWpkW
         Pm6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620613; x=1798225413;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZHcq6EQICsHZMypQex6VgFIZppdvpqFjg7Fre164XRM=;
        b=MT5bvXrE+4XfZOB8fZlnpVQyXtMCUBjEwsbeN5MCJyaFScQaQyahCTMujh3YiiTMha
         UWmkJuBaqKS0eshdk2AiK/vjJoaO90YxL0MwCiVxVreykQXtg81PxOZpZxY9I+VyuK83
         gJC7BdJDPZBZ2fA1PGIHYfkQ6mW/HsTa+9vopqZccte/1fCNXNsc9BlZMJwEIxcRBppR
         m4s6/Z10a5AoFYPeccarvOLFpp3m85AWBqT04Pt/81p8MQUStwzU4mZQy4mS4w95GtZA
         hpyA215bU+9Nf43WkJZdBa4ImqKZznahRFNIy1yG+bdAid1WYP7f3ZaMPeldcYP/ODA2
         Vijw==
X-Forwarded-Encrypted: i=1; AL+hErFGkC58JFiVuq2J6jE0gN/4P7bPY2pfTT+mmuOYS72oDjqi7uCYqYaNP3aGGm/DVsihGUhZmqF1Z0mJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFZAR94/t3tFa1WYpmGGvgIjwAjafXHujqWz9kJ8Hjg24MIWYYS
	rw5RORUQJv60P+nyT3XcuUT52rUReqPcDWA0xelHML84n3C8fzhlyno=
X-Gm-Gg: AZFdTZfOw7DV+R5T5cKjvmeIHaO8lozkqYN/toF3uCXzOIPrj8J01LxSeEGxjqu2DQk
	YxVBZtGRhoapZUQC2R/wr4hwDhEBpfsX2qwwf6Y5ry6MIxoeXN+JLKxXMWqIhJPp25pulVL5SiI
	R3SYfr/5ZXpxAJDBbhbEM+Yi39SqqiRrPaVKXuxvgPNx2Mfk2UXwss5Q/5HOzIJZhmulfhUIB7e
	6IFjWsBjBHQPFfcjGk8hAxpxy9wXzsbVZ1qH7XCTNGV8euMpHtJ1rUqtjJXYJBuwYyPjIM77zRV
	YTVjE/BqusIhgwPcHGQ3rHgXWhio0f3qKC+BfYqoO5WXleQk2GXDkUTiXD7Lbm3dMbslCoXJAHO
	sfia5VRW+zdehZVfOd86mn/cfJLNJfKOoZKfiSwfHJX1vdXGd9/Z7zwTRHIXr/3FGJnU958QuzL
	a+sl/CrjJ+lcUnStueh53rJh39FVvtLuNY3AwqpPlUCKGcXmzDYGHHYf3sx9Y25aVouqh8vqWfG
	BRuKbVfNLoIakrx+O0JPCpdL8hIqz7PQlDd79qzRLp/kUzfk1WNhlHXPqdXZG1QYfHHA1WiNBkC
	1PHQfUxkudeLD3oINDkKyM2kuHnsOvtxe2WvMXWKLhv4u5sze6xE7+wp07ogx9U4LZmVrtCqVVk
	D0J147zWLAj7J6wPYHlIoJ1qgTg2qJ1JKYZB1
X-Received: by 2002:a05:600c:314a:b0:4bc:8888:bef8 with SMTP id 5b1f17b1804b1-4bd9e0eef8dmr123502535e9.35.1797620612537;
        Fri, 18 Dec 2026 11:03:32 -0800 (PST)
Received: from gm-5411 ([93.145.31.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46e4c64sm32533135e9.3.2026.12.18.11.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:03:31 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: linusw@kernel.org
Cc: andy.shevchenko@gmail.com,
	brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
Date: Fri, 18 Dec 2026 20:03:28 +0100
Message-ID: <20261218190328.46030-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAD++jLkugvNnPN-8QRN5h6nTSrKJjKruXeTG54kafLAVYaGERA@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-5-gianfranco.mariotti94@gmail.com> <CAD++jLkugvNnPN-8QRN5h6nTSrKJjKruXeTG54kafLAVYaGERA@mail.gmail.com>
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

Hi Linus,

On Wed, Dec 16, 2026 at 09:57:33AM +0100, Linus Walleij wrote:
> So what about
> case PIN_CONFIG_BIAS_HIGH_IMPEDANCE:
>
> and
> case PIN_CONFIG_BIAS_DISABLE:
> for disabling the same.
>
> while you're at it?
>
> Rename the patch subject to something about implementing
> line config.

Sure, I will add PIN_CONFIG_BIAS_HIGH_IMPEDANCE and clear OUTPUT_HIGH_Z
on PIN_CONFIG_BIAS_DISABLE and PIN_CONFIG_DRIVE_PUSH_PULL, and rename
the patch for v3.

Best regards,
Gianfranco
