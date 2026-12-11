Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998947;
	b=Ye/SYlJP/7cBJqfnMCi+UxyaZDqrhHH7tpVpNeLxZQguVaL+JnWXn9alx543A+bkSzMB
	 cjhtyN5vZ+Z85BXf9pNCZ3+SPNjdY/R5NoR/MxWdtwMeZ1RrlYbduqUDOhZ7aVJ4Z6Pu4
	 VrJ/WZHh4waWBkFYQE8W8i6xXYuszHtOxYJPfE1kWkp4jfOqBX8NmzEKS5vdsys80x3KY
	 TLL0OsHc1NewwaY4ArwWPnBv/Qadi2uDx/aoluFwqggV53kMT59YeLglcIhT6JqFHavLy
	 c9Ms+aM7yNQXWVyldI/JAbPWWidBSY58J/BUXaBXWrt9CrSmTBNy/Qx2jpPPaigU+pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998947;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iZGQNIHMAPx2MMez5g4SNJin/yGFt/U6Ak/b0BA9bG0=;
	b=pGw/kjOgsCr3sTvs+xIYbLtz+2WtEQFLHPnKdSrdgWGF1EEVPSruyGDeJPcZ/2Wu30Bf
	 GIkZ9mdSFM5A04mYtxYZng4TKxfJ+DxqzDqV+bupEIBw4A7T/gqAefAW1/uzaE+i+u292
	 S42cu8nUeh64wpVuiSqHDWSyHTB/KPT8nLFJUzWe0SvBDO8L3Q8unDPNmxFVjjp8Y4XAn
	 4dO+WbErQqZUHLcGyPLyPKuvevY/Ox+mM0QjJ4Xt5k08mVJh58U4hVHPWh8vh+cv4IN/t
	 yisCJjR6plNBTNX6pWhT4TBnlVJyDTiDHiF7YGC4PN7JIDArnJuQ4K56AwxPXii7V0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UilL9LER;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF43606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UilL9LER
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8421E1F00A07
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998947;
	bh=iZGQNIHMAPx2MMez5g4SNJin/yGFt/U6Ak/b0BA9bG0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UilL9LERoJRaNtjA45KI9LEe+k6g02ofBbbtDOEbr4qqKJsxFE1HQkgGGZ4J8fOAf
	 3uAqNLF9RxH5+5ijAs7OSBLvupPUV9BGOMI8OpmwPS685EJjGeAwwbimoaVyzI1Q4D
	 lVWrVa1ySKBs3ejel4W6HVrnYMKdIHJpvKApM8xHoTrdySt1IGTPTy8Ww0KW5P+vas
	 WeIt/sjmMbzxbduIDrBVJ7q+GbLUm9aw5IZTTZ+A6J53jajNL8wZ5rIIZYRi+FMf+n
	 c4nsUULb+IXgGKXuTIfCZTXZjvLW3+IPhW3RduCw4LZQ0se8JsTJ2Dw9W49Lw/U1yv
	 zxuU1nYg3+fjA==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so743299e87.2
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 06:22:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFEQMVPqRO/u13epTWPkwYIeGLbptBjw7NajZOhw6fJHByRt0qq23q4n/wqTWT6Ggw7ONcO+l34shGy@vger.kernel.org
X-Gm-Message-State: AB4q+uFXEYTOP9h93xleo8t6CG3IZrXFjrAHEdaCh5dSno22N55mU0JJ
	pDv+jwuiM9vpB9I+yyRFDWdzR2pGIifyKe/sKS8DWs4/HwVJ3VsTL3N1N6lq645eWb2cfPv5a0C
	511aT0u2noRCHTJshFiOy6Nfk7XH1pFI=
X-Received: by 2002:a05:6512:3196:b0:5c1:5978:863e with SMTP id
 2adb3069b0e04-5c505560dfcmr755992e87.61.1796998946311; Fri, 11 Dec 2026
 06:22:26 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208143729.732005-1-lee@kernel.org> <20261208143729.732005-6-lee@kernel.org>
 <CAD++jLndicBW0MWF+=pun8xTW09bUX2re2C+E87BnO48gZOLeg@mail.gmail.com>
 <20261211084748.GD49569@kernel.org> <20261211084934.GE49569@kernel.org>
In-Reply-To: <20261211084934.GE49569@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:22:12 +0100
X-Gmail-Original-Message-ID: <CAD++jL=ijCqCY4wQSjdWU=iee8+FS+kLUfRZo6i5yP+XdMzQQw@mail.gmail.com>
X-Gm-Features: Aa3M54o5fR2vuX4j9wvyEpI9Vz8bDrsdzEwZfdbUxfN-U43ypK07EkkWe4-8JDw
Message-ID: <CAD++jL=ijCqCY4wQSjdWU=iee8+FS+kLUfRZo6i5yP+XdMzQQw@mail.gmail.com>
Subject: Re: [PATCH v2 5/9] gpiolib: Avoid undersized array bitmap in set fastpath
To: Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 9:49=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
> [...]
>
> > > You get the picture.
> > >
> > > Something tells me this is easier to read and maintain.
> > >
> > > Could you fix it like this?
> >
> > Sure thing, brother!  Leave it with me.
>
> Now the question is; would whoever is going to apply this like a
> full-set respin, or just this one?

Bartosz does the application so it's up to him, but I think
it's hard to keep track of split patch series so I'd just resend it
all.

Yours,
Linus Walleij
