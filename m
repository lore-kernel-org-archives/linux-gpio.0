Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834301;
	b=NJwjPzYvJ9rCEzXrGJ7bMkQ7PzU9jJEK5320b8xhz71yQBRje3AK1ieS4Y1d31c2bIIG
	 o90TxofgOi0jCgjulQKnJJM3/mbhj96xLyE8J5pUsseN1k5QJ8v2FXuqGE4fs/kw9eIIX
	 c8vVy+7YSCfpKVlHH++493h+qrdVIwfZT3mxYsTHWBkA4zOZ+E9swQ9Pjx/aECEeCozpQ
	 78rpK/n61ljD6yXt4jJ9Hu+IBJ531bFXQrEMO8F7U7WRgf3H5co0hI8tShcvsY1jZjUXa
	 TO55EkaBz7CmEWzPwzHWo+4GyrNRalj2bFngo3giptDm+E2Nv2zxJTsjp6tzoM8MDBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=taiuT4X8hY7dXVWN0oHHMGK/WoUJjl2S6cLGvz8yDa4=;
	b=NvGZzh7Q77bBHhoxZLdiPp3avn8MsNBs7sWcPruARXYfoQvfPTWTJc+KuYJZebyUD66e
	 mb9z7EgWfr+0EYFrdZl4eaH+xpD6cHY4MdOGzuevXGDLJFGiIfWac6c6/78RL10kuTiYI
	 B01guxyP9Diyr4xkzpY70gnAKNFW+Seyvh08WCxLI/k57kUMD1UNBP0FN5ukIp1aSg2Y7
	 kjAVrA4wZzQlyQZ0pYD1Dgoj+fgJZ3HObRoR2C49eIdqX2TMWW+dhNcj+HBsOtan/lUS/
	 5GfKreyfm7G49YEvIlCr4vykGs6uZxG/WXstMHTgHx/0JRMa4MeAM5dn28FufTtkH1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1UbAevY;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FEB606A334
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44FEB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1UbAevY
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso6657576c88.0
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834300; x=1798439100; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=taiuT4X8hY7dXVWN0oHHMGK/WoUJjl2S6cLGvz8yDa4=;
        b=Z1UbAevYjqdytohNTNG4tR5X/uyK+9X7IeVwMcXrKDMuIHm9Gy8PPN6hluSc7RD8bO
         xdtRNJxWFfNR34H6/mVYUP5+EaUtCDfXVCo2KeCBTiFfDGsVmDtYYGWj6FavaIdbVaDI
         WYAfVk1RHS1abNW40KbvMQx9BVHOh5a3iiqfp4eRg3gc/Q/EmeV2ACcPIV64kGvwTG2z
         oLHubaXvkDC2zsl5EC5EiHSw/PMSW9V0hH/ecwiTMkU3S3pGMQl9uEH/+gFf5q3CiGWd
         ePVVT/fayu7IsTOUfYadI0sHTUEAoMVVvP2r2D32OAlZs9ECkp2HmP03m9QFly7By9Kz
         zltg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834300; x=1798439100;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=taiuT4X8hY7dXVWN0oHHMGK/WoUJjl2S6cLGvz8yDa4=;
        b=pnZVXGTm2yCWbFi50UeeRffToZt7gOlKBoKgzDk/+q2xbsk6pWToQWEBKNVfZzZfdY
         vjO8QKXA4n4sdjizOg+o8uUiZmmVwf4PYuIEzkQ7RIRnc6rEkb/EsCgmR11/koI7kLKq
         PPPgN8ZMEr9WfPOCqMyQU0dWGF8POMM1zOqDgyvKL8Ot34NS+gS67A2Ed7QPEG2IOOJa
         lw8FpCbvf9cGFW3fcSJe2anSW8wo+Z64ORV6Wa7F3Sg9922ATaE0Y+a5hiHMDmx33h84
         vK3bTlKPyFsQBSyZpQDxjlpu6SarS8rIJEy0glutc3095np7W5AQ/nK6jLD32cm31msX
         N67g==
