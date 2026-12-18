Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592908;
	b=Dmyp4bkWu3rt3rN4Q8DOXLe1zlLRNIMawXXR+z3ecgSJ++3AjdcHRSqK7++wkbohtfFU
	 ldpGDWvwsxmEtoMTN5cHWxUeTOiMlA6bPGvd0vN4NOoMQ+mKXRRGZdfO1nEC13iP83XaE
	 APDSSnj86rcReb+jrxuny+9P4GEGxdc0lG9nmg3xB3FVCQwGAsyaot7Vsq4Z1+Vv6TLxo
	 oqCo3ZCd8xmFD3lCDQQETOPeaH8Rj4NmRpne7kkH9CP2u45dfmIdGzzg0i/xGvzXu1KPI
	 4uoPT4Dwo3CKH6CDuw2ETg10Rb+yfFntgc9myZX9FUxS9ZIAdvpPrxv6EyujLRwbOtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6A4O/rQBwY3Gsz3AWSK7Dxg1nA/6/n2dHkv1tSRCngc=;
	b=v2elzXos63+f6Je1sqNK7G1cZdhVlhppKBLl1O7poulSu5/a29d++i47QoyNUs5lV9KP
	 QbVAMnFQwzKNoNU5/CpZrsXpuEa4y2KpiOhnJZtfyo3WmeQrBX2SWYq3FEW1oOcFo51mv
	 3hLe7YZfkv1BsCTAU+SDCqrhInMzxXUZg5reyRJ8Ix9D/4upy+Cn1kM1j3RL04/l5p+PK
	 ulEbztK23PZFN7OA5PvR9z3RPw3jz8PTD+w2hMdbitqnVU9ff8wl4rFmRjQ5FMweaxPYK
	 TJEG6LhSmZCsRTFdMQrSSVHDnOHqCvBWqszYn4nbP/h7LmZ/ajQsAxaKDnGnw5nMBhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u65l/3UA";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71349606A32E
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 11:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71349606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u65l/3UA
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so4621395e9.0
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 03:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592907; x=1798197707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6A4O/rQBwY3Gsz3AWSK7Dxg1nA/6/n2dHkv1tSRCngc=;
        b=u65l/3UAle+oZLc30atWETfcJLFjUkQ2WooGbKpceDeY6s30D4aCJI/XblluyvqJrT
         J9XBD86l8fo73Y/3SRlLZ3UQ3f1aarmgKRfTme5+KjgxXLKcQIbfWpLwCbe9mej+JRJr
         /g9CMXqvDl2UoCRM0x0fGVVnbGkgiCPWWEdw5PCOrtSOXbDX0KZgZlco6Y8D+OJXKtgA
         05vRKrRvu9ZbIbh/0abr3X2HKBw0ZhvsKjCTrhGTQhr1cILKBK7E/uOTc/gn/0TdLTs/
         TO4/Kh3eGUzxNuV98nbYMrM1yOhT4oyVvJE69kVy4kMEV+PutyS2ovf1avlMTOBDLG90
         Cv0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592907; x=1798197707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6A4O/rQBwY3Gsz3AWSK7Dxg1nA/6/n2dHkv1tSRCngc=;
        b=RHfZpUzJRxCbvKrKO/t+fubYMfFbmfb+NItx2vH1MTFrAB/h8Wm59gWLE6f3ddjKem
         TX6+hRFtjesMRIpfm3XDM5cg6tlTw4GVy0EPiCf3da93GnCps32DRpv5xOXiY4pbCgbZ
         owO962yHX7iVxpnRweKiqnz2MnSeiMx9CvOi354M7WeXoZLIAIdSDiW8rbOO2Krm32R7
         fAjLSVrf3iIGaZwJsDHPaX3jQmmc++BwJWfemUP8n6z24tDeOOnUuSfAyhPPH0q3A/Lf
         WxBqMOABhX+WhL3oMPz+jXWq5zs8gEt/beW+4YIatqXzTge7Oae0fgecDGI+W5sr0mIP
         Omkw==
