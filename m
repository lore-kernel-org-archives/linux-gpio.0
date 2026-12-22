Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983803;
	b=4fcih/JOGMRjy8WxzNZenxV8Oq/KNcYeFhrEYgjWN3i0pP5QATTVCC6ySLu+DBMjXZQg
	 WX0sykqwOubYbU4fQnv4cmqPzEJGUWt55UwhOJCPXzmI0dkTFi9fy9+x20fFYXwTUQond
	 H7LBEZ3KINRmaRi2XKR0OJfma2wFKn/H3ot/wfwdSfeNGTP749apsewzmDFYskC231e9s
	 Hy61MFjdcUDnxdMjsuQUQAm7zwmNatfBXH2Svof5bXX5yUawQ2n+jKu+DDTBtivwS2JII
	 nRVsCBmyyPMy/Zp5zEEv0zCxg10tdNRau7FayXdFQqbJm/wQAuBDxyZ9JY6KZ5Y3s/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZbYnLkgTSN8PZa12mn0R4Xi1MKw1AZae+R4teXK1q+o=;
	b=swXPDjV1w4rvtEmv73D3ZB1p74ZMLrPTcr17xzTi7RWjXkZVb3iX6lZB+IsVdLexOras
	 3zIH7ULeK/GqFZ5NxpbBClCY6BA3GNltc8Cf3/NmUpxr5I5Zmz0oIk34ECRMSYNOxPEuB
	 +HxqNNZrq6azEsIWCQ74xJXq14qdaVumxaLXslAl4D09Kw0Z5yYNBh9/lRC6hnnWtiPiC
	 Ld9AGkEJRVqCiN/n0cwyBxFQ0FuWeUDIrouh5bOQbwmE/JorXY7F0cGIT04qhy/m1Ga8t
	 /JiCNtHaxjIX9EPNjiQFspeAa8OBU8WAeDNzkC0XQvclhXCs9LKVwDTiKPSTifra/bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HYT/5FgJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E07606A31A;
	Tue, 22 Dec 2026 23:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYT/5FgJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EE361F000D9;
	Tue, 22 Dec 2026 23:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983802;
	bh=ZbYnLkgTSN8PZa12mn0R4Xi1MKw1AZae+R4teXK1q+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HYT/5FgJm6HkN2iYgdTmtDi1B2tDssj8fkNkWDQ2nZdKpP9egpNKl+m8f7iRTqI7x
	 EHrjPFq+T78+rl0Fc+RJf1XRT6JWg3vIvUUqroolLz/ehP1dFcFAy/+tRyW5c0PB1p
	 mIAxH644uuhdEyiws6ALHpQBONMnbxSefrlHLabuhxy76bph4RvFAZe/EjBjrB8If2
	 RpyHU2CC9UA3U+tt5Vcp/mwbHrax3giW8+69xxthgVmYe+wdZVmNU9SW7Q6SN4n17+
	 iDajCIYom/EMpzjkJK97kTU4lGyDNZJ6Oyg5rRkaZqcMH1K8IWPyPXEcm0YFRzetJ9
	 zcQxqzbdeWHPw==
Message-ID: <sashiko-outbox-285157@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] i2c: add NXP SC18IM704 UART to I2C bus bridge
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Johannes Schneider" <johannes.schneider@leica-geosystems.com>
Cc: devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222234237.4193143-3-johannes.schneider@leica-geosystems.com>
References: <20261222234237.4193143-1-johannes.schneider@leica-geosystems.com>
 <20261222234237.4193143-3-johannes.schneider@leica-geosystems.com>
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
Date: Tue, 22 Dec 2026 23:56:42 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] i2c: sc18im704: heap buffer overflow in sc18im704_receive_buf()
  after wait
- [Medium] i2c: sc18im704: unvalidated status byte in
  sc18im704_read_stat()
- [Medium] i2c: sc18im704: sc18im704_xfer() can send 259 bytes into
  256-byte FIFO
- [Medium] i2c: sc18im704: u32 overflow and div-by-zero on
  clock-frequency in probe
- [Medium] i2c: sc18im704: sc18im704_xfer() rejects advertised
  I2C_CLIENT_PEC flag
- [Medium] i2c: sc18im704: partial write in sc18im704_xchg() skips
  bridge timeout
- [Low] i2c: sc18im704: missing max-speed lower bound truncates BRG in
  probe
--

commit ba0e648a9e3552b7b82edb8df515903d6b454a20
Author: Johannes Schneider <johannes.schneider@leica-geosystems.com>

i2c: add NXP SC18IM704 UART to I2C bus bridge driver

