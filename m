Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798459704;
	b=ixXL2NMHtCkzX+rt6Zv+YUpuCw16AFn3qNFcvfVcMWTOSVKvb32YP1y4iAHMKltIYHuu
	 OVnH1x9dy5TQCjs/CElRuPdEyh8/K79g4vGldnG55d5PEkHtQ8gwNP0oohzppAX8GVM7K
	 d1T3wLGOEYAL53njpdPjDtENksyHoUH3piNWbVtSN5oHY9StDDo3jyY+CLZ5ureznjEp5
	 XKuPf7Jqyeu7K2o88m1+btVOs7i3NFcKTfbS3EiZGmZbVvwsx9GVDGzNThFKv/S9QjuG6
	 5qr7n109zfhAtpkD47poXotcRaho7UqwYG3xWN8v8cx2RVKkS76zH5434U5lahnWHVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
	b=R3qqn5iGhndUtnhi+oZDOydUS4BJ6xG6cwHfxBGZGCJeiQ+7ogyK/iKe3OU/0nORdHL1
	 /Aqoj3GPYfply65udjQ5LiYkxBPeJivBBx2NRWZG6TRnrH1vn/eQix1u/pHsl/8nrYGij
	 gjZsL0oU4cqRnP3qD03JimOvisY0+HApMVOOpNg7SDXdcng+oH3pHFSVBqeXNMnjXJ3Im
	 kklpqU2xRq03K/Vwwa53iYUdIk9ON5LTHK8hi9qP0Wlye0v+ezBEs4z20uDeywGKrxEAC
	 h4+dSnlcGk4NxixFCDtD7meVlzz2V887tnhXWMqZDGF+nZlPujIRVfJKHtPdKLapdnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+;
	arc=fail smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2198606A689
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 12:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2198606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-682562fe257so1004513d50.0
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 04:08:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459703; cv=none;
        d=google.com; s=arc-20260327;
        b=rra1s2kfC2QLiLSNz6OJStC/8HE/2jVrfEQ1Eymxlche5aGI27RE4Y3EtfUx9hSiQZ
         6GjMPC795xFC5WIJypd2laRm0TmvViiO4wZMIudlyjb4SBZycN/z0ONAqaYtvt3sLJWm
         6qhlnTXbpsYzuLEVfqM6ywDfEMS0vnzK3Dl70mGbh2WFhP7CVUASJlV+MQWFLrYTXnUd
         hNibOV4sUWvUg5DwQFIeRSZPouSL9dH2Ld6KRE/O8QTmoKKJ3pEEH9t3vqNvufgKQaBh
         LvLtbmwG581gszctY4vzPEORjf1GzdLla15rUU47ZKzpwHnZw3TjJUrGWYBjkWvMteZn
         uTnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        fh=2YeQsSBK4178ZnqhQXO3h+ZqvTYwqAT6dQAsKnY0BQs=;
        b=MVXwcHkeCLqEgf5KHukhz0KT55g2JaKGnxG/GyJzKr/CWEt+b9n4OVb7t6fVsIGNTq
         TNhsGJnSAvHZBygeT8l/z/L3+3X2XBuDko0wFHMphUweIdyfJRkUZeU6yzOSw876vDWG
         +med9UtMQHLb2iWQwvjMsUdwa18kEs+JVPYwvmzNsOR+erhzVVEl11hECc8hubxMZU6O
         uwH02mXZT6J4MHmf5girM3h20DjMtPN+8Mp81VEULswHbdFgTl9MS5c4yU5aM55JPaR2
         quJ21rewYcJgw3Oug3S/G4zbrezv5opejUG17d6vOmcf/yhXUt9SqntbFfrx4suD6HJa
         HTyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459703; x=1799064503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=RLppBd3++Kk6S/uoWFMNw0WnSWqNVGdebhN12IyTQ2ElSCH12Zom+/DFJ0e7+SVfJb
         ZIZImFVWX3WpXqEEe3YZzark0rZGy+ykrVbsXs9ZQt0fjeP/kQz4SeSvyG9PXl7kxqAT
         agZKtUBfPcn4AeC8gdIff1Vv0ig9R9OmGYQF2wRI7MlLE978uHI+DA+iHLLOhlYTUqh8
         oJtZvipV/Na/lZkGiqiAPQCztbbuBdRJHkrEYLA4WbVD9qkXDvXFUQizOtLSfa/AY31W
         khUzJ29ZQz9Nxrtx+1UcNig07EvG2Ql3KV2qFuXkoKKV8UQX4/Xn17yhqbl/S84C/wfN
         RezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459703; x=1799064503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=x0D5qR662YaybENr1p9rqPOoseatFdgtsulCeLR/a/BBt7P4/Q7d1AFU80vcNVhqbO
         P4qANH9HdHqTx2dw/dr8D+QW9a9zlPmWCs24M/t8hJVIYqIg9boIz5b9l296XL6Keeef
         GUXOJZuwosaUGuRd+c2uz/Sdx5LRg4jK1SM0XhqO8XUEO3e4IQdnQAvi4cIqyR22m7wO
         ZJTPE/Ryhb594thN0hQb8zg7V6/BY/gy4nAk9CXTfIdyJqPCkR48qw3b0OX1BJv5L4Mu
         07RwdpzifRfVGVbxXwfEVgifjYAu7qkWpkWh15U16k1UgKj9skAdPD7vjHlyWScoUWpk
         GCgA==
