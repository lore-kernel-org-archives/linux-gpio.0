Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255266;
	b=GAP7DyP1pQrBThmlV2iSECkfTPuQr0y2WqFEXrEPyqvIf8Uf0PhTvNeJN2qiBwQ2jdXU
	 Uc6+fyy4B8y8SQ5GtK/jsHPRH0a/aU02WxA2Y/4h+JmG89qeNmeSudgd4gpGSu9BOUT6/
	 eZsT00bD0lQ5z5SeIoTLsJYFOFOlanTY/p4zefa7HmTtl/N/iTOnLQ+i6UYXGmBV+oU4Q
	 p4wgncnayeIi1izdi+7e2rKmugAJbVUHSkt0S78E+1KznUNaQNX3yNoLMhkdv7iBZucQp
	 uES8JYybENzG2PlpAL6RoCKlxdP4SRCYdKM2He5dEXxcUjfnHkdDBmLGvysFGV6tDag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255266;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rIF5mtHiUYiwEDApmChwDMha1Pxuv1vOLkBHNSqeab8=;
	b=b2NTc3ZwwUVDMYRVsmAMFwMIEg/dOrc++UlXY0Ml5L0xUvLAHoUae+C+R2rBQCQpcLPH
	 k0riRNyYa9pbV9jPt4wAdQ+ORe8UM4YU6uS+ECHycvLcD8x8I5Wl5Z8AnleOsLOE6/UZo
	 xm+uP69KNpFwYXWu21jicRDEsXVAT8dlp1Pey21ngC9Bbpc1gHi5xB5oMfvPOSad9pXOW
	 zSZc+7g52/3gprVeVw52OAPZXio9muioLcYLpTNscdjTnJOWUeCPYg6rWya9RrpPyOGy9
	 OZZAgzf4jCgbm1BwpIoq9p1XWyhgNDdfk0LEJcHBpicnD4IeR8HGWP+Tw35oOh7vqig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWFPG5da;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764E8606A31D;
	Mon, 14 Dec 2026 13:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWFPG5da
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF03B1F00936;
	Mon, 14 Dec 2026 13:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255266;
	bh=rIF5mtHiUYiwEDApmChwDMha1Pxuv1vOLkBHNSqeab8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fWFPG5da/lZ+pZn22VQDP5pGPInXUuAlj3ZtMlWqFFm0aT5E2hBcfdn+g4zGMGn+c
	 yZOX39YcfDBmelmJ6Ux3bnRMw1JLMz8oFIdmTAHHb1xGgP3fsrGJEkJ/oeXPLV/x73
	 VC59jiRl0WfnUUE1hm2KXnDJTZDvBGFdAY+S5gzBh7vhd/YyuJ0rfBOYVPA2VG+WHM
	 FhIiqxnojT3/SeqlwlnijpR+YoiNpnbsFb0us0VXhrnhluFWONHnk5ibCpy7/bYpvH
	 DAHiw/tn0dWKs+QA0EjgO/vHHnm0rd5j2EuBxWd9s1ZkceHxHVGrk7jYiIJGpXmO+y
	 l8tUy01wND0MA==
Message-ID: <sashiko-outbox-268610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] soundwire: qcom: Reinitialize the controller after
 it lost its state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, linux-sound@vger.kernel.org
In-Reply-To: <20261214131721.52837-3-shengchao.guo@oss.qualcomm.com>
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
 <20261214131721.52837-3-shengchao.guo@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 13:34:25 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] soundwire: qcom: swrm_runtime_resume() omits multi-master
  peer_ctrl reinit
- [High] soundwire: qcom: stale dev_num and bus->assigned not cleared
  before re-enum
- [High] soundwire: qcom: concurrent sdw_handle_slave_status() on
  context-loss resume
- [Medium] soundwire: qcom: swrm_runtime_resume() returns 0 before all
  slaves re-attach
- [Medium] soundwire: qcom: enable_irq() races with context-loss check
  and slave clear
- [Low] soundwire: qcom: missing Fixes trailer for swrm_runtime_resume()
  bug fix
--

commit bc4f709fb9878443fefe71a3ef97ca88d4165882
Author: Shawn Guo <shengchao.guo@oss.qualcomm.com>

