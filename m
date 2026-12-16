Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410011;
	b=gPqW3mZjkeb7xE6rhp+dP8/TrKvTJnmtq+SVh1xPE+Q/M2++8iHAhwXYVf9/H7M9bNmk
	 fvywRm3KIpoZsgbHK2GvSXLGEirMGcmJNfAXcOmdRu90wRJUe6qZyHaGKnakBLYY/Q39O
	 ig+vrXFeLcrbr67s8Nxs4Kx9iObIy/mCWU/OwxWMWSRmqHyjULSyy0z7U+zzsFTdiz6VM
	 Y4fUa5ZMI7LPSRzW6TkZC303quI3Ke/WhqktV52fLW3vNQqRFmPyiZ4jyPWFAxz3WNVsx
	 ftpORqkAoYDGRwwgqhB2amdKQLyTVVo5PS1LhrqF4+uG1xmhiqUOZ9wAPLssfu8WEkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410011;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4MUtatBSHEQWylJw+yk4tGhCdVxopzOeNd40CZtMUBQ=;
	b=KZW5chm4N+LfyShdaQkwOW9zgV6Fv12L0A/r7SLWGfsmftEEeSe96Xd4ydn1fAdZ1mWr
	 wBhVlBpKPFNQgLX14WTCgQNiHGh9jRW1u1y4k/AtTFDLjCLIMPgwH2O/SfEqULNYRoNFv
	 E+3eURFJqwTGF1jN+9J9uqI+CXUceu2/nkFPElco/HluZjZ4VRtRIBfgtj834QJCEbWH/
	 /m2ZeHvIMVZmQr9ajOFriyyc/QeuK7bRfsyQ0Lt6Hcro+41d/e2gRNhl+6K980V8i1o3N
	 egjj+IRqS/4l7tf2cHKyI6nRdM28tN0aNebRpvMjeDV7lVH4RUw1Sah4ZSeWy/GaWSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bB0KUkE2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04A2606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bB0KUkE2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DE2E1F01562
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:33:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410011;
	bh=4MUtatBSHEQWylJw+yk4tGhCdVxopzOeNd40CZtMUBQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bB0KUkE2Hexj/HFHEVMoCVxLN2L6KMVIr0Jy7nnaKIjZvTrVmT8XMgRtHe2nDvf/w
	 qC5aNgbWNYEj0Xoge7VuzvgoVnwoWgOycWzpS/cJblawEUgtH6LmWKgtbpOCWsMlIW
	 PNe7Su7+asiGMsO9ZiqUupeZGBvL3CWgxlDRxR8dEFGxilCwiKZEt6zp6aeN0NKpkX
	 3JmWX3oEycR+bON8dtZRV+OH2Yjvvx4/KDo0aY/Kl4C6R+GPdUDLC795B4oIi9sqMH
	 1RDr0KjgvPb3o8J9AytANcI4PQ00+4XjvI6M346JYvCX4ANSoU62UW+2HNEkkcPvss
	 i0f/Rjlp3MRSA==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso1484583e87.0
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 00:33:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGPWov4K09vNMMcqWwH6ucPoYifa2EsMNGkizMSgJb5BLohiR1nWQXEZNj/Qbnzs+ZeQ5R1nPy8eFDq@vger.kernel.org
X-Gm-Message-State: AB4q+uHS5XU4bynlPjp40/saTtTJofOgk0nmYQPkZc8scvc/HA2+/BCq
	Sy4cinhy4l3ZxzdN25mePu2SNPNXQfX83Kp2NZiMP2FHKrmX+5NL2Ex1/nxcy3s96Kx3VGXSkrX
	sLyAXJfqbx2Yn6ZHrKwWR793HkHnDmvk=
X-Received: by 2002:a05:6512:1255:b0:5c5:49fd:1b43 with SMTP id
 2adb3069b0e04-5c54dd11ee6mr514341e87.15.1797410010418; Wed, 16 Dec 2026
 00:33:30 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209155314.2686390-1-mwalle@kernel.org> <20261209155314.2686390-3-mwalle@kernel.org>
 <CAD++jLnR-yw2tE5k7-vt=nVdcGEu0LOg1V77PVWZF5V8mEMECA@mail.gmail.com> <DNKAJM6Z73NV.2HCR6O8RSDJCT@kernel.org>
In-Reply-To: <DNKAJM6Z73NV.2HCR6O8RSDJCT@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:33:18 +0100
X-Gmail-Original-Message-ID: <CAD++jLn=gMq+zbXwNq2ViLgUW3aPXfrRgX700Pce8T4kkTM8sw@mail.gmail.com>
X-Gm-Features: Aa3M54rhCknLeSlCq0iWBWLiEOofbXA_Grk-T9nLqA0Ff4whm4T3EnSYJDTHqJo
Message-ID: <CAD++jLn=gMq+zbXwNq2ViLgUW3aPXfrRgX700Pce8T4kkTM8sw@mail.gmail.com>
Subject: Re: [PATCH v3 02/14] gpio: regmap: remove gpiochip before tearing
 down irqchip
To: Michael Walle <mwalle@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>, William Breathitt Gray <wbg@kernel.org>, 
	Petar Stepanovic <pstepanovic@axiado.com>, SriNavmani A <srinavmani@axiado.com>, 
	Prasad Bolisetty <pbolisetty@axiado.com>, Tzu-Hao Wei <twei@axiado.com>, 
	Karthikeyan Mitran <kmitran@axiado.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Lee Jones <lee@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Long Zhao <longzhao@ambarella.com>, 
	Joseph Telaak <joseph@telaak.dev>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 8:52=E2=80=AFAM Michael Walle <mwalle@kernel.org> w=
rote:

> IMHO that should be fixed in gpiolib and it should provide a
> gpiochip_irqchip_release_domain() or similar to keep the gpio_device
> alive until the external domain is gone. Any users would then have
> to call that. Bartosz, I'd keep that for a second series if that's
> OK?

Yeah. We need to avoid this tendency of Sashiko to expand
patch series until they become an eternally long string of pearls.

Go ahead with this!

Yours,
Linus Walleij
