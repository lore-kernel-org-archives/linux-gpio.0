Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983618;
	b=zL/jiav/1QDZf1oQevtUrv7n5NjhTpUyLaKf0axDU9LYOs5a4z2uOMp8qNm1ncAi2Ngd
	 ta5RX2b9U601GpWF5J4nBLXK86xRam9ubaacSZtVhrQ/5WAwh594VeHbD98j1smCkDaxm
	 w5XItrrq1UP3KA9Www9uBahmoBHupEll3xfcDur+NSocUtV/NvUSNKpQIZZNc4Qc1I53V
	 9Fe0iUrElwyFCwrN0L+qXVwJI3yQ6NmAuGktUfCeQ5aJvAgP8dHmc4+YeaAd9PoHSqSwh
	 wSa97u5wwR9nCzF8UEcL+23LaRjqJDyAwCYPrt/ZyNQ0tOhK680CveGPgKG3/bXfrvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983618;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HWksv5YW7rqIIdgjCC8JzVt1Ofom9OWG74q7ahhbqpE=;
	b=caz32a+590lXlAeeZIF0tYk8TQixdaWK1oQ5kThrl3p36lD/mUSmx2k7EyYvFNbFf8ce
	 EQOgELorq5Q3ya3uIx9PvuRTqSD2TGEdIY/QEpX9i+5Sy4qH57MiV+GvxA13beqokHkRH
	 HovZk8IcjUiGWqyLSQmcIlM9qG7CWT7d1igYUcvCsd/fZwaOZCFj3G2wH6QNZLhKtZ0DL
	 mZH5kKGMwUb1zPCfXAwPfqzWTIRb6c1vhj3m1gWrZsVehep4e523AJu435lW7ErnooLO5
	 p50+b6aE4NCzPQmUdMJmA/xi7C616yfBwj8AS6FabZAmpaG7bs8NsmfFesIohUfa8ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TneuoAXR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C60606A31A;
	Tue, 22 Dec 2026 23:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TneuoAXR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37AEE1F000D9;
	Tue, 22 Dec 2026 23:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983618;
	bh=HWksv5YW7rqIIdgjCC8JzVt1Ofom9OWG74q7ahhbqpE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TneuoAXRBwQolkKSjtO5B8AsAGHt3txbq2E6evX8TRld0Ue20z5eQpZnXQuvS9f3P
	 QypfQOuTNxaS7JMjYx6GtSM5LlYK3PKhIpRasTMqFxNyMkMxkO1G8l7ICIzgRSyvGR
	 E4UTUrfae4b6Rwl4LNtmMbDh1bkSLkHJwCYYPkBIYH9WA8qjpgSlPHaVr1+bfrlZt3
	 7X81eKechQTJwDzjPVOOfXewma4YWwMRwkYAeOIGuT/Ba/5iH9SeGptHMGnyYZtoEn
	 c6LZTAN0HGzwqVMXw7o61gcZS1SIYbmf5nKNp9IQ5sVwwNbqt/g8GDht/iHFawhI4u
	 /XJYtmwrlmgsA==
Message-ID: <sashiko-outbox-285154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] i2c: sc18im704: add GPIO support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Johannes Schneider" <johannes.schneider@leica-geosystems.com>
Cc: devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222234237.4193143-4-johannes.schneider@leica-geosystems.com>
References: <20261222234237.4193143-1-johannes.schneider@leica-geosystems.com>
 <20261222234237.4193143-4-johannes.schneider@leica-geosystems.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 23:53:37 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] i2c: sc18im704: GPIO writes do not wait for UART TX drain
- [High] i2c: sc18im704: size_t underflow and OOB write in
  sc18im704_receive_buf()
- [Low] i2c: sc18im704: I2C status check in sc18im704_xchg() breaks GPIO
  init drain
- [Low] i2c: sc18im704: integer overflow and div-by-zero in
  sc18im704_probe()
--

commit bd37c7a8ecf0a6418adf6764f60cb8a52f9a07a1
Author: Johannes Schneider <johannes.schneider@leica-geosystems.com>

i2c: sc18im704: add GPIO support

This commit registers a gpio_chip for the bridge's eight GPIOs, shadowing
the PortConf and IOState registers and serialising I2C and GPIO commands
over the shared UART with a mutex.

> diff --git a/drivers/i2c/busses/i2c-sc18im704.c b/drivers/i2c/busses/i2c-=
sc18im704.c
> index 53f5f61fa26fa..68c2ced6bdecc 100644
> --- a/drivers/i2c/busses/i2c-sc18im704.c
> +++ b/drivers/i2c/busses/i2c-sc18im704.c