> soundwire: qcom: Reinitialize the controller after it lost its state
>
> The SoundWire controller loses its register contents when the LPASS is
> power collapsed while the controller is runtime suspended, which happens
> when the ADSP restarts while audio is idle. If its peripherals support
> clock stop, the controller only restarts the clock and exits clock stop
> on resume, which can't bring up a controller that was reset. The link
> never comes up and playback fails with -ENODATA:
>
>   qcom-soundwire 6b10000.soundwire: swrm_wait_for_frame_gen_enabled: link=
 status not disconnected
>   qcom-soundwire 6b10000.soundwire: link failed to connect
>   qcom-soundwire 6b10000.soundwire: swrm_wait_for_wr_fifo_avail err write=
 overflow
>   wsa884x-codec sdw:1:0:0217:0204:00:0: ASoC error (-61): at snd_soc_pcm_=
component_pm_runtime_get() on sdw:1:0:0217:0204:00:0
>
> On resume, check the enable bit that qcom_swrm_init() sets in
> SWRM_COMP_CFG. If it is clear, mark the peripherals unattached, since
> they lost sync with the bus, and reset, initialize and enumerate the
> controller as is done for controllers whose peripherals don't support
> clock stop. Once the peripherals attach again, the core initializes
> them and their drivers sync their register caches.
>
> Pulse the audio CGCR reset before the check, as the clock stop exit path
> already did, so that the controller registers can be read.
>
> A restart of the ADSP while the controller is runtime active is not
> handled.
>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

[Severity: Low]
This looks like a bug fix for the runtime PM resume path.  Should this
include:

  Fixes: 74e79da9fd46 ("soundwire: qcom: add runtime pm support")

> diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
> index ad28a0fa345df..cac40d1d5627f 100644
> --- a/drivers/soundwire/qcom.c
> +++ b/drivers/soundwire/qcom.c

[ ... ]