X-Forwarded-Encrypted: i=1; AL+hErE8sG9zyAiOJTKpC/2+I31PD6HZXudwwoh/vVMUHhOrgl0r1p2eHZk4XvBdwhxGpUsOHI7Z3ORuTbXz@vger.kernel.org
X-Gm-Message-State: AB4q+uEHFtzKtp5XHTcVKFRn1RIxYUTZmcOMOm9w1GbeuccBemHomuxp
	TjTc6bR46OFC5cP3BTt8ogAwT7MS2qUar/rD3J8iGEuAJYjmzUH6pXpw
X-Gm-Gg: AZFdTZe0QvVO4oTUq6guBYD6vcrJ+MlfdOMrFvz/KMuEegpp6Tqw1ngE0cRuwM2m7nt
	bKnZiMcukLx8M+fLEa07kzT8sDK3X6dCkkNyb/FjD7WgdEQ1s2tcSH9xNFQubPswitjP/ffDakA
	u4KkImxj1bwempEElMkg7B+N48svd2lvKT8V2otWVNzGLN6K1zIgdAO4onK2ysHsGylStzz0eWJ
	v9knGfjKIxaLWMM6DEJcFVwszIJwDPu0h3eJAq6I5jNyrjWjJXBZENjNm7vBk5hSvsIlisU9Odo
	fAmldDNQvO/ZsjwaHnfAxz+Edbi/r/H+O8YeJZ7gzQo6W2vUv2TSCEQiN55g2q8parPsIpgKh2S
	od/bKolEu8C56xTfwXVFP83sc/3XQCAzgJ16Sw59e5fhHHmTewshQxUf0N/mWzuVZ6GvOKCtAo3
	Bjh2j4jYE4QkUqMrQH8Y7XZWqwqh4lUvAHYmCt2ecc3USUYFNm1uMtz9el47JV5VzfdG7DegOlo
	BKblfS2c+TS0GSB2k4PenEmemMcpFXryhWewVGK+vvoiJyOsAPV9OR+uFwGhiQO3Shc6jQrj7mG
	fBgCP7hlmPINxgajiPm0Tfok3TrzED9OYhuQBhszjT/r3hEHcg==
X-Received: by 2002:a05:600c:4708:b0:4bd:9148:8525 with SMTP id 5b1f17b1804b1-4bd9e0f3413mr89821235e9.6.1797592906569;
        Fri, 18 Dec 2026 03:21:46 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm282628965e9.11.2026.12.18.03.21.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:46 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Michael Zaidman <michael.zaidman@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Maarten Brock <Maarten.Brock@sttls.nl>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH v5 08/16] HID: ft260: uart: add modem pins control via ioctl
Date: Fri, 18 Dec 2026 13:21:33 +0200
Message-ID: <20261218112138.31569-1-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-266077@kernel.org>
References: <sashiko-outbox-266077@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Linus, Bartosz,

On Sat, Dec 12, 2026 at 10:18:14PM +0000, sashiko-bot@kernel.org wrote:
> Can ft260_uart_tiocmset() hijack GPIOB (RTS) and GPIOF (DTR) from an active
> gpiolib consumer?
[...]
> Acquiring the modem lines through gpiolib (for example with
> gpiochip_request_own_desc()) would prevent conflicting ownership.

Sashiko reports the same thing on patch 7: CRTSCTS takes GPIOB and
GPIOE from gpiolib without checking if a consumer holds them.

I see two ways to handle this in v6 and would like to know which one
you prefer.

A) Keep the ownership as it is in this series, and only make the
   errors consistent: ft260_gpio_set() and ft260_gpio_direction_set()
   return the same errno for a pin that the UART uses. The real
   arbitration comes with the pin control driver in the MFD rework,
   after this driver is merged, as we discussed before.

B) The UART claims the lines with gpiochip_request_own_desc() while
   it uses them: GPIOB and GPIOE while CRTSCTS is set, GPIOB and
   GPIOF while the tty port is open. A gpiolib consumer then gets
   -EBUSY, and gpioinfo shows the UART as the owner. If a consumer
   already holds a line, CRTSCTS is cleared or TIOCMSET returns
   -EBUSY.

B adds code to patches 7 and 8. Unless you prefer it, v6 goes with A.

Thanks,
Michael