[ ... ]

> @@ -281,6 +305,187 @@ static const struct i2c_adapter_quirks sc18im704_qu=
irks =3D {
>  	.max_write_len =3D SC18IM704_FIFO_SIZE - 4,
>  };
> =20
> +static int sc18im704_gpio_read_port(struct sc18im704 *priv)
> +{
> +	static const u8 cmd[] =3D { SC18IM704_CMD_READ_GPIO, SC18IM704_CMD_STOP=
 };
> +	int ret;
> +
> +	ret =3D sc18im704_xchg(priv, cmd, sizeof(cmd), 1,
> +			     sc18im704_timeout(priv, sizeof(cmd) + 1, 0, 0));
> +	if (ret < 0)
> +		return ret;
> +
> +	return ret =3D=3D 1 ? priv->rx_buf[0] : -ETIMEDOUT;
> +}

[Severity: High]
Can sc18im704_receive_buf() overflow priv->rx_buf after sc18im704_xchg()
returns?

sc18im704_wait() zeroes priv->rx_want without resetting priv->rx_len,
leaving priv->rx_len > priv->rx_want after any exchange that received at
least one byte:

drivers/i2c/busses/i2c-sc18im704.c:sc18im704_wait() {
    ...
	spin_lock(&priv->rx_lock);
	len =3D priv->rx_len;
	priv->rx_want =3D 0;
	spin_unlock(&priv->rx_lock);
    ...
}

drivers/i2c/busses/i2c-sc18im704.c:sc18im704_receive_buf() {
    ...
	spin_lock(&priv->rx_lock);
	n =3D min(count, priv->rx_want - priv->rx_len);
	memcpy(priv->rx_buf + priv->rx_len, buf, n);
	priv->rx_len +=3D n;
    ...
}

When a partial timeout occurs (for example in sc18im704_gpio_init() or
sc18im704_xfer()), sc18im704_xchg() sleeps for SC18IM704_CMD_TIMEOUT_MS
expecting late reply bytes to be dropped.  Because rx_want and rx_len are
unsigned size_t, priv->rx_want - priv->rx_len underflows and
sc18im704_receive_buf() copies every arriving byte unconditionally,
overflowing priv->rx_buf into priv->tx_buf and adjacent heap memory.

Resetting priv->rx_len =3D 0 in sc18im704_wait() and guarding
priv->rx_len < priv->rx_want in sc18im704_receive_buf() would close this.

> +static int sc18im704_gpio_write_port(struct sc18im704 *priv, u8 out)
> +{
> +	u8 cmd[] =3D { SC18IM704_CMD_WRITE_GPIO, out, SC18IM704_CMD_STOP };
> +	int ret;
> +
> +	ret =3D sc18im704_send(priv, cmd, sizeof(cmd));
> +	if (ret < 0)
> +		return ret;
> +
> +	priv->gpio_out =3D out;
> +
> +	return 0;
> +}
> +
> +static int sc18im704_gpio_write_conf(struct sc18im704 *priv, unsigned in=
t off,
> +				     u8 conf, u8 out)
> +{
> +	unsigned int shift =3D SC18IM704_GPIO_SHIFT(off);
> +	u16 gpio_conf =3D (priv->gpio_conf & ~(SC18IM704_GPIO_CONF_MASK << shif=
t)) |
> +			conf << shift;
> +	/* the output latch is written before the pin turns into an output */
> +	u8 cmd[] =3D {
> +		SC18IM704_CMD_WRITE_REG,
> +		SC18IM704_REG_IO_STATE, out,
> +		off < 4 ? SC18IM704_REG_PORT_CONF1 : SC18IM704_REG_PORT_CONF2,
> +		off < 4 ? gpio_conf & 0xff : gpio_conf >> 8,
> +		SC18IM704_CMD_STOP,
> +	};
> +	int ret;
> +
> +	ret =3D sc18im704_send(priv, cmd, sizeof(cmd));
> +	if (ret < 0)
> +		return ret;
> +
> +	priv->gpio_conf =3D gpio_conf;
> +	priv->gpio_out =3D out;
> +
> +	return 0;
> +}

[Severity: High]
Should sc18im704_gpio_write_port() and sc18im704_gpio_write_conf() wait for
the UART TX buffer to drain before returning?