This commit adds a serdev driver for the NXP SC18IM704 UART-to-I2C bus
bridge, registering an I2C adapter that frames transfers as UART command
sequences and reads the bridge status register after each transfer.

> diff --git a/drivers/i2c/busses/i2c-sc18im704.c b/drivers/i2c/busses/i2c-=
sc18im704.c
> new file mode 100644
> index 0000000000000..53f5f61fa26fa
> --- /dev/null
> +++ b/drivers/i2c/busses/i2c-sc18im704.c
> @@ -0,0 +1,448 @@

[ ... ]

> +static size_t sc18im704_receive_buf(struct serdev_device *serdev,
> +				    const u8 *buf, size_t count)
> +{
> +	struct sc18im704 *priv =3D serdev_device_get_drvdata(serdev);
> +	size_t n;
> +
> +	spin_lock(&priv->rx_lock);
> +	n =3D min(count, priv->rx_want - priv->rx_len);
> +	memcpy(priv->rx_buf + priv->rx_len, buf, n);
> +	priv->rx_len +=3D n;
> +	if (n && priv->rx_len =3D=3D priv->rx_want)
> +		complete(&priv->rx_done);
> +	spin_unlock(&priv->rx_lock);
> +
> +	return count;
> +}

[ ... ]

> +/* Returns the number of bytes received and stops receiving. */
> +static size_t sc18im704_wait(struct sc18im704 *priv, unsigned long timeo=
ut)
> +{
> +	size_t len;
> +
> +	wait_for_completion_timeout(&priv->rx_done, timeout);
> +
> +	spin_lock(&priv->rx_lock);
> +	len =3D priv->rx_len;
> +	priv->rx_want =3D 0;
> +	spin_unlock(&priv->rx_lock);
> +
> +	return len;
> +}

[Severity: High]
Can leaving priv->rx_len non-zero here cause a heap buffer overflow in
sc18im704_receive_buf()?

Once sc18im704_wait() clears priv->rx_want to 0 with priv->rx_len > 0, the
unsigned subtraction priv->rx_want - priv->rx_len underflows so n equals
count.  Late reply bytes arriving during the 700 ms sleep in
sc18im704_xchg() then overwrite priv->tx_buf and past struct sc18im704.

Resetting priv->rx_len =3D 0 in sc18im704_wait() and guarding
priv->rx_len >=3D priv->rx_want in sc18im704_receive_buf() would prevent th=
is.

[ ... ]

