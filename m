Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709230;
	b=XourbS1L2xY0BmnyKxmrmbGebshXUW8/hi0583eZaHJiANnwGIVBNgloqnm3JczTyQMs
	 u3WCz7fzT7t934mRcFoQLEdgb44rtqSI2FfrOceOb5cDIxMtQUX9UfhWp8MRRojaRg4Sy
	 4ZncP/uE7rOmy9VdRyFkfrV78Qi+weFMjkVFPAgM1KTBjatyOF/9ykCKlDpdCzwI4tSTk
	 XSUChG3FQumNsqJE8/5pDp/2Ta3KzDl1nylj6B//iUBWVRd/mek0C0bRHh0nrqKXNFydL
	 KRQxbd/POA/WL+3IGIUI4KzjIaC6hXDSoT8GerP2Q0uB9xX4CDG3YBwCq4Q3Z0qG4Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GL+DD62Ll2wM5Ex8I+8G5ARw8afTtWDikVhM36cvtlw=;
	b=Pv40p976XKypeQNRlqEyYB4jDwxaGud69LP7rikmCofFmJNE5MIVU0E+QCv03wm8GKps
	 oYt53SeKUtO1F4vuwb6jo/0f4rWhFHKwb6JGtlt1i2+Etlr9jdJxI8SE0Ob6TH/wheTRg
	 mNCSAZXoO2nfuyap1QhYpw1EUCeeIGIG8+4iLOWRZCaITxnSc6SzfAjE5OLSt9vp0YibZ
	 MaeVPW7G9BGZGyvEsWzKnKrilkLfUQyC65otPc2o8ZA40VGXGJc2ELho5YrHt7dzOGavE
	 zmm5T+lz/96AzBxHKlE+u65L1sK6rCXn1ime+0N1mIFxDgoKw1veE5tvLUbKWSQ1kaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIHdLsft;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70831606A330
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 05:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70831606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIHdLsft
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so879870e87.3
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 21:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796709228; x=1797314028; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GL+DD62Ll2wM5Ex8I+8G5ARw8afTtWDikVhM36cvtlw=;
        b=YIHdLsft/Wlxw3Kv8yt4EQEjLOBxNPLobiD33QVDdKRrPiVOBvccH+y0cpdGqUUrUU
         Ji1+9Rp+v2Nx/cCo2zXaS/vtBprqVwRzg9oc0Zr00McND34Z9QwBIlt9kPVNn6oNE4wD
         JmpxZB1kAO27Xj8E55QIAnw+8ZVvUfIIkOU95SLuwUMG63KSgYjubqV+MxB2hkHFBhIq
         HiROl9/wNuWL+DXvc34Csk7Mui/itILWPu4D7oNNXnW/+ttEuYqp1KaMxpfuRxBHpXNM
         pNrYgFaGJYbbbdWD2zACYxSb2NdbXUj3S6aQmVr/OY6vDnqbfMk4EuG6fZqZeDG0Hyyw
         ivgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709228; x=1797314028;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GL+DD62Ll2wM5Ex8I+8G5ARw8afTtWDikVhM36cvtlw=;
        b=EYmOEy7u0kojAMPvndnBeA1MqP489hJkVEM/znPnsnuUGe9KAI0gsPeO7qMp2enJgx
         66JdOF2yCUFcRg//8hVvtwRWsgNidAl81NXazIvgOW93tvX4ibv6mEIO6IW4sqbMK8ZB
         NjhUPY5ehWhvxMux4Oo9crVxaaJSOiC7mCtR6o6ljT3YOLqfUpigk9gQu4EQpzF59C4E
         So4NL+BdPFLdWFG2Xza+fr/cj4aTs1fmh9+TT4asWirvDEGUXqYHEyNKPuvYBxeP5wg0
         5gptHeGZTlTm0EW3ObIB9zn/tDsPAU8NJ7MZtJgqabXHqZ1FU55bU97EzH3r+ANSRD7m
         0Z9w==
