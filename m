Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492342;
	b=BSwQ8vSkn8oZ1aojl6O3g+e3k9VYoiyJ8d8UzpecCZ31ZOdCWAEOZ82Rdv4wTzmlTO0S
	 sqx/ikJURsASn/5/cKJhEN4PsgNE5WkIMOADtwvPLe5arRWDos/zJIXEBQxfFoXahB3Mt
	 SUa/aS8l5N56MP+NjkJHqPp5puX3F+fDU540lvCa4wae2ftaQN+d1F+/du0cYUy4WkLSp
	 sVzjlzZvoZcMBxmkPANRBini4nB9otZzdmIEimuD6pkrdtt0csgWgQfqtjt1aOTrjDSXp
	 PNsLupkedkCPG5teYfFbHBXISZZ9xenomPg36qmYa2oMkwalJwIqWo7fpIz403n57nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4OymOGnVcmUFtXBroUjlhn0B2b11ugPWFRcliMgChH4=;
	b=YNKABa0nFijXscErhthCWB7G57N7Dtf4w8uyar4glQGfuuhwk/KsOfzXBGCl2Q2MnH/9
	 I0Dvs233vIMj1hEzf7MDZmsXKEySYDxh2QfypI9mA2qZ9NFCKHqsXv+P8xAv/jkmyonLi
	 1EMy/daNnO3gOvKCFQpreKGYxYZjylxJY3T/izXPKkWcLGmDMrDBsrrxrd6rytE91kiFS
	 rOnuruCk6STQ1n1rCPJqMK5VAsNUspenuEhCK9/n8w6WNhbFU4wmMy7NcuSyHzCCToRqi
	 xF3/CB/3fojal/30R2wiPFZ3aX3e5niYtdthZLnuITZ+/yN3GPqc9J4Sth92ydG6rdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VDl1yvRC;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5F1606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 07:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB5F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VDl1yvRC
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f53e3f1f92so3344145ad.2
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 23:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797492341; x=1798097141; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4OymOGnVcmUFtXBroUjlhn0B2b11ugPWFRcliMgChH4=;
        b=VDl1yvRCqdL4LMrEGkVTBWCad3q+WgWzTM1RgZJcUrVFVwYBpndEbyT8jOxnGXAVnS
         +FCkdBsDZVCE/H7PuFJKEcEVLJPlz+rDxPFP7Mq0klACpbvMEM25J2BTVsEmRpyMRFNW
         UD6I/FxTi8DMth5iLOp+gqeU7G9PERMKit1fxmS1mQ5wigH5kiE63utNMgwDidvS7l68
         L5wrvRmgszdqo3DBKxVTpTGe8TFwT+xRpYtFZb4UiOZ5OtTTQzSOeOgIg0XIU1DvcC2E
         JPg73EoP+d9fNsbyxS7pHcKNIQp+sQUW13ewR8OEVkYkHw8iNbPb+sGzKQq70Vx872LO
         GTLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492341; x=1798097141;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4OymOGnVcmUFtXBroUjlhn0B2b11ugPWFRcliMgChH4=;
        b=0BXjK9bxbLusUvfMCc6KiARog2UgH4JDRRtxV/aijj95cRU5Fj9ETcTVY12RkK+ZZI
         sGNoc3HAFRv2M5RlvvVMVeFkGY6wAhaD33VB4lGMyP0F+SUkra/SpeGPc5S6PxVLhYK9
         t7rdV/yE1kUsV+1k5xA5qK90QdtEHe8HwKTIMqOugK6RtCDFk+IK0sXd2S9pLlyxSbIL
         SJ4tS7xj04n497Ul01S+cRaIxwbGI27az0h4WRBHqRTNO7oGrPuBxwbEed78bKKup5/v
         ZP1MjmUEymcjQyhGytN9UVslEvXY1794qQgyRMO2PQEV/qTXgXqa2Ai+fymvf9Opspds
         Q80w==
