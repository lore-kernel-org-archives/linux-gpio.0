Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228671;
	b=h4Ns2mPoDBdNC3nOOuhjKHmZcUTQNRwX/tBNfVS2lLMslsJofsqgBN/5EkOjZ4yWcpNB
	 8sEd+Y1fjaE9cF1FLT+VpCYnjkKvTtF+GcXBm1A9fVd/vxuz8OQgKkEKZ/hsBPT4QURPE
	 vVGAEPdxfXZWv8R2ZA0EGGMwsI7YXOCN8EtjvCjinavGOgP+4TE1jGmPQK1GmOKBSZ1bO
	 jx8TtErgN8RQAt0DVIyIfxjjg8udOSf7wgR1fJhrXdVihHWf/1O+ra+Z48uIUzsTU3I4K
	 ROFchVIvx2wlj8fJRbXv+9wmWXE07BZL1KiJM0/0a3wFLq2IG+ChYltkySCzvpiSCTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228671;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BjsLpzHDbemt79YXAlt99gkWS0fcKphH+94xs+jML9w=;
	b=VZ6W9ymxfk5kslS4s+FoPC/Ram+XieyKj9gHfRcoCmvQhthZSIbgrU+zVQweNyL+EM+u
	 jz4pUVTInVCnVsw8h+BpJRTqY8RNFq5+TfE9K2ocawNjzwmVHchqyCMdjz9PZO+ktyrQX
	 GX/TQyO8SBqxqT9Y0oxRXE/WQG96QsSh4CpAAy+CSjZ5vH9e6Eh9gwGnUkwuDIFxMINpS
	 +ZfcbRrvty9IOyVQNHhiRulOYodYamZJLKFu7zwSkjbPNOIyIdnYOyH94AHbt7ll/OgEY
	 hSCRBdOIimNKIZ9cc+Fy1dMXwdKUbmQsUMjuWLfpKcbe4UzH/QIWJkJ083VrqeLx/kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Waa2tKem;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7DE606A31A;
	Fri, 25 Dec 2026 19:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Waa2tKem
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 356691F000D9;
	Fri, 25 Dec 2026 19:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798228671;
	bh=BjsLpzHDbemt79YXAlt99gkWS0fcKphH+94xs+jML9w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Waa2tKemgBplAEK+Ua03fIOtq+4WTPECKQFbaJDZChYVI0YpU/HEu9SkEZ8EM8U6K
	 G3O3yehZUyo7Vrv+hj/gmxeEGnM1GDBXsn9j6RIGIILgiMlxghItvP0mqiDnqrHmeS
	 Xc/IhUQiQtafIqv8UKySdKsDibBJZYb/aXhzQCxwMp1CkZ9NrEX9y8JBwvE/cQPnZK
	 mNTFAPzbwgI+2nn+Jh5HOns3fho2Wy3ljrG78WYbpAmBPJb7ciEBdU3CWoWFTrstrN
	 YJsRroz7HT3gSjyJj94bYe7dj1EYl2KVuzcCka2AnDZ6SR+v/joZhOJb6/ZfrJaxIm
	 tHrt62A8utCEQ==
Message-ID: <sashiko-outbox-288419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 05/10] ASoC: ts3a227e: Check microphone bias before
 arming headset keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225183728.805928-6-mauriziocasciano7@gmail.com>
References: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
 <20261225183728.805928-6-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 19:57:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: ts3a227e: lost reserved settling retry after
  ts3a227e_disable_keys()
- [Low] ASoC: ts3a227e: ts3a227e_arm() -EAGAIN return bypasses IRQ
  recovery resample
--

commit c4ec6369e4d3785917d9c9487bfdeb47c5eae215
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Check microphone bias before arming headset keys

This patch lets a machine driver provide a microphone bias readiness check
and settling delay before ts3a227e enables headset button detection, and ad=
ds
ts3a227e_set_bias_jack() and ts3a227e_pause_jack() to coordinate with the
bias supplier across suspend and resume.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index efd401a2107de..e6c086771d950 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> @@ -346,8 +360,39 @@ static int ts3a227e_enable_keys(struct ts3a227e *ts)
>  	return 0;
>  }
> =20
> +static int ts3a227e_arm(struct ts3a227e *ts, bool settled)
> +{
> +	int ret;
> +
> +	if (ts->bias) {
> +		ret =3D ts->bias->check(ts->bias->component, !settled);
> +		if (ret > 0) {
> +			/* Only the supplier should restart a bias wait. */
> +			cancel_delayed_work(&ts->key_work);
> +			ts->retry_queued =3D false;
> +			ts3a227e_reset_retries(ts);
> +			ts->phase =3D TS3A227E_WAIT_BIAS;
> +			return 0;
> +		}
> +		if (ret =3D=3D -EAGAIN) {
> +			/* The supplier is still settling. */
> +			ts3a227e_retry(ts);
> +			return 0;
> +		}

[Severity: Low]
Does returning 0 on -EAGAIN bypass the post-exhaustion IRQ resample in
ts3a227e_interrupt()?

If a non-accessory interrupt arrives after retries are exhausted
(ts->retries =3D=3D 3 and ts->phase =3D=3D TS3A227E_RETRY), ts3a227e_proces=
s_events()
reads both read-to-clear latches and calls ts3a227e_arm() without resetting
ts->retries.

When ts->bias->check() then returns -EAGAIN, ts3a227e_retry() skips queuing
work because ts->retries < 3 is false, and returning 0 prevents
ts3a227e_interrupt() from decrementing ts->retries to 2 for one final
resample.  Headset button detection stays disabled until a new accessory
event or PM restart.

[ ... ]

> @@ -364,6 +409,8 @@ static int ts3a227e_update_state(struct ts3a227e *ts,=
 unsigned int acc)
>  	}
> =20
>  	ret =3D ts3a227e_disable_keys(ts);
> +	if (ret && settled)
> +		ts3a227e_reserve_retry(ts);
> =20
>  	/* Run bias notifiers even if the subsequent key enable fails. */
>  	ts->plugged =3D plugged;
> @@ -379,7 +426,7 @@ static int ts3a227e_update_state(struct ts3a227e *ts,=
 unsigned int acc)
>  		return 0;
>  	}
> =20
> -	return ts3a227e_enable_keys(ts);
> +	return ts3a227e_arm(ts, settled);
>  }

[Severity: Medium]
Can the reserved settling retry be lost when ts3a227e_arm(ts, true) fails
after ts3a227e_disable_keys() succeeds?

When pre-settling succeeds on the final retry (ts->retries =3D=3D 3) and the
settling timer fires, ts3a227e_update_state() runs with settled set to true
and calls ts3a227e_disable_keys(), which unconditionally overwrites ts->pha=
se
from TS3A227E_SETTLING to TS3A227E_IDLE.

If ts3a227e_disable_keys() succeeds and ts3a227e_arm() later fails (for
example -EAGAIN or another error from ts->bias->check(), or a KP_ENABLE
write failure in ts3a227e_enable_keys()), ts3a227e_retry() sees ts->phase
as TS3A227E_IDLE instead of TS3A227E_SETTLING.

ts3a227e_retry() then skips ts3a227e_reserve_retry() and queues no retry
because ts->retries =3D=3D 3.  Headset button detection stays disabled and =
the
cleared interrupt latches go unresampled until a new plug event or PM
restart.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225183728.8059=
28-1-mauriziocasciano7@gmail.com?part=3D5
