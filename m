Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459318;
	b=owz33u9A1i1NxwO21KgBgZ4QucXlN8q3BcmNeTsGlgSu9YpAmbDrb6Mx1ZJK7tX5DD8w
	 UKyhK6bkyF4uwInBHFNw+hYBCQx8PSWofIiOXWpyZCdiTyZNGaTle/3231AeCeNwgyJtE
	 jSUScAzeZoeJIW91OjFRxWJ47PLkCIgn8NwdWlv5NKLbWtvaF6V7ZTCtaJqIzNh7mq/OV
	 cGlspXN0WcTs9MT+vBqtd5TbzhMhnaqRBvAZqZetrOgxZU/COwDU3msHQ0NaoaPxvko6o
	 mM+aelOj2npCogFZGL8DxHm8Z4PQOwFLhU23w8SJdBVc5Hk4618jXmmd4/x8QIwpgWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
	b=CGQ/v6wf42a5QKAFRhXlAvIRDvBhQgovKNEuGEVj94j6g7TxA7EygNDLMhY0MluZo0Fl
	 qLhABMEujN+3k9Q8OlJ0P1LBOFWbhTx5+er6WK2Fqp7Io9QdfFnHlhvHV1hmLrI+tmaQY
	 KexQ1k1b1pp+Radod6ynczaoDAARKYPQcUCfPb1X6XCv0IFbC08VzGB32/6230RoXGg1K
	 WgMfwoIBroROBIzUJNqJi/Vn9RJt6D1nBvfjtgJFTguHjv6G8DG1Dqq3fl2lCdQWg5+te
	 L77vHOwUFVAS/ayLpp+SVM+FeCnLzYlyDTqkNgvglczJu45qDmpT8xua1/ttNmfISgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2409606A682
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 12:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2409606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-681fc996204so4163287d50.0
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 04:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459317; cv=none;
        d=google.com; s=arc-20260327;
        b=N9iFNm98Zi+tK/3aymdz2Tt5VVEn8H46izoZ9vpBQKdyxtfvyHxC3R9Er4t2SyVc9/
         LEjqcRlDKOqoK71R3lh5ZqCFPR0n5Wb0iHHwMltPe79rmeeXEcWPg35CNxqdWtRRR8Ne
         XivwQgQDeqK1KWife8XrWYrMMmIPDLL+F+ISBiKEEPPpB892iesPISXO7SfG6z2rHenR
         t+D2kOs+aYWUIeBfLUkxr7eLAPLdj5hc5TIvozVgiR+aAn0H/rh3Ys8C0xoHxxo3O1yC
         rztTaomdetWMiwtYJO5aTEqPEC9sgLqjzV48dPZo8q2+GSdqiR36qh+HY9yjRjXVb24k
         HyYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        fh=HZZ2jLdnWmaq+RN+ct3vq3cfXL1Glx/0806Ys/5kzlU=;
        b=oATxmiaX8jPRSJ8dzaMVVPytu8cKcRueC85OUnxNNy1hNzQRy7enjdi+RErpcVF/g0
         MJASD98XSB43gVF3aaEZprI3IsU56gTw7buanoY9RBsgkdlyLfDOs1gJc7lvgLsaUCE9
         qCvt2QgtjUfqrvmnspmOa9EyZCSQdDcRDgXZ3ItVWKKw9xkVVjZxwGoe71mark7IOupb
         86NSWblLMMPpzOE8g4FNBkzTJHB1aitGt88E0JMVQ78tEOvl5MlSLNCF1mKS8L9/cGjC
         5wM1D0aYZxJYgkx+8wdjE7wHbNSy+KsWSbhGYMqmuAw0RI/Y6yFlQAoBqWIPkqwoE+b3
         AYew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459317; x=1799064117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=TKARfW4+iXvh2pR/38q7SFDrwNykuoTU4P7XAlrhT+GfaPuvjEQJqtm40D3KERZ6de
         sClwEe8CE3E/b1xZXjHtXhXzRaB5VgBKUM2xu7Sz7GbpA2S5/P+pdwRRme4AGejBvn+1
         6gfLEA3CMfBXY31sVigg5K0WliPJcIqxhD7DLttR1oFpnhEU4VJ7DpyuMPhXcM4gaxnC
         pjcupk8O7/xmjSYmfkBEvfCChN0o6aR8elP0E9fWtSzCVrW/R8udXV1lN3OCPjCvajfk
         6Bz/s4Dw8wyB2oGsgEbkSDW8D71ilhevQ3b1pFnMDTzdNXTK5fTdWuNIh2VZU7qpcP9r
         9hUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459317; x=1799064117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=gy1Y5M4hb+i8oOZYDJSfPJLz7nXwJXdP/5Q7G2J7+zySuOWprTtfPxKTlBk7S93jOK
         JbpPHjJmeTXGgkwGbweWaX0CzWhIxSJB/Wf3rPC1IMEVH/lAjqq+fuyKbk6KjaCg09xt
         fMCRy1mvBX96Pz2jCZuxchnvBvNf+NFONKk8K9adKgtzOXu0z/VrIWKLQsdKEFwYOSkL
         RJUsdJftdhjAut3XmpGGUV+v2NMXJ0l9RlDGNNNROIYWtaPX63TNU/RM1ukCeeJgaxgO
         5IyT/C6n2akVNN74+fJRolIADVWuExKWM2bN+PzPtrrGou9HVuB718ddL18+cZj5Hxru
         zdzw==