> +static int sc18im704_xchg(struct sc18im704 *priv, const u8 *tx, size_t t=
x_len,
> +			  size_t rx_want, unsigned long timeout)
> +{
> +	ssize_t ret;
> +	int err;
> +
> +	sc18im704_arm(priv, rx_want);
> +
> +	ret =3D serdev_device_write(priv->serdev, tx, tx_len, timeout);
> +	if (ret >=3D 0 && ret !=3D tx_len)
> +		ret =3D -ETIMEDOUT;
> +	if (ret < 0) {
> +		sc18im704_arm(priv, 0);
> +		return ret;
> +	}

[Severity: Medium]
Should a partial write here wait out SC18IM704_CMD_TIMEOUT_MS before
returning?

If serdev_device_write() is interrupted by a signal or times out after
queueing part of tx, it returns a positive partial count.  Returning
immediately leaves the bridge mid-frame, so the next command gets
concatenated onto the truncated frame and desynchronizes later transfers.

[ ... ]

> +static int sc18im704_read_stat(struct sc18im704 *priv)
> +{
> +	size_t len =3D sizeof(sc18im704_stat_cmd);
> +	int ret;
> +
> +	ret =3D sc18im704_xchg(priv, sc18im704_stat_cmd, len, 1,
> +			     sc18im704_timeout(priv, len + 1, 0, 0));
> +	if (ret < 0)
> +		return ret;
> +
> +	return ret =3D=3D 1 ? priv->rx_buf[0] : -ETIMEDOUT;
> +}

[Severity: Medium]
Does sc18im704_read_stat() need to validate priv->rx_buf[0] against the
known SC18IM704 status codes?

Any single framing-error or noise byte returns non-negative, which both
callers in sc18im704_connect() treat as success.  Without reset-gpios, a
garbled byte at 9600 baud skips the fallback to max-speed (and the 700 ms
recovery wait), breaking re-probe or registering a non-functional adapter.

> +
> +static int sc18im704_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
> +			  int num)
> +{
> +	struct sc18im704 *priv =3D i2c_get_adapdata(adap);
> +	size_t tx_len =3D 0, rx_len =3D 0, i2c_bytes =3D 0, wr_bytes =3D 0, off=
 =3D 0;
> +	u8 *tx =3D priv->tx_buf;
> +	int i, ret;
> +
> +	for (i =3D 0; i < num; i++) {
> +		struct i2c_msg *msg =3D &msgs[i];
> +		bool rd =3D msg->flags & I2C_M_RD;
> +
> +		if (msg->flags & ~(I2C_M_RD | I2C_M_DMA_SAFE))
> +			return -EOPNOTSUPP;

[Severity: Medium]
Will this flag check reject emulated SMBus PEC transfers with -EOPNOTSUPP?

sc18im704_func() advertises I2C_FUNC_SMBUS_EMUL, which includes
I2C_FUNC_SMBUS_PEC, and i2c_smbus_xfer_emulated() leaves I2C_CLIENT_PEC set
in msg->flags when calling __i2c_transfer().  Allowing I2C_CLIENT_PEC in
the mask keeps advertised SMBus PEC transactions working.

[ ... ]

> +		/* START, address, length, data and the final STOP */
> +		if (tx_len + 3 + (rd ? 0 : msg->len) + 1 > SC18IM704_FIFO_SIZE ||
> +		    rx_len + (rd ? msg->len : 0) > SC18IM704_FIFO_SIZE)
> +			return -EOPNOTSUPP;
> +
> +		tx[tx_len++] =3D SC18IM704_CMD_START;
> +		tx[tx_len++] =3D i2c_8bit_addr_from_msg(msg);
> +		tx[tx_len++] =3D msg->len;
> +		if (rd) {
> +			rx_len +=3D msg->len;
> +		} else {
> +			memcpy(tx + tx_len, msg->buf, msg->len);
> +			tx_len +=3D msg->len;
> +			wr_bytes +=3D msg->len;
> +		}
> +		i2c_bytes +=3D msg->len + 1;
> +	}
> +	tx[tx_len++] =3D SC18IM704_CMD_STOP;
> +	memcpy(tx + tx_len, sc18im704_stat_cmd, sizeof(sc18im704_stat_cmd));
> +	tx_len +=3D sizeof(sc18im704_stat_cmd);

[Severity: Medium]
Can appending sc18im704_stat_cmd here overflow the bridge's 256-byte receive
FIFO?

The check allows the I2C frame alone to reach 256 bytes, so adding the
3-byte status read sends up to 259 bytes in one write with flow control
disabled.  At higher baud rates the trailing bytes arrive before the FIFO
drains and are dropped, failing max-length writes with -ETIMEDOUT.

Reserving sizeof(sc18im704_stat_cmd) in both this check and
sc18im704_quirks.max_write_len would keep the burst within 256 bytes.

[ ... ]

> +	device_property_read_u32(dev, "max-speed", &baud);
> +	if (!baud || baud > SC18IM704_BRG_CLK / 16 || SC18IM704_BRG_CLK % baud)
> +		return dev_err_probe(dev, -EINVAL, "unsupported max-speed %u\n",
> +				     baud);

[Severity: Low]
Is a lower bound on baud missing here?

Exact divisors of SC18IM704_BRG_CLK at or below 112 (such as 100) pass this
check, causing u16 brg =3D SC18IM704_BRG_CLK / baud - 16 in
sc18im704_set_baud() to truncate to 16 bits and program a mismatched baud
rate on the bridge.

In addition, for baud <=3D 2, passing u64 2 * us to usecs_to_jiffies() in
sc18im704_timeout() truncates the timeout to 32 bits.

> +
> +	device_property_read_u32(dev, "clock-frequency", &i2c_hz);
> +	clk =3D i2c_hz ? DIV_ROUND_UP(SC18IM704_I2C_CLK, 8 * i2c_hz) : 0;
> +	if (!clk || clk > SC18IM704_I2C_CLK_MAX)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "unsupported clock-frequency %u\n", i2c_hz);
> +	clk =3D max(clk, SC18IM704_I2C_CLK_MIN);

[Severity: Medium]
Can 8 * i2c_hz overflow 32-bit unsigned arithmetic and divide by zero in
DIV_ROUND_UP()?

Because i2c_hz is u32, a clock-frequency property that is a non-zero
multiple of 0x20000000 passes the ternary check while 8 * i2c_hz wraps to
0, causing a divide-by-zero oops during probe.

In addition, clk =3D max(clk, SC18IM704_I2C_CLK_MIN) silently clamps
frequencies above the 400 kHz binding maximum (such as 1 MHz) to 375 kHz
instead of rejecting i2c_hz > I2C_MAX_FAST_MODE_FREQ before dividing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222234237.4193=
143-1-johannes.schneider@leica-geosystems.com?part=3D2
