Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269473;
	b=VnsFOur7Ak1b4G0ofE3muMkNmAiYog3N7FbMCxsdhm/XFuZPAtT/ve2PdkVbytiQIfB3
	 FKyxZw1NVUJcvnrUHQC7FjNbCGHvwOomKm40d7LpmDaTMP3H+vWYpc3i2I3EbiyAlmwS3
	 CLNPyt0MkXuvPxk4is+6ezU2P/wf1F/5ChNscV41Bv+Z2r4ZzhsNctBDNQQkM1lZxKGce
	 h1uuvPhblxYu1gSXBEzmdL3Fq6ayb6CaED0SELuYLCtsGobA6nNA2cBn/C/JJ/4sVLgGo
	 pm0mYRtaL+h/Tdu8DsM4Le9+seTyQnH2YFOVWLMC7ZbT9D2amaHSVZdpPlG5FnIcOTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SJB7h4dnZNEoTxgkR699+kwdb7GqY1LCBVByY7KmtQs=;
	b=ZXh0Vlm8WGEdoSQ88tkR5OpLysBinaLRJOCIn0e9LVvzYXAqGJw63ODzS7WvpoQyxYia
	 fBdvIEjwSkicdNnFXpU5rmfxHI0ZSZj+vncNRxMm31i51SJ+I4KM1AHvCpnHk1MoRNN05
	 w4NELYBhyhxIdow+vMrxk9ztxo+Uwysx2cwP7kgrgOrsoZPwN88Zn2GrEgkNyXrqEIuqL
	 J6LGN6fWejZd1mSDbCfQ2ymRnb06IFo/ZSwMOyHHvCDArOjFrrLAGdUxM4b/2Wil5kZ2r
	 WTlKUzpOYkdRr7UQlX67/aOHZRP7HbUSgqfB/92+5xO/NEnN7BOP7yEumpDULh2ttMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqGEnj0t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23300606A329
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 17:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23300606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqGEnj0t
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-6804a308d57so2946985d50.3
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:31:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269472; cv=none;
        d=google.com; s=arc-20260327;
        b=qMIL8+WHSW05mbypabFbICoRThu0kYESU82IgG9W28VP/Rtk0kf8pVuI0wNviG4OVA
         9hGBiooClBlpoqXYurQFRl2h49LDmJI/mMni4V4ozbjQNmSrkiKjpWDaG/QtpCGhNpEN
         RfK5lXEW1N4jEOlU1BM5mcSC4XVRQd/YM0eIvxLsEEi8TjxroJpuNws9nG5X5S73WxsS
         GJbV2wHFZdO/9+wCWg2LX047PgUQ2BgUhnLLIN5ulAtymi3bV/tCDed2ML8J1PZ1+SZM
         dzCcmCUzP3TcCRzyTZ7SavGH7xAV6Ns/bqhe6o2yeGuFdh1QbJCvHcPPVT/Aibh94KAP
         pDCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SJB7h4dnZNEoTxgkR699+kwdb7GqY1LCBVByY7KmtQs=;
        fh=7F/uqc8cxith2PzwrM9H7s8i0DR+U+6NIAkwuxBcYwk=;
        b=QO2EwFa6q8QFmtyyfkhk27JhCdGlAvSw+WEosKr+ITvzAzx6/SBSB3hRjgi7r85dLv
         hMxQGiNoo4WwhK3asCjsQoFv/OOoLfAaS3ufl6vK0WgvrGwG0+2U2bQOak/f/e2yRLRv
         VULmiSZB3ddvESb/vCTYT92QOzCdcevVXegh9aAyrg73wnHhw0/9WCvk+F9avozA2ff2
         +mHvGDHJmpnaiQvrMV7VE9pY/wxMMkW/u3s+LTuhWEk6VOLC3tjlOaqFUiA+Rz2XHdy5
         MQfoYwsJMrTWpb/MM7UbQyYVsKFT11Md1VdwiTIP3lGgnk6C5oaEaf8RzJzC0MO6xMTy
         CyZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269472; x=1797874272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SJB7h4dnZNEoTxgkR699+kwdb7GqY1LCBVByY7KmtQs=;
        b=aqGEnj0taZaEGv9Qfi/3uJK1tDZHKNhyso748EBgLCU9FfD84BUdsd/r8ds15q7+/+
         Kj5FlKna3OH6b+m6xHapGw6Kb5QzDD2huWloAvj/i/t1uyf1I5Qh3PTjmndqpTAWfY2K
         SZaEkbNd91GuD9h5paz4/S0EjL6LNAihMsGaamja24Q1GCdy5uESfdBogQb2jZ0TwZtL
         v7Pc9A7X75Hv0qmCcerkljvafgE5u6Fuxsi7j4C54ylwmjiEM67CcPuRrPoWR/uX3fnb
         WvS6QUtr78goyketFezk7BiuMUh5te+QDiQy/M7+RC3IxQz5fRXC/q90RXvIpGfhAYME
         wIYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269472; x=1797874272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SJB7h4dnZNEoTxgkR699+kwdb7GqY1LCBVByY7KmtQs=;
        b=ZjlNPDryp/uwLs1KNnZQZgjTp5CYOahQQpWUSfMpE0Z8jcRJQgEhJGNzspj2f918U5
         wyBg2c27qwSavgy0wWhOx0qGKNzdce6vRO+yQY35QFxj5Uof+aZpy4U8zG1gaUhENQ/K
         ANRxdBrtEUa1jEmPiLQZZkvUHTVPVkYY7Qx1JGYvQNwQ0uvXZfaTnZkZKIuT0XnnKXel
         w9JPomXU/taDB26si457Mcd6yUbMOgiFXE5pWvdrfRHfwq+Ccyc92qInD6Tbclhfguv8
         33KQHOkHnaUFtNYiCZmjKmqwWAAFZeBB5PqeDrtCey8RdkHcIKVq1kQ8HhvCOhEmwwcL
         NVkQ==
