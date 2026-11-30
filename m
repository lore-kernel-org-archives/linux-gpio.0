Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028177;
	b=RLCv0A2tywVZw8MEjctERrmqSq6DE4AbC3DagfKTaFfAHfAQaZ/yqKSzmQa/sQRJbiY5
	 yzFjajwSfQMWddsFIAL6STdGsMx4g9ncIw8Z66WGVlDZHl25GxMrENuJt9kU6LfCudvw8
	 EKTMu5Qpf8RjteNasLo+b7xvsxAHBgJdElzFf+khayesEZzM+noGxjcoNfSQQT0TY1XGn
	 IUjIhOOPHZx5Jp/Wo0A2iGR18wWnvFO2xHL/t+bVeRjWc/KSmEXnbQECfKKqIBvguV18R
	 Gan7AEX36IvPgwqz/un5AL/rgPjflL4xzZVM8Zn+GDY25PQBwicUVS9wO29mtjI2/5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LSG9m7UqknGfnbjcl8XfP5wXFcLWQlRzpWMcPTwv6zc=;
	b=p5ACL4oQHCYL+ISuwPniJTn74yJpYxoLmhuv7Cq20BrmVvkjnBvnCidJMBTA6rRrIlZX
	 5iMMGrIAymiFrdbmDfp0r5UXOrMOS7QlKyaKtUuYc5GApyr+Yizur9IWgyF+yzv7jSPxp
	 uNvRfX+ZDiGLnrpCSSf+o8DH8borYWToT0xdYZR4VXHpkx2vSPmEzTQ99lvwNHguxU14+
	 DCHmpnVEw3rk9J12847uOLf1Qj1zHn+QEc3EtGKhW21tW2dX+5f4qJSNgnhq7lA7+eePp
	 eJJTA3T3L7H7nbSrqd5gO3fP9OQ9IGpnSNO0k1ttU0NB+Xi1nXKjnc9fduv/3H59mXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B5eXNF3C;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20F0606A684
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 08:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E20F0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B5eXNF3C
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so15052429eec.1
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 00:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796028167; x=1796632967; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LSG9m7UqknGfnbjcl8XfP5wXFcLWQlRzpWMcPTwv6zc=;
        b=B5eXNF3CapPVStZSx7TKfTTLhCiMnZF6EILDsE5DTP8nd4MQQBJQ66Kz7Tk+CvSg06
         ZLVKnQadV7ijoJ3wsTBBD9nqSN7AtZKUyP0oGPogxEKqEr9HGBGegOA++zCjuGKsIgDI
         Yb1s81hW5RlEQl37w4DXHLfMMgtJQzavKxGqQGLMjOcQQGKMtra3shUwULEvVwEycmyd
         WdxZ82FY2RhgJ5CTfQcgdkzZqUKY7TKzt1K4JpwiIS9rlawL8Vs/QoEbhfMjuIMspcj5
         h5zeDDqcC7HNm/pE1moC3LmSxFnRKpeYyi4unmOAtSctR+dmIZJpoFcNx1XRlDxzOheY
         W1fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028167; x=1796632967;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LSG9m7UqknGfnbjcl8XfP5wXFcLWQlRzpWMcPTwv6zc=;
        b=bdXfst+1kF1kJ2a8Dq3EqY3/6O+BMTRvN2hlIRRr2OM+awUAfGM2baMFK+Lm/bD3W0
         yOTppSfCHzwtXaIFtEnuPnAXekc8EW5KafVmwvvwXfn0nZKd5ip5kflHmUAwXZ7Mn8Lr
         1nMj4KW12XV6vkzpN+cVfwRxzthntbyfpT69EstMQN+FV1S7i1LvfGRgiQf3uKms6w+S
         a1ooLqSgUTkSWCSsiC1a1+mSsqjYyLaClRVGepujXbkpR7IMG6uUIldk277Znz5HDLRu
         ISVCEnIzX6f3w38mGY6E23xDC5TnHb+tg1UOqQJMIxz2S5+G7pW1vzCUyotDTGGYiTGT
         aJIA==
