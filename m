Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322928;
	b=Q514bRblz2WrpSnXmNVkAa8qNOQ18ojtFyOnGosdw95a4pbGKLDnB35WV1LreB/Lh8cW
	 Cn009KwMxz5b3Q5P8BbxdG1EbPT9OQg71y2Bkse4RzXy4jtFOQCFhinguMMKKnKQL38Sm
	 XUr24UZd6dokuk13jRL00TXV6d3ivpI8Gz6ZZwV/G1pK8U7CHICE+OPWzHTLgf2LHgeku
	 emdCvYzrhohB0ke4rdPGTw9f3kX2HCNN3x1NN9JjwSgRAD8BfQRb+rOwszr9EDFl2ufHM
	 1o7Ox+9rplrhHeBOxLKoRbgKHKgqAvoEi/VESnMVODGgfgvGBjwBFx8hr4qf1MJyd0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=Jud3xUBtbKmQs8TzZxGx0fEBn4hd2AjSUP9Xd8Y+9Vc=;
	b=no0esHw2SDyh9R06xExtAVnZdXt0R0M2dWJrQugyYz9vdbqne8bnfk0M2mL6uSEf3nux
	 X+QnvD11cNCy1HjH5dW/LK1ftZpeowSo1IkTUZUtpxw67iuf+ZgVmzYOPSpveNRRm9oWt
	 auYcgY2HzO+y2C6JxVlA0f6Hwim5Fm/6nTCf2QoVQ+tVQIfc/nCVJh4+8lMMeIa4Hh7Sl
	 oyv7Tk8MSLT4wUMMIF980NEtzqyOvvLiRtEM6pSaXVbK3VgmNT68DUWSYcxCIysRX8C/Q
	 ryH72B1X8qzp+fyIVhjvNxkks7sSiWyvZd5OdkOFGq7S7Xd28dJx36MzmU6KDin5avA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFKRWwnh;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF3F606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 22:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF3F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFKRWwnh
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1d1abd4ecfdso2652181c88.1
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 14:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798322927; x=1798927727; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jud3xUBtbKmQs8TzZxGx0fEBn4hd2AjSUP9Xd8Y+9Vc=;
        b=aFKRWwnhbqmQO2I7h+2S7FNjSUyT67KTeGg9hK5RhD9St9pmgHgvKOxyB35OtEPqck
         oIJPEY0kCsCsUTdiz0qzS4kPomaNNox4ZfKVm/9EPSFZS9zSYMy70kpAvYfNHN6sH22A
         KS4f4HH8H7ucFy4WsDlC3FrzXbPCFD9otABUtL2j4T4U/FkeT/4dsTO/lR107rVe5zBi
         1tj1y1xDwsvX0Mvslk9d+r04D1gZrlPeRsijkaWim9xBtQMnQcbmIDIunz2+piW3riLL
         78TFeJ/gjb0ROo/jIn49/Yow4mIIkMlh23VJLAdLNyOj3Jx1dwPRticf+Dx4T9p82+Rb
         tRrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798322927; x=1798927727;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Jud3xUBtbKmQs8TzZxGx0fEBn4hd2AjSUP9Xd8Y+9Vc=;
        b=sCqxCrFZfQ1wqyMLG9ar9tCUD+vhPlHGe1/cH5ePSjK0CsDD/Ryvh6EwWeZZG2h0Oh
         WovZnr/38v/Rzdu3a0IhmGOX3gbXdepa4ZWIKNRrMCTwnqm9OqEAO0MLTpMcU8VSy1ih
         HF4twelRBAkAKTz/kgcfcYWuN3AoNRgMYA2lxv+DyZHvVgt16POCSG+AAVDUVS9IAJ3G
         bem2ack6fFVw6UuXU+Vds0GY3ootlhBlt3agI6ykFREyp+c9OnULdznNGlfoyqFbG3Rl
         JjFS2zxjtPo3mbH8PHbJ8WV0GGhrl6N4y3Qwre9aKRtFQzQjqH6BOK+/euy7evSk2FUn
         sZIw==