X-Forwarded-Encrypted: i=1; AL+hErF+98uAg+U2dmIaA+gGIFJKW2gi0zLVyVtQBRpjI6D64pjnbb5SV83kq5yuV7ErTHpfY5/9OboeTcRq@vger.kernel.org
X-Gm-Message-State: AB4q+uEbJvh+DvDQtWO3wXvgwGpwyXkA/yMAKAj4tcN+HDTMsmJzAm5n
	AobfB6z0sFbNKwB0+CGzvCdhksUsE1hP0hz4XYfDsOmzSIwS+EG0Ro+SsIy+HttA97ALBHR08Nq
	t4EWFg1/d77h1Ma8BpTZk1VtMJYObnmU=
X-Gm-Gg: AZFdTZeJAegQbYZC1b3FSCvVlyr+FvwVJ6AlmM7b2g/j72jvuwqHMk7RvLZc1Nmc2tk
	vcwXR7N3UnfUIxK7XaUYJIIhffaRSO/Ca3myt7Pj3jHyiXZWSjxE8Apt0wtI0Hd7KK9XRDqUTiP
	Ow6jn7wlXh0NA1+M3NqkTkAHKWAITCLTAFe0Bl/O2kDLWcWG8RklSPprlqAc2Ojg8ZJ0habTjRf
	TIrLYlU7nUws8JV/GuG9SSNCDVw+9Q0f2Vu2f43sm13/ix0JvJV0E9NfXyYbgtebZ6b1sGnXrEc
	xIbk9ilOgTgoN6JE+qMZuyVbVvi6B+LxEoDQLSjFVmzlm3cWA3XXFDstKH2VIQx4vme5Ep4cBwN
	cpptBP46tXupnXpdN5DDAHasRHI9wI/7ecKDVZK0iQIa0R3snxalB6+cvdmt/N+34kApz1QjTM9
	3QrZ/oIVojp/OlDt57XbHPn0KOZLjyMNxzFIGIhAT5a6yMRqpuc35WpT8WYZsNquVLFwD0q13DP
	L9zKadGu/Hdi20Ho73W0HIxACX0cuFofu7909qX8vio9hetXnS+Rn6WY7qKLA==
X-Received: by 2002:a05:690e:191d:b0:67c:2755:712c with SMTP id
 956f58d0204a3-68067e1bf61mr3403147d50.49.1797269472151; Mon, 14 Dec 2026
 09:31:12 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-5-gianfranco.mariotti94@gmail.com>
In-Reply-To: <20261214170603.121255-5-gianfranco.mariotti94@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 14 Dec 2026 19:30:35 +0200
X-Gm-Features: Aa3M54oIe1uZbGMF2N3ZZ0KQ3SPv0bE1IOvGjYrKA3uhxr36l8jHZxC_TOlnxLY
Message-ID: <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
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
> The FXL6408 and PI4IOE5V6408 GPIO expanders provide per-pin programmable
> pull-up / pull-down resistor selection (register 0x0d) and enable
> control (register 0x0b).
>
> Expose both registers in the regmap access tables and wire up the
> gpio-regmap .set_config callback to support PIN_CONFIG_BIAS_DISABLE,
> PIN_CONFIG_BIAS_PULL_UP, and PIN_CONFIG_BIAS_PULL_DOWN.

Ah, I don't think this is the right path to go. The proper one is to
consider this as a pin control + GPIO I believe. We already made a
mistake with gpio-pca953x to not converting it to pin control at a
time, and now the burden is much higher.

--=20
With Best Regards,
Andy Shevchenko