X-Forwarded-Encrypted: i=1; AL+hErHOW4QERpZKpIU23Dvp5W2GrkWs4cfDkQyKLJj7Cvk85pIauoApARWbUschSd5cFD0x3CbUGD46lEgF@vger.kernel.org
X-Gm-Message-State: AB4q+uE3qo+mbds8uz3iuvJICv8xvBpmNNGnFQXwoYpyVSPoN+b3lcwv
	51sIF/KK2cBQdDaLOeL6D5a45VjBHxDaoahd7G3bmzVlcr6UeuUOf3+sgcy6h8rPz1g=
X-Gm-Gg: AZFdTZdXUWrByDhtbDaJsBbhbswut/Tw0XhwSfnZgb95XM/tuyFnVqpiiJaKG3ZVPVs
	tEjyv1dbTWqfk8ehV7aYpRd6282rsqPFaT6uVE7Pe30eYTf8r1vfr4Zr6MwxJGXXy++mAYnXFhe
	s6jVL0XHyswmMsugORYpNVHJ2PO2U8b5MinG9P+umBhd/sSluoXTIiMMRPkc1nPeKpiArRia6S2
	P6b5RJLiscR/2o4VRnTY/x+EgYqyWQoTHB6vXD80EhxltDx5AgZLqxo2/GxJyXMqiim+m/4g4jO
	FuKrCiPRRiAqZ9zebiLeSynUrXjWgSTC+v3TrerKQvgZIlzCiv/DJAOlg4trf20MgM65M0ZsiFC
	ea6w2fJJAH9T0J2Whn2aQ7qqIokPhorMij/BMIqCgs2N2sLNrBpbGaFGhKNOh5oaF1aQCfR/gUK
	+gtYHxBm404kfg7hJRahPG+amUta9Pq4YDqXK2+1/be6+0Y/2YvbYko6aZPsFffOMdFzqTECLjH
	0s4+lq7Bdy5YcA2jC8rnDQ0hYyLTRgeMKqsUxe6nfNflUjp5mecRKvl9PoEt88ulD8C7iMbu3XT
	on28FBBNZBV8JA/VzkElDa0QF0AUscvhmQHRcCBjUeGGObZvbkGK3esiZurQKj0zBytxDs5o
X-Received: by 2002:a17:902:e551:b0:2f5:319:a2e5 with SMTP id d9443c01a7336-2f548fef06amr9832605ad.62.1797492340742;
        Wed, 16 Dec 2026 23:25:40 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9cac2sm66336505ad.50.2026.12.16.23.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:25:39 -0800 (PST)
Date: Thu, 17 Dec 2026 12:55:37 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Linus Walleij <linus.walleij@linaro.org>,
	Kent Gibson <warthog618@gmail.com>,
	Vincent Fazio <vfazio@xes-inc.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Erik Wierich <erik@riscstar.com>, linux-gpio@vger.kernel.org,
	brgl@kernel.org
Subject: Re: [PATCH libgpiod 03/10] build: make Rust bindings depend on the
 test suite
Message-ID: <ayOOcYc3Eqfersog@vireshk-B250M-D3H>
References: <20261216-build-opts-fixes-v1-0-855d88809c14@oss.qualcomm.com>
 <20261216-build-opts-fixes-v1-3-855d88809c14@oss.qualcomm.com>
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
In-Reply-To: <20261216-build-opts-fixes-v1-3-855d88809c14@oss.qualcomm.com>

On 16-12-26, 15:34, Bartosz Golaszewski wrote:
> The Rust workspace contains the gpiosim-sys crate which links against
> libgpiosim and bindings/rust/meson.build passes the location of its
> static archive to cargo. libgpiosim is only built as part of the test
> suite though so enabling Rust bindings without the tests breaks the
> configuration step:
> 
>   $ meson setup build -Dbindings-rust=enabled -Dtests=disabled
>   bindings/rust/meson.build:6:47: ERROR: Unknown variable "libgpiosim_static".
> 
> The same happens with the default -Dtests=auto if any of the test
> dependencies is missing.
> 
> Make the bindings-rust feature require the tests to be enabled: an
> explicit -Dbindings-rust=enabled fails with a meaningful message and
> 'auto' gets disabled.
> 
> Fixes: 97bab4cc87dd ("build: replace autotools with meson & ninja")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  meson.build | 4 ++++
>  1 file changed, 4 insertions(+)

Reviewed-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
