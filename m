Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191049;
	b=HhnNzwZy8MagMBU9TYvzdDXCxAXIc8b9pGBM0owBuYO2/qrQFWdVA8BQ2fQyzl/EQdEg
	 pZB/hX0ql+xLuGaxEMLcZbGP+kjHyF/VdRhjvK5DQzaBHnRox/l3DtZX1YDkDpMCn7Uq3
	 RaDYtDrs9N5RoenudaNoy/JqdsUoY4u4ADJ/uBbpim/ygFGeUe4qZW5F+0/r9TTjy5QEU
	 Tv2b9i6SG/1Z5Gu3SHs2B+3unJmZm1zAa3FMGpSRRZ2S87vl8iL22GGbKNxw8NoDejplZ
	 Jj5X8Z99SbT2E1sFn3mynrsu3H/hxIZPUQ4iGCd3eyLpGOsdc6UCcqdYVcanY4JEdDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C54SyIpo974l8+35ChYX0KyWIUlXc39+qbGITD2/K0Y=;
	b=f3OOpVIWSAZnN3x7o4xniEfzMGk1zMYsTICAoy6CS8RddgjOAIH4+QEluh4heOkW87Ng
	 qAhPonm/J6MS9R6cz+ItBILF2SeKDTi0S+8K91qMTl6j94OFj8VU4vzKOQgzN8TRTLEao
	 DciSE+2cUs3w66Oeskd9/4JwnMXlZztpX907ISpZK2XfPbg2dP5inJ1Jks/j23YKLPSq6
	 vCIH6+rZSY7N7ereHICNNv9Bd9DHuARIVQxF+VsUfCYjfBqg1gGMQc+xda1ePk+OsLEFB
	 efNjPzDDMWZY8L3t2m0XHVRoi+Hu9VXJ27eBSq6+nYziYbfUjkOOUL/T+voN3HoVIDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=geJeGvRI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1850606A327
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 19:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=geJeGvRI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F91E1F00936;
	Sun, 13 Dec 2026 19:44:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797191049;
	bh=C54SyIpo974l8+35ChYX0KyWIUlXc39+qbGITD2/K0Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=geJeGvRIFPDt1iPzXykgTQVMOdwHbpoWk4EZAHOx2svIEJJ13kHPAlC5IYglM38zu
	 LKUUGflpYXsySzM6D4uebOJEH2saWvP2NT9+paLEyWM9A0vGINNSlQHwKYY4iy3e8O
	 3estJxD2723iDtw2a8KMSBBsc1M2UkCuqZo5teWplvfPJKJo3b9rmVkJznExrPFNMd
	 GnsmyFtYVoUyd79nPPiqUtCsV3baMYeXzqoIIlC4mIPq6LcYdqO0c+rQc/+zez/7T1
	 ANp0FFIVaLbKukl9jpdkXNEpIyK93WIPSU5nLn3+zQA3X80FzJ1qtZ8jB4n2JMSWuP
	 Wg8AdWpxZ7HLA==
Message-ID: <sashiko-outbox-267202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] hte: tegra194: correlate captured timestamps to
 CLOCK_REALTIME
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eli Gavril" <eli.gavril@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261213193127.2934478-4-eli.gavril@gmail.com>
References: <20261213193127.2934478-1-eli.gavril@gmail.com>
 <20261213193127.2934478-4-eli.gavril@gmail.com>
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
Date: Sun, 13 Dec 2026 19:44:08 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] hte: tegra194: tegra_hte_snapshot() assumes physical TSC and
  fixed rate
- [Medium] hte: tegra194: tegra_hte_read_fifo() ignores NTP slew and
  clock steps
- [Medium] hte: tegra194: integer underflow and rollover bug in
  realtime_ns math
- [Medium] hte: tegra194: repeated ktime_get_snapshot_id() in hardirq
  inner loop
--

commit 537d67cf0bdd764063c85c76c61c30d2a9f47e61
Author: Eli Gavril <eli.gavril@gmail.com>

hte: tegra194: correlate captured timestamps to CLOCK_REALTIME

This commit adds HTE_TS_REALTIME support to the Tegra GPIO GTE driver so
captured hardware timestamps are correlated to CLOCK_REALTIME using
ktime_get_snapshot_id() in tegra_hte_read_fifo().

> diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
> index a2d17590400fd..8a6b917fb7e1f 100644
> --- a/drivers/hte/hte-tegra194.c
> +++ b/drivers/hte/hte-tegra194.c

[ ... ]

> @@ -653,6 +654,13 @@ static int tegra_hte_disable(struct hte_chip *chip, =
u32 line_id)
>  	return tegra_hte_en_dis_common(chip, line_id, false);
>  }
> =20
> +/* Usable only while the clocksource is the counter the GTE timestamps w=
ith. */
> +static bool tegra_hte_snapshot(struct system_time_snapshot *snap)
> +{
> +	ktime_get_snapshot_id(CLOCK_REALTIME, snap);
> +	return snap->valid && snap->cs_id =3D=3D CSID_ARM_ARCH_COUNTER;
> +}

[Severity: Medium]
Does checking CSID_ARM_ARCH_COUNTER guarantee that snap.cycles matches the
physical SoC TSC that the GTE latches?

In arch_counter_register(), clocksource_counter reads CNTVCT_EL0 at EL1 or
with virtual timer PPIs.  With non-zero CNTVOFF_EL2 under a hypervisor,
subtracting physical GTE cycles from virtual snap.cycles shifts every
el.realtime_ns by CNTVOFF_EL2 << tsc_ns_shift instead of failing the reques=
t.

tegra_hte_snapshot() also never checks arch_timer_get_rate() against
gs->prov_data->tsc_clkrate_hz before scaling snap.cycles with tsc_ns_shift.

[ ... ]

> @@ -771,6 +787,12 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc=
 *gs)
>  				continue;
>  			el.tsc =3D tsc << tsc_ns_shift;
>  			el.raw_level =3D tegra_hte_get_level(gs, line_id);
> +			el.realtime_ns =3D 0;
> +			if (gs->line_data &&
> +			    (gs->line_data[line_id].flags & HTE_TS_REALTIME) &&
> +			    tegra_hte_snapshot(&snap))
> +				el.realtime_ns =3D ktime_to_ns(snap.systime) -
> +					((snap.cycles << tsc_ns_shift) - el.tsc);
>  			hte_push_ts_ns(gs->chip, line_id, &el);
>  		}
>  		tegra_hte_writel(gs, HTE_TECMD, HTE_TECMD_CMD_POP);

[Severity: Medium]
Can FIFO dwell time cause el.realtime_ns to drift under NTP slew or apply
post-step wall-clock time to pre-step edges?

tegra_hte_probe() honors nvidia,int-threshold up to 256, so events can sit
in the hardware FIFO before tegra_hte_isr() runs.  Subtracting an unslewed
cycle delta drifts from the slewed snap.systime by up to 500 us per second
of residency.

Ignoring snap.clock_was_set_seq and snap.cs_was_changed_seq also lets a
CLOCK_REALTIME step or transient clocksource switch silently correlate
pre-step events against post-step time instead of reporting realtime_ns 0.

[Severity: Medium]
Can this subtraction underflow u64 or mishandle sub-64-bit counter wrap?

ktime_to_ns(snap.systime) returns s64, which is promoted to u64 by the
unsigned delta.  If CLOCK_REALTIME is negative or smaller than the delta
(for example, booting without an RTC battery near epoch 0), el.realtime_ns
wraps near U64_MAX instead of staying 0.

On Tegra194/234 the TSC and arch_sys_counter are 56 bits wide (61 bits at
1 GHz on Tegra264).  Shifting snap.cycles and tsc before subtracting
without masking to the counter width jumps el.realtime_ns forward by
2^61 ns on wraparound, and snap.cycles < tsc wraps into a future timestamp.

[Severity: Medium]
Should tegra_hte_snapshot() be hoisted out of the inner while (acv) loop?

tegra_hte_read_fifo() runs in hardirq context from tegra_hte_isr() and can
drain up to 256 FIFO entries with up to 32 simultaneous lines per slice.
Calling ktime_get_snapshot_id() on every inner iteration repeats the
tk_core.seq loop, ISB/counter read, and mono/raw conversions unnecessarily.

It can also give slightly different realtime_ns offsets to simultaneous
edges that share the same hardware tsc.  Taking one lazy snapshot per
tegra_hte_read_fifo() call (refreshing only if a later entry has
tsc > snap.cycles) avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213193127.2934=
478-1-eli.gavril@gmail.com?part=3D3
