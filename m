Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832744;
	b=uM4u1LJTXGjsGeIuu5fdMe/jHGTglm1DzHn2uqfhPFK3ZJJBOHodk9U2/BVhhxG4+QJj
	 nd1kI3P/OpflkWzhK2/jxc2e0xf9fNxyJ6/PpA5C+0v9R+5xEtSzpFBcQj2DLg9P1RO6w
	 /i5mIe84K7AlIPoWyu3P2YyeCCO3YDgbqg34jZ1fSfqVM+m9KcRfiOLgK6KbA07KdeHBU
	 KSi4vQ2HWzCxu/RtfqYJvUBpZcpcIkezDo0/ihquIxQrDKKGMejDZyM5PsE2Nv2uP29xa
	 NRY9s5oXb3+VYTzHwXHGfFTZE2MH2XQNl0bqraRZqB9vPuXtGvFG3CT7XjX+hXplCXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=6aeQYZ+O/pmyJyP1i8E/mKhoKdetwiNlfjZ48Q83jt8=;
	b=vrL75vNTgseMCdhT+f4tMXL0TWfPxhHhh/YNt1x/1494xp6bBvJRFkh/cg4OgpCSXP5f
	 pFHvrvF2Kc0yFU4HLzWJd22imWZxAEqVlMExnKORN1D2vadtybiNZjH/UXfeh/K1Gk5xX
	 NLwb+G3qBpJRJFoQjIWWWPaK3Au6a3taFbnERxh96gNKU09l3+0jCwllqbZlxZfVPHsgr
	 OsAlRQpKJNFBqDA5z9z9Q0fwdNc41WUbRjed8LVlgLbtKQNx58nYU385kyNjIgudSuGpE
	 yzLD/9jSuuRtmo3se6HMwIzZlt6AHf6Gwdu0H06hsgi3ivJhmmEtti9zrcpFGAPKGCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OK/HHzE3";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A570F606A333
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 05:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A570F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OK/HHzE3
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2715837c88.0
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 21:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832743; x=1798437543; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6aeQYZ+O/pmyJyP1i8E/mKhoKdetwiNlfjZ48Q83jt8=;
        b=OK/HHzE3Fhuy2M7+sUK6buRK2InAI0ujeprNA01dFXvuL5ygN5KR/BgfvenT8XhiWb
         3Fpty2zUmzLnRSBEGbrWGcwiDt7JTZ+6t6nZdQ+z1Q6sl9x7L+7UkZ+M6wWxsvyjVD4w
         8IIVGwAuKN7HW3P/j7Ox39JhEXQO9MCrfmFsVORnt2PH4OgcKedVTWYRYln4nvyzQWxn
         Sk+pMOAQ+NhHgll1zUHrXiiW2lZGq0wfc3+sygiSomGBllPFY0eZZUzKwGQvEoghG8LK
         GAa7tKq9jP1ABR0ze6XPSR3NhwHRvkQa33APH2uTzpBQYrRxn5A4l0ECk++a0aqBUmxZ
         uytw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832743; x=1798437543;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6aeQYZ+O/pmyJyP1i8E/mKhoKdetwiNlfjZ48Q83jt8=;
        b=GzGaWW5SWeDEvLejQJAKff4HBAY8dkClhSckJCaiJKTVcAVBHgKai1xEY211bALLKf
         JNHoGl2jqhgNqK25gNXlu8UtOLpNkAYCgmRjGcSqDTlx430oXSmVDcbdNQm/zcAHHMJU
         5Z+UNSuXTkZ/EZbpfTkWcIMD0thq8ylFYPJzdTAKm5S50800OpzxB3VOUamiH9XDsGxo
         cy/h651i/xBVxsrpyWFG2WvhqSDVIrZiWYnch9J3iQpnjOez+wmaLAqvKTDPr6Gu9m4E
         IcCC6wqH9op6UUdkkbMrHUaUB1qEmuIwqb0UKs4YGnqXoLFKL9RvQoQ4sv8ZvearI7XC
         BLRw==
X-Forwarded-Encrypted: i=1; AL+hErF6I64m4NBEwIEVDxGVRwShP5kIrcbyNsoT38MkfVawdJC8QhXGiXIcVL9SqFaiG9mlRczwMivXWkjn@vger.kernel.org
X-Gm-Message-State: AB4q+uGsolrJMiQPdb6Mgp63b2A4VIqa3LXqyW4jBqg1smf67cqkkiec
	bbtwuA/mTs6VPj8Yrvb9w5qKq4vsaA16dxrUD1SwDxBHYDlikBxIi863