X-Forwarded-Encrypted: i=1; AL+hErGrPPExN63P3XE+zF55ekEMgGpwJgsHR03KNu+WdrXvUwvDjd2tcJpRuP7fbIxLP3sAXIJcE1DFqP7J@vger.kernel.org
X-Gm-Message-State: AB4q+uGB2RFIcnIXjLrX58ELnIPcJQr8p1jwm8GvfAjNOHTsLEGUkw/e
	UOQmJeBRnYdnkB9WY4e3kC7Ouw1DdkGSkIRxLMVcoJ1vM6g9LZ9q/tEc
X-Gm-Gg: AZFdTZfgkf3bNlUhVH34C9kqGlH4i2b2IblgjpsCx4wnqRW2o78E2zeQbM2f9MEInkJ
	A7myFIZxjAFD8s9RZGg2NpoFp2r2G4LnCkMXCUd/s+Vz8ISmo/9xzaYM6bXePNbC0V2E6iEAVIM
	vXAkUzFuuHGAAWCSaP3v787T/7ustv5JYPsm8a/SDcJNeNgReZKWg2dq3ywu244AUy4Ip5RrPl6
	orSI2D2VowjKC5AmDXf/SOraBSDHgTutPbVPua+NhY5sb9nfRC7+OWy0n9VseIEclzKUDjhKVdR
	60B1Jp4Ewl0Ggq0AuyqLk61VDPsls/mMJ0xp3I6BJ4ewtshHoNUtjb6REceV6juob/TcLDb3taT
	4YJR5V09wZ7/7d36QzO2na14QXoJH/ld9cWiBSApEtNn6dx9FEHsPbsf0tpOTe4+fM2tneIhG9s
	mfrR1s528mGMB7jCozSuF6y2Vd61vqC/+KpmS9bvWK/aN/IHPz/lQ2oH62aMgEjpIf0o+Ngxk4t
	kJ9VJbjeJtqLvbQl9WrFHEi5fAgeQNMAhD36iWBb8exka3eR4MHA+iD4P4RPi0Ho6ILXzA8Nfoc
	NS8XewUzUiDIBT2CSezgTf83+Yv1HhwnvXo/gJDc8dffxnn5Z3deDfs=
X-Received: by 2002:a05:6512:12cd:b0:5c1:445e:280a with SMTP id 2adb3069b0e04-5c3861669a0mr3006487e87.14.1796709228442;
        Mon, 07 Dec 2026 21:53:48 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c391b01c3dsm2304881e87.36.2026.12.07.21.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 21:53:48 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v6 3/6] clk: Add Cortina Systems CS7542 clocks
Date: Tue, 08 Dec 2026 08:53:35 +0300
In-Reply-To:
 <179669055753.4.13751204587311899583.cs7542-clock-review@gmail.com>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-3-553dc4c01460@gmail.com>
 <179668337328.43109.6911296838204536087.b4-review@b4>
 <179669055753.4.13751204587311899583.cs7542-clock-review@gmail.com>
Message-ID:
 <179670921536.5.7727062866260949945.cs7542-clock-hardware@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Brian,

I tried the split provider on the Almond+ with Linux 7.4-rc5. The
Cortex-A9 global timer came up with the early APB clock, and the
clock-controller child bound later and registered all three PCIe gates
using the MMIO enable operations. Both Wi-Fi endpoints and the xHCI
controller enumerated. A direct read of the USB disk raised the xHCI
MSI counter from 195 to 202.

The shipping Almond+ U-Boot reads GLOBAL_STRAP[3:1] at 0xf000000c and
indexes seven CPU/APB/AXI rate triplets, as does the vendor kernel.
The board reports strap mode 5 (750/150/150 MHz). The global timer
counted 299,942,167 ticks over two RTC seconds, consistent with the
150 MHz APB rate. This did not measure the AXI rate independently.
The registers confirm that bits 10, 12 and 14 enable the three PCIe
clocks. The 24 MHz SerDes PHY reference is separate. I have not found
which inputs feed those gates or the PLL/divider topology behind the
strap-selected rates.

Would you prefer a first revision that exposes only the verified
strap-selected outputs, with the three CCF gates deferred until their
parents are known? The PCIe series currently consumes those gate IDs.
If a gate-only representation is acceptable in the interim, I can
keep that dependency in the combined series without assigning a
speculative parent.

Thanks,
Fil
