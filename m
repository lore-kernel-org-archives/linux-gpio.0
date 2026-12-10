Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893504;
	b=qruDd1t4FikhGIsbXsk7vej8ZGuZPAQ1P694AZaEIpdjYpPjy+DLS4x/Scz0hznxk6pX
	 23XBzsEYuTVDJLtDpa+lNUOuo1oKdKR/4qjn54MEARSfyx5yWmfFhlad3pOE8oQfEF8hN
	 Babq6YGg2WO//xmZgvQsz62QvPhiY9XMsNVtu/RO3Zqd4Ah0t25VP0Kz1j0Ycr+W9Sjgp
	 nepjf/kmyjz0NF602ymT9h5C1gbWl6tiqCacHYVwWf/mOpz+Nqmw8C4LkwX680u+LKhBZ
	 OHLGATS+enVMFW/6WZTLw+cejxQ4O5xlchdOz021RMkwsxayH94f71nYfbwmA4Bb4qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893504;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CqsRiSxsoz2mPlaSy2GXkrYTeHFT2z2+r1FjprpZyXI=;
	b=SmJEGPid2E+bI6DlWLTfnLGLG6262aZyBuR6WYhAUV0u8uNCxhVPaTiIAoSVfG/VdmLo
	 YkT0zYCuAcv+0FSr4/S/eETWkouI4GQyFLHhM2ZEwKsVj/SIR9UIfprYxmoEy6tExITJE
	 5fNxDteHIwxZpPQ0k+1oKc1UlmwoAOLzKn77PbqGE0z/r/4eaMeShP7rxGeyFZGv7ruOi
	 /uKi+YTnoQUwxI+IkpvhC6NVWktE7nxUPwrj84uIvmGVdVFUXM7GPpJ/cvU/ZtdLWcYg1
	 uj3he+qboHVynxrES2ywCC/qjxBrdVH+6UdkFvvdLcEBSAwT+QPijJfpHXacRI5MZCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVB2ONKO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BF6E8606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVB2ONKO
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 823F31F00A04;
	Thu, 10 Dec 2026 09:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893504;
	bh=CqsRiSxsoz2mPlaSy2GXkrYTeHFT2z2+r1FjprpZyXI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iVB2ONKOhL8grdunqwwxj6MlQgpDIPvNmH7x8ZrGH0ma9QYnFDH+NMSPZSZR+nLd+
	 AJijlAdtD2GujsL0KPAQtJp8+7fTxwRaKWbi4+0zd/En1/27nN0bLQDyguQjaM3UPu
	 GucDRNTer9K4XaTSh4RzearIxgaPRsT3GtlbgGrmznuR5lpC731Y3c39jVjbF9vyg4
	 OXflMn4KrSun9OUR2NXMChzWVTaDZqwviDi1dIz3B+leeDCqliMAo7/7B/BW0/FTKs
	 39YBoIteDY9wML2BHNDhKtzd+WkrLjYINbIT8QgQjJ39clKwUKoAAyTPeJzRwTm92+
	 X57Vdc13J0rwQ==
Date: Thu, 10 Dec 2026 10:05:00 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Khem Raj <raj.khem@gmail.com>
Cc: linux-gpio@vger.kernel.org, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Khem Raj <khem.raj@oss.qualcomm.com>
Subject: Re: [libgpiod][PATCH] tests: edge-event: fix races when reading more
 events than queued
Message-ID: <lwqwbdn33gdjososqv5pkyfxzhmf7sreupc7mes3pwoadbcpjb@cbrxjt5qr4r7>
References: <20261210040610.1702138-1-khem.raj@oss.qualcomm.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210040610.1702138-1-khem.raj@oss.qualcomm.com>

On Wed, Dec 09, 2026 at 08:06:10PM -0800, Khem Raj wrote:
> The test toggles one simulated line seven times with a 500us sleep after
> each toggle and then expects a single read of up to twelve events to
> return all seven. On a slow or loaded machine (e.g. a QEMU guest running
> the test suite) this fails:
> 
>   tests-edge-event.c:608:...: assertion failed (ret == 7): (6 == 7)
> 
> There are two races. gpio-sim raises the line interrupts through
> irq_sim, so two changes of the same line that happen before the
> interrupt is handled are delivered as one interrupt and one edge is
> lost. And the events are queued asynchronously, so the last ones may not
> be there yet when the read happens.
> 
> Generate one edge on each of seven lines instead of seven edges on one
> line, and read until all seven events have arrived, waiting for an event
> to be pending before each read and asking for more events than are left
> every time. Each read still has to return the queued events without
> blocking, which is what the test checks, and the final check that no
> further events are pending is unchanged.
>