X-Forwarded-Encrypted: i=1; AL+hErE6nZsXGIz9ZSsNxWqy19dhLWAHjygfC9hpUtrD6FMBunHYAzanAAZGYStltclWT0XCtW2t2r7n9hzw@vger.kernel.org
X-Gm-Message-State: AB4q+uE6FZ4tmS7ePxAzVHou2BgDh9rK0SqnEXTj58E99aCsZy2l+1ar
	4s2K9sueyKmwzz4yhIQxX0Rr6zv0N62otbIIYI5TuIC3KbYdBJ5VdfMrxjtileJ6Lra30tJBjC9
	iQ+BMp7+9BQv9vhfVIt13kQ5ouRfU4ZU=
X-Gm-Gg: AZFdTZdi/xgIax7tF67UooXQaQ+TBOKJR4TUEoP5u/BHO6GwKo7GsEjwOoqgArrbZKY
	E/gr/l3G+qRU2YJAvuOqtWYJy3DBEg2dbvqnEk55KX6jOYDS/V63gQuAT2WTfaGiB3LST0awy6Q
	WT1oQlskUoy8N3zHd2XwMQX4lbhOFZYZ7m/6MA+PM2nnnmsKdRYK6ON6c/tpyw5gnrRcgYN6tDG
	4D8AZQLhq0kdRu6hoK4uRiBKQl7sq7Td03MmjmXqt5FN+0LuK+MItEFAqWHiH7qNXDoG6Ko4Ymt
	jFZcVJnGCbFpReL2z9SYsI5aYslwqh3zTemp/Y4ZXX5ByNQIRoJWh1R5BlxxN4BtRmSzuKsDpWK
	WrTcBKJjlc9vFyQFVW56D6jQTagsCzYoBl//rl7tCrXIjJtfsw5ciGYURcqxOlW+hwn/SPc7d2f
	qrOmwOXzq0ILRCH4ClMpTWqI/k9Cumc0IziIs5XCZC7L76HOxgKtfbMBTVxTTBpPXFBI+4ZlUY/
	KrKsEFCecZBBV9WVbChyAqnykX0V8SHz0CXKdmfDMpr0E7/M2rdqHW9tk60LqMby0V6RRkLHS54
	O2N3PinPc0KRWFsCwaYBF6aL7auHUgrV8xtpxfY=
X-Received: by 2002:a05:690e:4006:b0:681:f5f5:3ea3 with SMTP id
 956f58d0204a3-6820eb723bbmr6153248d50.37.1798459702649; Mon, 28 Dec 2026
 04:08:22 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com> <20261228113320.30109780@jic23-hlaptop>
In-Reply-To: <20261228113320.30109780@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:07:46 +0200
X-Gm-Features: Aa3M54pkHcfDxmNy-8sOirGOKkkxZTpWqf2ldsrdy3S4no96dvfQP_tazPZ7-cg
Message-ID: <CAHp75Vdtm6hwy_DwNoeb0vxKgBEQRX61Ey2N_DTh9qqRsJtLgg@mail.gmail.com>
Subject: Re: [PATCH RFC 05/48] driver core: platform: Add platform_get_match_data()
To: Jonathan Cameron <jic23@kernel.org>
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>, 
	dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Nam Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:33=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Sun, 27 Dec 2026 05:55:09 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:
>
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >
> > A platform device can be matched either by the firmware node or by the
> > platform device ID table. device_get_match_data() handles only the form=
er
> > case, so the drivers which support both have to look at the ID table en=
try
> > on their own.
> >
> > Add a helper which checks both, similar to i2c_get_match_data() and
> > spi_get_device_match_data().
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Good.  I've asked a few folk to do this as part of various driver submiss=
ions
> over the years, but it never quite happened and I never got to it myself.
>
> There are some sashiko comments on possible use after free, but I think
> they apply to paths that don't matter for the ways this will typically
> be used.  Maybe it could be hardened though so take a look and
> make your own choice.
>
> For me this is good enough!

The very similar code was already submitted as a part of some other
series (and I believe Jonathan in the Cc list there as well). Since
that one is not an RFC, I believe it has more chances to land first.

--=20
With Best Regards,
Andy Shevchenko