sc18im704_send() calls serdev_device_write(), which only buffers bytes in
the host TTY layer and returns immediately without waiting for wire
transmission (unlike sc18im704_set_baud(), which calls
serdev_device_wait_until_sent()).

Back-to-back GPIO writes at 9600 baud accumulate in the host TX buffer, so
a subsequent sc18im704_gpio_read_port() or sc18im704_xfer() computes its
timeout only for its own bytes and fails with -ETIMEDOUT, entering the
700 ms recovery sleep while holding priv->lock.  Callers of
gpiod_set_value_cansleep() and gpiod_direction_output() also return
milliseconds before the physical pin changes on the wire.

[ ... ]

> +static int sc18im704_gpio_init(struct sc18im704 *priv)
> +{
> +	static const u8 cmd[] =3D {
> +		SC18IM704_CMD_READ_REG,
> +		SC18IM704_REG_PORT_CONF1,
> +		SC18IM704_REG_PORT_CONF2,
> +		SC18IM704_REG_IO_STATE,
> +		SC18IM704_CMD_STOP,
> +	};
> +	struct device *dev =3D &priv->serdev->dev;
> +	struct gpio_chip *gc =3D &priv->gc;
> +	int ret;
> +
> +	ret =3D sc18im704_xchg(priv, cmd, sizeof(cmd), 3,
> +			     sc18im704_timeout(priv, sizeof(cmd) + 3, 0, 0));
> +	if (ret < 0)
> +		return ret;
> +	if (ret !=3D 3)
> +		return -ETIMEDOUT;

[Severity: Low]
Does sc18im704_xchg() misinterpret PORT_CONF1 as an I2C status byte if this
3-byte register read times out after one byte?

drivers/i2c/busses/i2c-sc18im704.c:sc18im704_xchg() {
    ...
	/* a failed I2C read returns its status byte only, anything else is lost */
	err =3D ret =3D=3D 1 ? sc18im704_stat_to_errno(priv->rx_buf[0]) : 0;
	if (ret < rx_want && (!err || err =3D=3D -EPROTO))
		/* let the bridge time out the command and drop its late reply */
		msleep(SC18IM704_CMD_TIMEOUT_MS);
    ...
}

sc18im704_gpio_init() is the first non-I2C caller with rx_want > 1.  If a
short read returns only PORT_CONF1 and its value happens to be 0xf1, 0xf2,
or 0xf8 (all valid GPIO mode encodings), sc18im704_xchg() skips the timeout
drain sleep while two more register bytes may still be in flight.

[ ... ]

> @@ -379,6 +584,9 @@ static int sc18im704_probe(struct serdev_device *serd=
ev)
>  	priv->serdev =3D serdev;
>  	priv->baud =3D SC18IM704_RESET_BAUD;
>  	priv->i2c_hz =3D SC18IM704_I2C_CLK / (8 * SC18IM704_I2C_CLK_RESET);
> +	ret =3D devm_mutex_init(dev, &priv->lock);
> +	if (ret)
> +		return ret;
>  	spin_lock_init(&priv->rx_lock);
>  	init_completion(&priv->rx_done);
>  	serdev_device_set_drvdata(serdev, priv);

[Severity: Low]
Can the property validation just below this in sc18im704_probe() divide by
zero on clock-frequency?

drivers/i2c/busses/i2c-sc18im704.c:sc18im704_probe() {
    ...
	device_property_read_u32(dev, "max-speed", &baud);
	if (!baud || baud > SC18IM704_BRG_CLK / 16 || SC18IM704_BRG_CLK % baud)
		return dev_err_probe(dev, -EINVAL, "unsupported max-speed %u\n",
				     baud);

	device_property_read_u32(dev, "clock-frequency", &i2c_hz);
	clk =3D i2c_hz ? DIV_ROUND_UP(SC18IM704_I2C_CLK, 8 * i2c_hz) : 0;
    ...
}

8 * i2c_hz is evaluated in 32-bit unsigned arithmetic before DIV_ROUND_UP()
promotes the denominator, so a non-zero multiple of 0x20000000 wraps to 0
and triggers a divide-by-zero exception (other values >=3D 0x20000000 silen=
tly
produce an unintended divider).

Similarly, max-speed has no lower bound ensuring
SC18IM704_BRG_CLK / baud - 16 fits in u16, so divisors of 7372800 below 113
pass validation and silently truncate brg in sc18im704_set_baud().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222234237.4193=
143-1-johannes.schneider@leica-geosystems.com?part=3D3
