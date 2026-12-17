Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479764;
	b=zafmNJNmq47PwrNNSCYQ8wsJ7K7LNhni2wbqEljnYOFegoS4hDsynA0GOg4bmy1tihbO
	 OyR5r04XokVVi+DkGvKSnoTEXE4ltHrFIDwThrkbw/YkWRBcNuQMArY8Hvio5LB1W34PZ
	 o8Ga+Ztqbq3VWwT9e2oUv5pXjN9WGk9b2qlP45LICrP3tp2TGfKcUkFq0Zn2+6naXB13A
	 a/6yhp1uw+sld1g1t1o9KxLB1BTUFkTvSlkWUt2HzJeVDR28i3lX0gqEK3OkEuYlT6C/O
	 3yVy9Xp+92Z33LDLXIcZQ83soliipryL6ZWvbqmeSbQN5Tj+YJyFD/LX/Pol+l58oNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479764;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dGfQ8jO/hTqGWLO58MK6jaqoxCx9SZflDWBDAcuXXFA=;
	b=f/3G2LTBMbWwRUcXe6AeVPu4VtBjw4EK4wJrSOACFsJZx60PkfW4qFGpkVYum4H9JYcD
	 Ks45WQgFvlGVJQ1IMQ4a7f852jmhJbzSjxs1oVF2J2dkny+xwaNnT/TDRq3Bro39tevn5
	 uMalOKhJMDYjPx1fEvl/AzL/9VbLXgbS8Q0csmUJC7LVKLusWrOqIlyhRGmcc8s1lObfK
	 H7BNZPCQA8sESJnvT349NDu+fV0og4PycM8p64C1KKlzJ8GJWT8gz5MLfMFSP6vFDyzkN
	 +AvPn5QrCAylxpfM4agwVSnwn1fOvHVaWZmcNl2lpgmRpjnYW7O8hchrwYVcTfzh35w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjf1vLQd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041F6606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 03:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjf1vLQd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A7631F01564;
	Thu, 17 Dec 2026 03:56:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797479763;
	bh=dGfQ8jO/hTqGWLO58MK6jaqoxCx9SZflDWBDAcuXXFA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hjf1vLQdCDzr9mcsqx2X+NlaBPbVrqkQFiRJbmpwrmeRA2m+BKI9VlFpvGJfvT4L5
	 ZwBaB1uz7wOWVNNlrSEfDe8oy6xIAsUGF29BMyC/hT83w1VGAllCHHrM4RmIiRaaKb
	 M5MtLtl8dmqnrUtqqF77juenyX/4JR+HpCujUKeW3TnKZeW1xmGJSd/I71arAhRQ2P
	 4jbbHytMmSlxVXes6WsWyC50OgSM+03NnIzcxkrr4Rg0aB/YqD9BsovhT9gMYJu+nk
	 FqRpHFfYKXX8ukkxPu5jMNhLej/TqllJaCNJKtFyHO+OjKEBT6zCyNtfnZAUBaSdAf
	 h34DxEqUWfr4g==
Message-ID: <sashiko-outbox-274432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pinctrl: qcom: lpass-lpi: Keep the LPASS votes while
 pins are in use
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261217034527.259113-1-shengchao.guo@oss.qualcomm.com>
References: <20261217034527.259113-1-shengchao.guo@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 03:56:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] pinctrl: qcom: lpass-lpi: stable v7.2+ backport missing v7.4
  PM prerequisites
- [Medium] pinctrl: qcom: lpass-lpi: runtime PM ref leak on
  lpi_pinctrl_probe() failure
- [Medium] pinctrl: qcom: lpass-lpi: pins_in_use race and PM ref leak on
  remove
--

commit a06ff74f2d2439d45be86024a0a7f4b14db49fa3
Author: Shawn Guo <shengchao.guo@oss.qualcomm.com>

> pinctrl: qcom: lpass-lpi: Keep the LPASS votes while pins are in use
>
> Since commit b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock
> framework for runtime PM"), the pin controller drops its LPASS clock
> votes whenever it is runtime idle. Its consumers being idle doesn't mean
> that its pins aren't needed: an idle SoundWire controller stops its bus
> clock, but expects the peripherals on the bus to keep their state.
>
> On the Lenovo Yoga Slim 7x, the SD_N lines and the SoundWire clock and
> data lines of the four WSA884x amplifiers are LPI pins. Once the pin
> controller has runtime suspended, the amplifiers are found reset at the
> next clock stop exit, with their device numbers lost. Enumerating them
> again doesn't always succeed, and when it fails, the speakers stay
> silent until the next reboot. Keeping the pin controller runtime active
> avoids this.
>
> Hold a runtime PM reference from when a pin is first muxed or configured
> until the driver is removed, so that a board using LPI pins keeps the
> votes as it did before that commit, while one that doesn't use them
> can still drop them. System sleep still forces the pin controller to
> suspend.
>
> Fixes: b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock framew=
ork for runtime PM")
> Cc: stable@vger.kernel.org # v7.2+
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