X-Gm-Gg: AZFdTZccMPf5QItGkPQd9SZFa7MyAybowUpju6sqSHwZnI+qt5GaPw9j22xizm5+o+R
	APwc4Nbn8KicHHRrnrTpO6Hj6Uq1hHGOejPQck22tlLMebgH709Ebo8a3CzuXMRV1VCL0OeeIaw
	TV9fd3wza/6j++k2rbV3CKZSPtSjKZGscQOa1Vnyijl1JZM4ECsLouIzpeoQwPfOBw6bwPbhESY
	/o9E4Miaj1BgJFRStH+h2lnNySoaU3KGRB1fdsjMhXRUGyWxe3s2fJ4E+6rCl8pk9ME+it31UZx
	uXbGUKEjZh+n8DCanFIoSqPJKkKA/I2XFDOtdFNjYj3yaeh32Wy3KZZU2z5dbJmEqdIsiTHYcDq
	HOxmCiqTobb/NL2V7IJnn9QnBpJJZyLQYJgruHV9vl28Lc6S4FIBeO7ay/jBhL6V61Xmya4ojyy
	/Za9kMfOeX+JJN+KQjefmSB4LCVmhTZzRJHFZx/2IboZkQgQ7PbMzS2Sw2gHnxm9WNHbh0zKj7k
	qh4BAw3NFGNCx9z6Z45NUZ67C5SVQNhnbW5Zp4MoCpOGrcsB54xFJs5aP+Sh5/lZw7OPYcSi4pD
	guWg+UTvMiHE1t//98IKTk2ARb0/6X84t7hfKevyQ/jJvFz6wEO9MKPWKOi74JJTcO6lqUBQ524
	vQH7O5uPMZV5+52Pw0tE1S1SziAdwQFknyFyJ
X-Received: by 2002:a05:701a:6999:20b0:1c4:eeca:e052 with SMTP id a92af1059eb24-1c4eecae12bmr2449955c88.8.1797832742674;
        Sun, 20 Dec 2026 21:59:02 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm20814952c88.3.2026.12.20.21.59.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:59:02 -0800 (PST)
Date: Sun, 20 Dec 2026 21:59:01 -0800
Message-ID: <dd4b40fd5c64af616ae3fa6a70a71e71@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Pufan Jin <cyan2254650260@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/9] software node: return stored argument count when nargs is 0
In-Reply-To: <20261220101410.70485-2-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-2-cyan2254650260@gmail.com>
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

On Sun, Dec 20, 2026 at 06:14:02PM +0800, Pufan Jin wrote:
> struct software_node_ref_args stores the argument count in ref->nargs,
> but software_node_get_reference_args() ignores ref->nargs and always
> uses the caller-supplied nargs when nargs_prop is NULL.
>
> This prevents callers such as gpiolib-swnode from distinguishing
> references with different argument counts, such as 2-cell (offset,
> flags) and 3-cell (bank, offset, flags) GPIO references, without
> querying a provider property like "#gpio-cells".
>
> When nargs_prop is NULL and nargs is 0, use ref->nargs in
> software_node_get_reference_args(). Existing callers passing a non-zero
> nargs or referencing zero-argument entries keep their current behavior.
> Add a KUnit check in property-entry-test.c.
>
> Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
...
> diff --git a/drivers/base/swnode.c b/drivers/base/swnode.c
> index cf495e67f0..99281e2d34 100644
> --- a/drivers/base/swnode.c
> +++ b/drivers/base/swnode.c
> @@ -571,6 +571,8 @@ software_node_get_reference_args(const struct fwnode_handle *fwnode,
>  			return error;
>  
>  		nargs = nargs_prop_val;
> +	} else if (!nargs) {
> +		nargs = ref->nargs;
>  	}
>  
>  	if (nargs > NR_FWNODE_REFERENCE_ARGS)

I agree with the bot here. Overloading nargs == 0 makes
fwnode_property_get_reference_args() behave differently for software
nodes than for OF and ACPI, which return 0 arguments. It also forces
patch 4 to call fwnode_call_int_op() directly instead of using a public
helper.

I think it would be cleaner to export a dedicated
software_node_get_reference_args() helper that uses ref->nargs directly
without falling back to fwnode->secondary, leaving
fwnode_property_get_reference_args() alone.

Thanks.

-- 
Dmitry