X-Forwarded-Encrypted: i=1; AL+hErGQNrhTTO6Hf0YWsX2WGtk+30OkxDcjV/wbTgUDgCuQZkqmcxvhcDAVU56drmi7FjC1Pa50sluOzcwn@vger.kernel.org
X-Gm-Message-State: APuU4Z+JpsZOX7WB0PQpe4Q3Z9wEurnI/u2xJjwHsj+ULcom/Ir6Kf44
	J4G0zxUYtCR3p0/vAK8sHyK/kidvaAR2UD+hiCQR69jhgK6L2ZvArrn0VAtszBsuIA6zivWV7bH
	fOipg
X-Gm-Gg: AZFdTZeE59tP2HUL5dRWiUO0iZPxg2KECFJhRZNMfdXopzFjbDkfJQjF/nX/a99JxqS
	eFOrqoUgsXalbNfclXNvCgmXgBgwqu8bQEOn+oYreUXx4n0XMVSseCnkJ4oE73IwZLu/FHjjsVb
	lKwjBKjsEJLet5cG7lSdtyR45thUKqEENek55IffzVU3WTclf2ydN8o/2qtkWSnkRpJqzYgFZsH
	mfZKoBARnZqb3CW3p1fjBrjXTSehZL/MgQOUhOMNe4IU5E3Uls0jRs6+gchXHgpBPnjAFXNnNaI
	joeetf078kmPQrV3g7vLLbkCAdD3n9YYyFNVYejOYCi4Fu/cRwKsF73LrFHNOMmshJ1Fr+EHuSy
	oPxDz1VLMDNsf1IWLyiueePOSbwTfPdC4yEu3zT75MEaOfstHA+HRVksVncDyRogpibL3sv++7Z
	aWpGQDrfdb190yECg88tKYvMYCaFtnluqkVHgr93u/4G4X4WjuhAlzbZLRreG0/7fmK75rfsnsx
	y0xm8H+9FmhjQYZIOe1HeIQv1xqfuYzC/IlgHTZneVsqPR7BhuduSlGVf9sHlhgXf8JY62tVd9U
	LaBuzDQ72vaH92mVblq1Q8IYkOENF6SIPyY0BhE50RBjGLJ6SVY=
X-Received: by 2002:a05:7300:dd02:b0:386:9957:750e with SMTP id 5a478bee46e88-386995777d2mr27871011eec.27.1796028166760;
        Mon, 30 Nov 2026 00:42:46 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm13600990eec.22.2026.11.30.00.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:42:45 -0800 (PST)
Date: Mon, 30 Nov 2026 14:12:43 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vireshk@kernel.org, linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev,
	linux-gpio@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH] pinctrl: spear: plgpio: Unregister the GPIO chip on
 removal
Message-ID: <aw03A1WWQLtpFwuz@vireshk-B250M-D3H>
References: <20261128110232.875407-1-202300460064@mail.sdu.edu.cn>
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
In-Reply-To: <20261128110232.875407-1-202300460064@mail.sdu.edu.cn>

On 28-11-26, 19:02, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> Device removal frees the PLGPIO state while its embedded GPIO chip
> remains registered. Use managed registration so gpiolib drops the
> chip first.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 604bb7da7780 ("pinctrl: SPEAr: Add plgpio driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/pinctrl/spear/pinctrl-plgpio.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/pinctrl/spear/pinctrl-plgpio.c b/drivers/pinctrl/spear/pinctrl-plgpio.c
> index b5fc76e114be..b17df26c82b1 100644
> --- a/drivers/pinctrl/spear/pinctrl-plgpio.c
> +++ b/drivers/pinctrl/spear/pinctrl-plgpio.c
> @@ -612,7 +612,7 @@ static int plgpio_probe(struct platform_device *pdev)
>  		dev_info(&pdev->dev, "PLGPIO registering without IRQs\n");
>  	}
>  
> -	ret = gpiochip_add_data(&plgpio->chip, plgpio);
> +	ret = devm_gpiochip_add_data(&pdev->dev, &plgpio->chip, plgpio);
>  	if (ret) {
>  		dev_err(&pdev->dev, "unable to add gpio chip\n");
>  		goto unprepare_clk;

This driver doesn't have a remove path at all and can't be built as a module and
so didn't use the devm_ variant.

-- 
viresh