X-Forwarded-Encrypted: i=1; AL+hErHc1ylXTiI/Vp4GZ22zWLABAHlF/dqq2cgBkqO+6CCoafpkdgpDyGpt60h3WMr0iJsNVp2oef0ovTdQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHd1tb2zWWBEHwu/j64gmAkAd6Ux7s0qJaa0sZYix3vcdeMfshW
	HwgYk9XztrjuaDmTEpEY0ruyz3suj298MZ4uaCuqmxJbp7pi+1cJKhbF
X-Gm-Gg: AZFdTZcmg3mAkP645M04o/UFRvqnHxIlSSPNZhF+KuRSLygijWWOokoHjh+pSz4UbJ8
	PucLJHQBW/z3Mmz4+Ux3S0C8fmpIdV9E7TfEauvrwSrDHGGjuVdxLtTJgJVovoXwmRzmvEqzwqN
	zYzFZcwUsw4X3Ne1bsCPfliJK2sqSyu+B4TUH74LTH3JCN1Utpu4HT1MeOZn3V/ij6DhaA/t/jY
	LBI/TS0pwjGnnkOkSa/yIa0mYP9Wu6M6gCYAls+4SUuIl6Ytc5bESiBhVDCesLAGZQmvSnK5j5L
	zUSgLFAf+JK6SpDg0ac94giOu+WFM4noliNqy7LZZRIx/Hp2rMA4SuJUJO8DcQhvrVogSN0BS5c
	SUEpa3dAKDAVv8zUUySzt/7dfqLirLE1EW7x3H6PL0KDptFqPCwDxYO4KMoCnv5Mp37BuLUf6D3
	KTQrvyrlx3KrVSGVf9xDcmw68ePb5za+4cUauzLPtEwN5gLiomnLzqejmYnwAu4+ouhs+CS+BWR
	RiZOYFE/Yg0Nd5UyU3zsj3kv/TheGoxL3Q/CosdxQH86dqgB02vZBNoVtCI2qX5bhhqTsK2S+TN
	3OIj0YIRbi2NoY4HRN8WUx9FcVLl29Ria8sJrvcMYglu1eV9e+Hph+xTR7F7iKh++wD+1ivu1wA
	ttxgdEs0ongPI0haJ
X-Received: by 2002:a05:7022:1405:b0:1b6:b42:34eb with SMTP id a92af1059eb24-1c14f186b3fmr6911903c88.20.1797834299985;
        Sun, 20 Dec 2026 22:24:59 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm22316860c88.0.2026.12.20.22.24.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:24:59 -0800 (PST)
Date: Sun, 20 Dec 2026 22:24:59 -0800
Message-ID: <92ad2e1432ed562377e51ea76abefda3@gmail.com>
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
Subject: Re: [PATCH v4 0/9] gpiolib / reset: resolve GPIO references via gpiolib
In-Reply-To: <20261220101410.70485-1-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com>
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

Hi Pufan,

On Sun, Dec 20, 2026 at 06:14:01PM +0800, Pufan Jin wrote:
> This series moves fwnode GPIO reference parsing and translation for
> reset-gpios into gpiolib and adds explicit bank ID support for
> multi-bank controllers sharing a single firmware node:
...
> Changes since v3:
> - Rebased onto gpio/for-next (7744d7b5ca3e).
> - Replaced v3 Patch 2 with explicit bank ID support on gpio_chip and
>   gpio_device plus 3-cell software-node references as suggested by
>   Dmitry Torokhov (Patches 1 to 4).

Thanks for picking up the bank ID approach. I left some comments on the
individual patches.

FWIW, I also worked through the bank ID, software-node, and multi-bank
gpiolib-shared pieces locally while checking the corner cases. If you
and Bartosz would like to split that part out into a prep series so this
series can stay focused on gpio_device_find_by_reference() and
reset-gpio, or if you just want to see it for reference, I am happy to
post it.

Thanks.

-- 
Dmitry