> @@ -2093,7 +2110,20 @@ static int __maybe_unused swrm_runtime_resume(stru=
ct device *dev)
>  	clk_prepare_enable(ctrl->hclk);
>  	enable_irq(ctrl->irq);
> =20
> -	if (ctrl->clock_stop_not_supported) {
> +	reinit =3D ctrl->clock_stop_not_supported;
> +	if (!reinit) {
> +		reset_control_reset(ctrl->audio_cgcr);
> +
> +		if (qcom_swrm_lost_context(ctrl)) {
> +			dev_info(ctrl->dev, "lost context while suspended, reinitializing\n");
> +			/* The peripherals lost sync with the reset bus as well */
> +			sdw_clear_slave_status(&ctrl->bus,
> +					       SDW_UNATTACH_REQUEST_MASTER_RESET);
> +			reinit =3D true;
> +		}
> +	}

[Severity: Medium]
Can enable_irq(ctrl->irq) race with qcom_swrm_lost_context() and
sdw_clear_slave_status()?

ctrl->irq is requested with IRQF_TRIGGER_RISING | IRQF_ONESHOT, so an edge
latched while the IRQ was disabled during suspend or power collapse fires
qcom_swrm_irq_handler() as soon as enable_irq() runs.  On AHB-bridge
controllers, qcom_swrm_ahb_reg_read() writes SWRM_AHB_BRIDGE_RD_ADDR_0 and
reads SWRM_AHB_BRIDGE_RD_DATA_0 without locking:

CPU0                               CPU1 (irq thread)
swrm_runtime_resume()
  enable_irq(ctrl->irq)
  qcom_swrm_lost_context()
    reg_read(..., COMP_CFG)
      write RD_ADDR_0
                                   qcom_swrm_irq_handler()
                                     reg_read(..., INT_STATUS)
                                       write RD_ADDR_0  <-- overwrites addr
      read RD_DATA_0  <-- wrong register

This can cause qcom_swrm_lost_context() to misclassify context loss.  On
all controllers, qcom_swrm_irq_handler() calling sdw_handle_slave_status()
and complete(&ctrl->enumeration) also races with sdw_clear_slave_status()
resetting slave->status and slave->first_interrupt_done before
SWRM_COMP_SW_RESET.  Deferring enable_irq(ctrl->irq) until after the
context-loss check, slave status clear, and reinit_completion() would
close this window.

> +
> +	if (reinit) {
>  		reinit_completion(&ctrl->enumeration);
>  		ctrl->reg_write(ctrl, SWRM_COMP_SW_RESET, 0x01);
>  		usleep_range(100, 105);

[Severity: High]
Does re-enabling hardware auto-enumeration after sdw_clear_slave_status()
leave stale slave->dev_num values and bus->assigned bits?

sdw_clear_slave_status() marks each slave SDW_SLAVE_UNATTACHED without
clearing slave->dev_num or bus->assigned.  After SWRM_COMP_SW_RESET and
qcom_swrm_init(), the hardware auto-enumerator assigns fresh device
numbers in attach order, and qcom_swrm_set_slave_dev_num() overwrites
slave->dev_num without clearing the old assignment from other slaves.

On a multi-slave bus such as stereo wsa884x codecs, if peripherals
re-attach in a different order after reset, two sdw_slave instances end up
with the same dev_num.  sdw_get_slave() then returns the first match in
bus->slaves, so sdw_handle_slave_status() initializes and syncs the wrong
slave's register cache onto the physical device and marks that slave
attached prematurely.  Clearing each slave's dev_num and bits
1..SDW_MAX_DEVICES of bus->assigned under bus->bus_lock after
sdw_clear_slave_status() would prevent duplicate assignments.

> @@ -2110,8 +2140,6 @@ static int __maybe_unused swrm_runtime_resume(struc=
t device *dev)
>  		qcom_swrm_get_device_status(ctrl);
>  		sdw_handle_slave_status(&ctrl->bus, ctrl->status);

[Severity: High]
Can swrm_runtime_resume() and qcom_swrm_irq_handler() race on
ctrl->status[] and sdw_handle_slave_status() after context loss?

qcom_swrm_enumerate() calls complete(&ctrl->enumeration) before
qcom_swrm_irq_handler() invokes sdw_handle_slave_status():

CPU0                               CPU1 (irq thread)
swrm_runtime_resume()
  wait_for_completion_timeout()
                                   qcom_swrm_irq_handler()
                                     qcom_swrm_get_device_status()
                                     qcom_swrm_enumerate()
                                       complete(&ctrl->enumeration)
  qcom_swrm_get_device_status()    <-- mutates shared ctrl->status[]
  sdw_handle_slave_status()          sdw_handle_slave_status()  <-- races

Because sdw_clear_slave_status() transitioned slaves to
SDW_SLAVE_UNATTACHED and sdw_handle_slave_status() checks slave->status
and runs sdw_initialize_slave() outside bus->bus_lock, both threads can
overlap sdw_initialize_slave() or one can run sdw_update_slave_status()
(including codec regcache_sync()) before sdw_initialize_slave() finishes.

[Severity: Medium]
Can swrm_runtime_resume() return 0 before all peripherals have re-attached?

qcom_swrm_enumerate() calls complete(&ctrl->enumeration) on the first
slave attach interrupt, and swrm_runtime_resume() ignores both
swrm_wait_for_frame_gen_enabled() failure and the return value of
wait_for_completion_timeout().  On a multi-slave clock-stop-capable bus
such as dual wsa884x speakers, swrm_runtime_resume() returns 0 as soon as
the first slave attaches (or on timeout).

PM core then immediately runs wsa884x_runtime_resume(), which does not
wait for initialization_complete and calls regcache_sync() against an
unattached slave, failing playback with -ENODATA.

>  	} else {
> -		reset_control_reset(ctrl->audio_cgcr);
> -
>  		qcom_swrm_program_mm_sync(ctrl);
>  		/* dependent was resumed first via the device link */
>  		if (ctrl->mm_role =3D=3D QCOM_SWRM_MM_PRIMARY && ctrl->peer_ctrl)

[Severity: High]
Does the reinit path leave ctrl->peer_ctrl uninitialized on multi-master
platforms?

On multi-master controllers such as Glymur swr2 (primary) paired with swr1
(dependent), the dependent controller returns early in
swrm_runtime_resume() after clk_prepare_enable(ctrl->hclk) and relies on
the primary to recover it.  Unlike qcom_swrm_probe() and the clock-stop
exit else branch, the context-loss check and if (reinit) path never check
qcom_swrm_lost_context() on ctrl->peer_ctrl and never reset or call
qcom_swrm_init(ctrl->peer_ctrl).

After LPASS power collapse while runtime suspended, ctrl->peer_ctrl stays
disabled at reset defaults, breaking multi-lane streams routed to the
dependent controller and MM_SYNC between the primary and dependent
controllers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214131721.5283=
7-1-shengchao.guo@oss.qualcomm.com?part=3D2