[Severity: Medium]
Should the Cc: stable tag list commits d4a6257af491 ("pinctrl: qcom:
lpass-lpi: Move dev_pm_ops to the common driver") and 55d571be69fa
("pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep") as
prerequisites for v7.2+?

Those two commits were only added in v7.4-rc1 and neither carries a
stable tag.  Backporting this patch alone to v7.2.y or v7.3.y leaves the
driver without system sleep callbacks, so the held runtime PM reference
keeps LPASS clock votes active across system suspend and prevents CX and
DDR power collapse in s2idle.

> diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/q=
com/pinctrl-lpass-lpi.c
> index d855fa3bb3a6a..b368045102f79 100644
> --- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
> +++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c

[ ... ]

> @@ -121,6 +123,22 @@ static int lpi_gpio_get_function_groups(struct pinct=
rl_dev *pctldev,
>  	return 0;
>  }
> =20
> +/*
> + * The pins need the LPASS clock votes even while all the consumers are =
idle:
> + * an idle SoundWire controller stops its bus clock, but expects the
> + * peripherals on the bus to keep their state. Keep the votes once a pin=
 has
> + * been configured, by holding a runtime PM reference. Called with the
> + * device runtime active.
> + */
> +static void lpi_pinctrl_hold(struct lpi_pinctrl *pctrl)
> +{
> +	if (pctrl->pins_in_use)
> +		return;
> +
> +	pm_runtime_get_noresume(pctrl->dev);
> +	pctrl->pins_in_use =3D true;
> +}

[Severity: Medium]
Does lpi_pinctrl_hold() leak a runtime PM reference if
lpi_pinctrl_probe() fails?

During devm_gpiochip_add_data(), gpiochip_hog_lines() can configure a DT
GPIO hog through lpi_config_set() -> lpi_pinctrl_hold() before a later
step such as gpiochip_setup_dev() fails.  On failure, lpi_pinctrl_probe()
jumps to err_pinctrl without putting the reference, and
lpi_pinctrl_remove() is not invoked.

Because pm_runtime_reinit() does not reset dev->power.usage_count, the
leaked reference persists across subsequent re-probes and keeps the
device from runtime suspending.  Releasing the reference via
devm_add_action_or_reset() registered right after
devm_pm_runtime_enable() would handle probe failures automatically.

[ ... ]

> @@ -672,6 +692,9 @@ void lpi_pinctrl_remove(struct platform_device *pdev)
>  	struct lpi_pinctrl *pctrl =3D platform_get_drvdata(pdev);
>  	int i;
> =20
> +	if (pctrl->pins_in_use)
> +		pm_runtime_put_noidle(pctrl->dev);
> +
>  	mutex_destroy(&pctrl->lock);
> =20
>  	for (i =3D 0; i < pctrl->data->npins; i++)

[Severity: Medium]
Can lpi_pinctrl_remove() race with lpi_pinctrl_hold() on
pctrl->pins_in_use and leak the runtime PM reference?

__device_release_driver() calls device_remove() before
device_unbind_cleanup() unregisters the devm-managed gpiochip and
pinctrl devices, and lpi_pinctrl_remove() reads pctrl->pins_in_use
without holding pctrl->lock:

CPU0                                CPU1
__device_release_driver()
  lpi_pinctrl_remove()
    pctrl->pins_in_use is false
                                    lpi_config_set()
                                      mutex_lock(&pctrl->lock)
                                      lpi_pinctrl_hold()
                                        pm_runtime_get_noresume()
                                        pctrl->pins_in_use =3D true  <-- le=
ak
  device_unbind_cleanup()
    devres_release_all()

In addition to the data race on pctrl->pins_in_use, the reference taken
on CPU1 is never dropped and survives pm_runtime_reinit() across
rebinds.  Moving the release into a devm_add_action_or_reset() callback
registered before devm_pinctrl_register() ensures it runs only after
gpiochip_remove() and pinctrl_unregister() have finished.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217034527.2591=
13-1-shengchao.guo@oss.qualcomm.com?part=3D1
