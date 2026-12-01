Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159561;
	b=bONlkV6+fHxeNxaGaeRS9XEoeLZcuF4s8Fw5YnjypjdvLxqInVE8W5zt5mGLiGxlhLG3
	 oFfXpkOM6IpbsGhAf+quhZllilSocK/tnP2LH2WcqmQ+QTqDzjhRwBP4Ol3Dmt7uMa9+f
	 iZ/4+SBbQzYnzZwWr+FYWY4eS6TzY1/vQSi7Ui27vNPFyGtv/8gx6JDplxmxY6RQeNJZN
	 muMJRXmgLPg8oZ+VSzBSumJBg5TtKrkflSjdsbGF51/SXyvbyTETswmR7Hf53VQCPNPSX
	 EdVrpdXot+VK21wnpSlMQdaQqxUYIgV9HLztFKnZIddvKWxhmWV5clBjC8Z6lLBkX6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159561;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=s1FSOGJkjQOsC/1kNXPuQqE+ihMzIzy2cy6kBRhN/4Q=;
	b=Z/+Tja7YJUlxztIt4WvNBcbnSxlL1MqcXO8YRKjsBphby7/IyRPVw24ntHEom78H68Lc
	 DQTqniJZypA4LfZUafqBfeyaV0o/L3tBcADA5Kxgh8Ilr6By70DjBGluyHu8qDAN0jXFy
	 kKompMzL73C8DuhXfTK3J3WJ2mteVPCM1gcYWJKZ5dQTPK3TrIqWyb9DzLWyG7ok/oRUA
	 mKS701neY1o6casLm6JwjOqGACmQHEel+ZQ2ZYtHorY1wDjA7ZnPuMi5QUWamxgeCiGZG
	 34vuuJdZLxNgEkixyW7ogdjBj7WIX1tJ1bDbn2WhKbH5QCSKeGZV++KEk58Fqs+mULQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvRIUaTf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD02606A327
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 21:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvRIUaTf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC0651F00897
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 21:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796159560;
	bh=s1FSOGJkjQOsC/1kNXPuQqE+ihMzIzy2cy6kBRhN/4Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UvRIUaTfM5Hpaw2VsnXG9/8bM3u1YWn3WERyjtTK4rrFE8Ys5ybdLv7JW90coSdBL
	 SPPnzuORRSOAryL/zjRZZvedY1hLoncoFIJQa5C2dpGep0dOJhhhq1cty7fgH70MBw
	 bAmnvTi2gnxNue11UdUgEshnHRVMLtoZ9Mef1MY/UhIieGIxNV9wBzjW4Cr7sLBCk3
	 UY2aaeBUSEn7/nXksNKbWRTw6Qz9w/ra2dHmiNzjl5CuUMfTcmgEN7ToJz6UOpt+QE
	 e8kCpTgRWqa4fSRCXb4wVaZBBh7aI+IbIrCyWdDWjtoebYBttusly3Oh8nSnfhpVJN
	 cx8P38E5oW8Ew==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5bccecba199so11907807e87.1
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 13:12:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGp0QJ68V3ErCQj4WRLj5PSHmfIogLU2QDBxGsQkJ2esitpFHU9TN00EwweuuOW279dnr01vrvu5k/c@vger.kernel.org
X-Gm-Message-State: APuU4Z9LR/PU4RV5ujQ3ZBOxVfH2gWo5Ezwt1cxaz8/jBsRXbwgn9a0c
	EIC7gx3oOfy65XEfrOq3H/H5QpOt2iu3w+hvwNeweZ+lqAAxT27ATuywCxB2aeZ0fwWo9IzzKUt
	3D0l0hu1otcTn1HqoUjCIfoksRg+XgIE=
X-Received: by 2002:a05:6512:1599:b0:5c3:3b1a:1c9 with SMTP id
 2adb3069b0e04-5c33b1a0266mr6212374e87.50.1796159559405; Tue, 01 Dec 2026
 13:12:39 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAD++jLm3C1VZU5OSQ8OV03B-L=f=MjMnH5Sr9DF00cZ-jXKuGQ@mail.gmail.com>
 <20261130204656.8744-1-michael.zaidman@gmail.com>