X-Forwarded-Encrypted: i=1; AL+hErGmTvUBAuy9noJeKLiBpxnnKkhnjJYYkHGL0NM/fslMLnKBETPyXv3wU6sHI3tI50Dy0oO3+6m9JIOy@vger.kernel.org
X-Gm-Message-State: AB4q+uF1jgcJcykHEV+RorzpY7V1lBuH1THYcfv75H/F+n9FsGg2EH2R
	3Kd0OPq8nHEqyHwGyruVJOgYf9YV+JbNE1dBmUdd9JC6PsMNCV6Su8EE5zs/rEOmX9o2b3FDq7o
	QBy1c9Ua8ar0f9qLWj7l19WQya5aHl70=
X-Gm-Gg: AZFdTZc+ND1zVtVU8nCDtZLexwh3eFCseLz5wJyDy5H6HpywklipWk7GKNsc2K01bmr
	o9HnOTcKaXSd+yOQBVGCW0OP6Mt1IPNtef7BuMExdw8cbJWEtzBdAAnQA0CsARrR8F4L+j7nelZ
	C2XD0Zz1MlRfw0mB1PcMTDh3cprUtw/6YvYaodRauhc1FjXoOa9+W0q1xtLR2xFvKE92EK8pClC
	9KgORqLk+Qze5Pa6eiKag+kbp6yIk5ftD8gyIl9b6DMsTS6/rybKe/616ROGMj4nM8HMxtU/Md2
	KKsbo7bhJyXnmdxEUxFYjSYYmVRU2IQzxWnoy5wW6rIUDtJ5kbYZ+Fm2v4qmIyPidCjW/rX+2JZ
	c/rPZxE5x9Z8WAEMsyXAU8/WW048gNxbl5AZneRiXia2jhED/ZF5V1ou+puoD5xM0JxCzkHLLKw
	db3tjyf0WCRmpvRpeCZdmXNIcIxiiD9jP/Wl0CJSMMPPjRXcYlv/2kO5Bm3WdT0nJQCMeoavETp
	GCc+HGYmpPRNvcKOBmA3YQ62wDfDg7NnZs4LzNqtzTEi5cWgp4TF+K7hZ/BFcYK+Y4rCZ62IEs7
	tPZafH+yvFkXvpE+Kw==
X-Received: by 2002:a05:690e:1919:b0:682:f1b:680c with SMTP id
 956f58d0204a3-6820f1b6a9amr5744454d50.35.1798459316680; Mon, 28 Dec 2026
 04:01:56 -0800 (PST)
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
 <20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com> <20261228112652.21317503@jic23-hlaptop>
In-Reply-To: <20261228112652.21317503@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:01:19 +0200
X-Gm-Features: Aa3M54rTrtVoq80pDXNL2DO73ViIgIvMGAanHyNvumClvFGdJ10a1ugBJRtrh8M
Message-ID: <CAHp75Vf5zCyiwsRDi4kr7WBqCK2amL0Gi68bMqP2tHnE7598GQ@mail.gmail.com>
Subject: Re: [PATCH RFC 04/48] driver core: platform: Prefer IRQ resources if
 the OF node is reused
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

On Mon, Dec 28, 2026 at 1:27=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
> On Sun, 27 Dec 2026 05:55:08 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:

...

> >       struct fwnode_handle *fwnode =3D dev_fwnode(&dev->dev);
> >       struct resource *r;
> >
> > -     if (is_of_node(fwnode)) {
> > +     if (is_of_node(fwnode) &&
> > +         !(dev_of_node_reused(&dev->dev) &&


> > +           platform_get_resource(dev, IORESOURCE_IRQ, num))) {

This might issue a warning message if there is no i

> >               ret =3D of_irq_get(to_of_node(fwnode), num);

This looks like fwnode_irq_get().

> >               if (ret > 0 || ret =3D=3D -EPROBE_DEFER)
> >                       goto out;

I believe if you invert the conditional order, you may make this less
cumbersome.

--=20
With Best Regards,
Andy Shevchenko