Makes sense, thanks. What bothers me is that with these changes, we no
longer test if a read() returns everything that's queued without blocking
so this patch slightly changes the semantics of what's tested. I can
live with that as it still technically tests if "fewer events than asked
for are returned" but I'd still prefer to see a test checking multiple
events for a single line in such case - possibly without the strict
checking of the number of events actually queued.

Maybe keep this test and relax the assertion to check if more than 1
event is queued and add a second one that does what you do here?

Also see some nits below.

> Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>

SoB mismatch against the author email.

Can you also include the Fixes tag?

> ---
>  tests/tests-edge-event.c | 53 ++++++++++++++++++++++++----------------
>  1 file changed, 32 insertions(+), 21 deletions(-)
> 
> diff --git a/tests/tests-edge-event.c b/tests/tests-edge-event.c
> index 6c7ce20..5c37c10 100644
> --- a/tests/tests-edge-event.c
> +++ b/tests/tests-edge-event.c
> @@ -566,7 +566,8 @@ GPIOD_TEST_CASE(event_copy)
>  
>  GPIOD_TEST_CASE(reading_more_events_than_the_queue_contains_doesnt_block)
>  {
> -	static const guint offset = 2;
> +	static const guint offsets[] = { 0, 1, 2, 3, 4, 5, 6 };
> +	static const gint num_events = G_N_ELEMENTS(offsets);

You've defined num_events here...

>  
>  	g_autoptr(GPIOSimChip) sim = g_gpiosim_chip_new("num-lines", 8, NULL);
>  	g_autoptr(struct_gpiod_chip) chip = NULL;
> @@ -574,7 +575,8 @@ GPIOD_TEST_CASE(reading_more_events_than_the_queue_contains_doesnt_block)
>  	g_autoptr(struct_gpiod_line_config) line_cfg = NULL;
>  	g_autoptr(struct_gpiod_line_request) request = NULL;
>  	g_autoptr(struct_gpiod_edge_event_buffer) buffer = NULL;
> -	gint ret;
> +	gint ret, total = 0;
> +	guint i;
>  
>  	chip = gpiod_test_open_chip_or_fail(g_gpiosim_chip_get_dev_path(sim));
>  	settings = gpiod_test_create_line_settings_or_fail();
> @@ -584,29 +586,38 @@ GPIOD_TEST_CASE(reading_more_events_than_the_queue_contains_doesnt_block)
>  	gpiod_line_settings_set_direction(settings, GPIOD_LINE_DIRECTION_INPUT);
>  	gpiod_line_settings_set_edge_detection(settings, GPIOD_LINE_EDGE_BOTH);
>  
> -	gpiod_test_line_config_add_line_settings_or_fail(line_cfg, &offset, 1,
> -							 settings);
> +	gpiod_test_line_config_add_line_settings_or_fail(line_cfg, offsets,
> +							 num_events, settings);
>  
>  	request = gpiod_test_chip_request_lines_or_fail(chip, NULL, line_cfg);
>  
> -	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_UP);
> -	g_usleep(500);
> -	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_DOWN);
> -	g_usleep(500);
> -	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_UP);
> -	g_usleep(500);
> -	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_DOWN);
> -	g_usleep(500);
> -	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_UP);
> -	g_usleep(500);
> -	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_DOWN);
> -	g_usleep(500);
> -	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_UP);
> -	g_usleep(500);
> +	/*
> +	 * Generate one edge per line: the simulator merges changes of the
> +	 * same line that happen before its interrupt is handled, so toggling
> +	 * a single line repeatedly can lose events on a slow machine.
> +	 */
> +	for (i = 0; i < G_N_ELEMENTS(offsets); i++)

... why not use it consistently?

> +		g_gpiosim_chip_set_pull(sim, offsets[i], G_GPIOSIM_PULL_UP);
>  
> -	ret = gpiod_line_request_read_edge_events(request, buffer, 12);
> -	g_assert_cmpint(ret, ==, 7);
> -	gpiod_test_return_if_failed();
> +	/*
> +	 * The events are also delivered asynchronously, so not all of them
> +	 * may be queued yet. Read until all have arrived, each time asking
> +	 * for more events than are left after waiting for one to be pending:
> +	 * every read has to return the queued events instead of blocking.
> +	 */
> +	while (total < num_events) {
> +		ret = gpiod_line_request_wait_edge_events(request,
> +							  1000000000);
> +		g_assert_cmpint(ret, ==, 1);
> +		gpiod_test_return_if_failed();
> +
> +		ret = gpiod_line_request_read_edge_events(request, buffer, 12);
> +		g_assert_cmpint(ret, >, 0);
> +		g_assert_cmpint(ret, <=, num_events - total);
> +		gpiod_test_return_if_failed();
> +
> +		total += ret;
> +	}
>  
>  	ret = gpiod_line_request_wait_edge_events(request, 1000);
>  	g_assert_cmpint(ret, ==, 0);

Thanks,
Bartosz