X-Forwarded-Encrypted: i=1; AL+hErFA7b0gviqiDlSFjQmWw+h7/2zaxkRfNNtRntvm4K+fqTwkz3b2ZU1Q3vY5jW2ngY5CqhYdjlfmJ0gh@vger.kernel.org
X-Gm-Message-State: AB4q+uEeBLxUFg+8RXS+iknlGUb61YESMOrLziYIHu/VlbyTYyxhCaNX
	nuLx3NmO94Opx/cCc6e88XVWEf5mMy0HIqeI4KPNGCnXHE9XcziRE4F4
X-Gm-Gg: AZFdTZek3xw2vbVU57lB2UitNN8pCdAk3yyhLycMDkPJUf6mAoEtzWuOQaP5ufsDBRw
	FX3sy927C96CuqafJ5doALeA8v7owOZdwjv/E/ufT6VjmgRF1fMrbXvT0u7dPRCFhGkwkBbDEXk
	EKKuyTBCmBoV88YCaKcgwhAhE+gm+3zOFExvOeDTHCk0Qehx+c67fJ55m4sKOBEIV1Jbj6s5L1G
	Q70n9yizHdN7Z8nzX0F6BV7543PN0HZ/bykEhLJlRvB4b7CsZmTbgv0LS10qkKiNByRnysg13tM
	xDBhivpT1MiA0CKkkBdFr6k2opNrHdiB19XOQM4UIwGAyVMdUXG0CfrZB1LwRhi2w3S8it+bHyK
	zA/2ud/0MIlqmVSHek0QpPJIKf7f8hUaCJFLMyMrK3Nbv5kcNyBLW1dLEHdriHvKcsOCDak7cB+
	kHO9AZR5gJV1AXSt0dxG9tiLtpTQfkotmv9cIfnh8oo3rwpwxHBKFPuPS/RJRgUWyjY0WgPwkNB
	KWuedlRW7vfTFqyFUjvKmbGNnpRnmXCTjXgqU3HO/je3MZ7vxGGh5nVwDmo4E8lwA7DTs/DhD1Z
	HWPahOoZ1bmHzhIuo7WJ/bOTHVTbmRaaj72Bpi/D9TrKPYyB9dHF4YQsQH9toq5JMhNnJDlwqlF
	/qtclJOtMzQ9wMA==
X-Received: by 2002:a05:7300:7481:b0:361:167c:2364 with SMTP id 5a478bee46e88-38b2783baeamr28189156eec.8.1798322927293;
        Sat, 26 Dec 2026 14:08:47 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm32852976eec.5.2026.12.26.14.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:08:46 -0800 (PST)
Date: Sat, 26 Dec 2026 14:08:46 -0800
Message-ID: <bddd0da20b95758856e52aef12801b76@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: broonie@kernel.org,
	linux-sound@vger.kernel.org,
	Markus.Elfring@web.de,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH v20 00/12] ASoC: Yoga Book headset buttons and GPIO handling
In-Reply-To: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Maurizio,

On Sat, Dec 26, 2026 at 10:53:52PM +0100, Maurizio Casciano wrote:
> The Lenovo Yoga Book YB1-X91F/L uses the RT5677 microphone bias
> supply for TS3A227E headset buttons. This series restores button
> detection after a headset swap during suspend and restores the
> amplifier GPIOs after a codec reset.
...
> Sashiko flagged the v19 issues. I used OpenAI Codex for analysis,
> code changes, test harnesses and patch descriptions. I repeated
> both functional reviews using review-prompts after correcting a
> retry reservation lost during settling in an earlier local draft.

Please stop posting new versions. Sending 20 revisions in four days by
bouncing patches back and forth between Codex and Sashiko, with zero
feedback from the ASoC maintainers, is spamming the mailing lists and
wasting reviewers' time.

Worse, blindly patching every bot complaint has ballooned a small
headset fix into a 12-patch mess that adds new ALSA/ASoC core locking
and APIs for a single board, turns ts3a227e into an over-engineered
state machine, shoves Yoga Book DMI quirks into the generic rt5677
codec driver, and rewrites rt5677 DSP/VAD and legacy SST code that you
can not even test on hardware. None of that is going to get merged in
this form.

Do not send a v21 right now. Step back, drop the speculative
fault-recovery machinery and untested DSP/SST rewrites, split the
independent fixes like rt5677 error propagation and GPIO resume restore
into small separate patches, and wait for Mark and the ASoC maintainers
to weigh in on the basic design first.

Thanks.

-- 
Dmitry