In-Reply-To: <20261130204656.8744-1-michael.zaidman@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 22:12:25 +0100
X-Gmail-Original-Message-ID: <CAD++jL=ztsS+czHukvjWCPTK2Sw__=MZxy7YRt0FMbdUOW6YoA@mail.gmail.com>
X-Gm-Features: Aa3M54qDAnnIj8rgV_Pc_7Vd_w5k4W1LlQy8UXSpBfz6onXtmThk3Z8SnrL7YnI
Message-ID: <CAD++jL=ztsS+czHukvjWCPTK2Sw__=MZxy7YRt0FMbdUOW6YoA@mail.gmail.com>
Subject: Re: [PATCH v4 03/16] HID: ft260: add GPIO support
To: Michael Zaidman <michael.zaidman@gmail.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, 
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>, 
	Germain Hebert <germain.hebert@ca.abb.com>, Christina Quast <contact@christina-quast.de>, 
	Rio Liu <rio@r26.me>, Bruno Giacomazzi <brunoceg1@gmail.com>, linux-input@vger.kernel.org, 
	linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Michael,

On Mon, Nov 30, 2026 at 9:47=E2=80=AFPM Michael Zaidman
<michael.zaidman@gmail.com> wrote:

> > If I was doing this I would spawn a new platform device,
> > figure out some transport mechanism and create a new
> > combined pin control and GPIO driver in drivers/pinctrl/* for this.
>
> This fits the MFD split that we discussed in the v1 thread, with the
> pin control and GPIO driver as one child device. There I wrote that I
> would land the current driver first, and do the MFD split as its own
> series once this one is in the tree [1]. I keep that plan.

Well I'm not overly enthusiastic about the "merge now, fix later"
approach to anything to be frank.

Sometimes "later" never happens because people get other
priorities, like children, or new silicon.

> > 1. Do what I did in
> >   commit 200e6c6e94fa786e36e4fe33eebf16b822181b99
> >   "HID: mcp2221: Add module parameter to enfoce GPIO mode"
> >   and control the mode with a module parameters instead
> >   of custom sysfs files.
>
> For the FT260 this removes functions that the files have now:
>
> - A parameter like gpio_mode_enforce has one value for all FT260
>   chips in the system. The sysfs files set each chip on its own.

Yeah I agree it would be better to have something runtime
for this. And sysfs does have the topology of things laid out
and that is to its advantage.

> - It can only switch a pin to GPIO. The three pins have more
>   functions: GPIOA can be TX_ACTIVE or TX_LED, GPIO2 can be
>   SUSPOUT_N, SUSPOUT or PWREN_N, and GPIOG can be BCD_DET, RX_LED or
>   PWREN_N. To select one of these, the user would have to program
>   the eFUSE or an EEPROM with the FTDI tool FT_PROG.
>
> The out-of-tree driver has had the three *_func files since December
> 2022, and uart_dcd_ri since March 2024.

Interesting solution. But does not scale and is not standard.

> > 2. Bite the bullet and implement some standardized
> >   sysfs ABI for pin control for selected groups and functions
> >   of a pin controller from userspace. No custom stuff.
> >   This to be done after moving the driver over to
> >   drivers/pinctrl.
>
> Documentation/driver-api/pin-control.rst describes no such interface.

I mean literally what I say, that you should implement it,
as opt-in, per-driver, in the pin control core. I could help, of
course.

> For userspace it has only the debugfs file pinmux-select. As you say,
> this work comes after the move to drivers/pinctrl, so it belongs to
> the MFD series.

Okay.

> For v5 I propose this:
>
> - Patch 3 adds the gpiochip without the four files. The gpiochip uses
>   the pin functions that the chip reports at probe.

Fair enough.

> - The four files move to a separate patch at the end of the series,
>   with an entry in Documentation/ABI/testing/. No other patch
>   depends on it.

I would NACK that patch, so I recommend not sending it.

> Without that patch the driver loses functions that users of the
> out-of-tree driver have today.

We (the Linux kernel community) don't care about out-of-tree
drivers. We care about the right, maintainable, generalized
solution to a problem more than most things.

Other projects are more utility-oriented than Linux
along the lines "look users must have this now" but this is
not a technical argument to push in a substandard solution.

OpenWrt where I also work is such a project and there
I act differently, it's not like I don't understand the stance
or somewhat agree with it in other contexts.

> With the chip defaults, GPIO2, GPIOA
> and GPIOG are not GPIO lines, and the driver gives no other way to
> make them GPIO lines. For example, in [2] a user writes 0 to
> gpio2_func to get GPIO2 as a GPIO line.
>
> Jiri, Benjamin, the separate patch lets you decide on it apart from
> the rest of the series. When the MFD series moves the pins to a pin
> control driver, the files go to Documentation/ABI/obsolete/.

You are advising the HID maintainers to merge a custom pin
control ABI that the pin control maintainer is opposed to?

Oh well, I've had worse things done to code I care
about.

But I don't think that's good for the community.

Yours,
Linus Walleij
