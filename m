Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750328;
	b=4+Z8V5RQ8x8PaUDSLtiqTcmcSaRNGMm/sGW2HanGcMmS5KUv7GKINrWDS76lcYwHRzeB
	 /7v4IMmJM8AQsQ3ERDohZkBHGTVooa8iyA82otu3RjJeAQDe2+SGZVdQJrxCPQkvLdyxD
	 YzBQQinQhMSbpgSd2MZvAOktVn7LBxL1YLbxBQfxkADeileCLBruym7h1f2S8dAP3O/m1
	 c+43oA32YuW6x2PQ4Ty3Ut3XDc1sXl1EERy4ATGrQMT7Fsih1x6YNMKv6onFzESeJjtpO
	 hN3NwqznhqIwkTQkxvpyJI7VAvHiwlE79j4VeLtDsk3BbKtfpLyhhwUGzHd/btO/WgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=Y0hXyO4RxSoirISW/8gaPH+ov+/3zg8kZuH2lz3MLJQ=;
	b=1CoMEN9jWvDjcnf5Kmh47M80M9hpov6CLKUCdLMVZ+h2DNEjYCWnO6G8AM9e5QG1mqJf
	 d/79Mm2ZnMHuG5BnIpwLeCFsLxd1bp/1U+ex49p3epbKBxqL52d22vL1RhHTDfTHigXM2
	 CEraTVL5n5DzT8Fc2rSFBW1IHdnagecbqPO7yTUDfML/sMK63gu+eUbZ1QO2MHXsog3sA
	 diQpNLWVHLstoh/hwS1ggPiv3ZKBZKkKfKprmaUMlZJcEDiioGe+qkNbHVOrMw4Mrowb7
	 sQkvvRTRIaX9JXoV/rIiQRHttI7p5VFzkAr+cQpQ9pXYVyDsEWZRyrBw2brkADv8EUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KpqmfiWw;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DCC606A32F
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 17:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91DCC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KpqmfiWw
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so295294eec.1
        for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 09:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796750328; x=1797355128; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y0hXyO4RxSoirISW/8gaPH+ov+/3zg8kZuH2lz3MLJQ=;
        b=KpqmfiWw2+Q7cQBKI0ACQiWLtGSQ/YDFq5WiGsdLzChOPqDtggJOlbvb2WJyBxZ4rJ
         uTne1c+Cz1cnIX5T5Uj7Qswo6MmrMlCzzmfwrW+nu2pna+7FbLNZaiBmZlbQWc0xOSfe
         hyyfoo7Lc4TYF/Uz0sOqrG68Ww03CNxqIRj8K9/tSpIKy3v2PIPp3ot1AuwjgWtnOxWz
         dsKPnHo2kQ8RVkdzs5KutgT5ZujE+DBL8EE8DjYmKeyepW2ixDJft0e6Of8DYbWkg6HU
         Dli/x2dkNBKy1cwfIcryaQyJ8fKSDcJBdQxsfyaPhfD6YMQPqBmN2LZrSfELUH3aQUfD
         DSoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750328; x=1797355128;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y0hXyO4RxSoirISW/8gaPH+ov+/3zg8kZuH2lz3MLJQ=;
        b=2AD4lVzvc9ttR9CJFgo/eFLmy8eZiUloxJLpu5+92bDS0qL0PHKRnTfsRQvAmht0QX
         +6ZNQz0sBrKme77bRHjyRfjiZA0x+7XWU084C9asz5OZ8ZA6Um+d43ygzkg2gJe9cSxU
         4F71RaXkcIHeh1/3yBJUR2sytqk5muR01KCItfajPn4mtboV9onuZH50saSI/SDTWK14
         h+boG5OJ/ko2gYmjIFIVUxQF1Pm6sdtn5VGR621hQjBWQ6Us4MKcmGjfR/vuFX/5N8FW
         aSmEDH6W3v3k6qJIE080kFmuD10rg2WSMNkxISpaixtXLwu7oqIc6CEUkVvQMWgwYL3g
         cBmQ==
X-Forwarded-Encrypted: i=1; AL+hErHZOJv7yOpSnab1bgUJlYmDjjtu5HooeXieVvCpI+Bwdi3sguMSeobfdI6dBR1/fi5m95q1jIQxOybm@vger.kernel.org
X-Gm-Message-State: AB4q+uHmSHoD0xB7EdT/sjjVWGmoCnLYCPqe8WrA4tUfrGIZjVOyBAnI
	PFrdKNDmnELJnzKHLKavwmsUx9vvxZciBFVW6tv8OEOh6Xwk7hhue+qa
X-Gm-Gg: AZFdTZdgAsHT5afRgVNWoA788X92wn/6DBiB3qhFW41GMQWNb+p0AmRkK08HprPPKjH
	lN9Tl1AdcypDvn1nefaalFbv7J7DIfTkKX5H0joaoypd0Vx7cq1GxFZQkqgLeP+zz3EvHZkcDQk
	PYasYDSvPCB9Krb0CLJLFG5D+/DRMk0n/ViiHsJbwpIJGlcqgONEjJdHCJhvrFrwgwpH6+ivmgP
	qk69oARclm2j9Fc8AqGD4EWTJ5zLu/UswGQSQxmRPzHzd9zUPhj5oBhCVAQDw7FEjr1Hizo/g4G
	esbD9XWCar9vZe4qlBG1NllzFfbmIngnjzIxsug3hi9MXZxJVD7dqPYfc5Wg8PWPQ3JURnUNpno
	drwfAqU64qSvzRpqbSWjgxC3KHPoYsmSdDXla3gzHLHz+SIBQqgFb6UL6U8Lzy/gWdeU+V//uWs
	sQeHErL4As0w2t/XRtqqYKZ4Bhaohus4wlT60w5bZrBpp3XLgjFbRXQifkfDtIIXAhAcf3ailKE
	mcvgP8xS7a6f5kCwRr0g8VLsKjDXYM8azAaQv/2zD6xf7sWVMfB608wNaEMgpE1qSpH9eCZ10q2
	Bdtuz4WKIeCDgcLOsEt+3kI2tc41lgDqXAdvYK5HsYc1N2Ho47GksWcQiWcrZav13rQbXg==
X-Received: by 2002:a05:693c:40d9:b0:387:4867:8052 with SMTP id 5a478bee46e88-389bc104d05mr251127eec.0.1796750327676;
        Tue, 08 Dec 2026 09:18:47 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1c78:e592:4d79:e43d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm58373961eec.11.2026.12.08.09.18.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:18:47 -0800 (PST)
Date: Tue, 08 Dec 2026 09:18:46 -0800
Message-ID: <064ce56003fd08a2e4c8b5bb3326c001@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	patches@opensource.cirrus.com,
	linux-gpio@vger.kernel.org,
	chrome-platform@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/6] gpio: fix firmware node reference count underflows
In-Reply-To: <fr7g3fq5k32ihedzaalm64swytomkn2to25n3fvmnbqh2txou6@zv32bma5dr4f>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com> <axFcB-FEomsVgqOe@ashevche-desk.local> <76b37401fb46d112333b5490740b6dd1@gmail.com> <fr7g3fq5k32ihedzaalm64swytomkn2to25n3fvmnbqh2txou6@zv32bma5dr4f>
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

Hi Bartosz,

On Tue, Dec 08, 2026 at 03:43:27PM +0100, Bartosz Golaszewski wrote:
> On Thu, Dec 03, 2026 at 11:58:10AM -0800, Dmitry Torokhov wrote:
...
> > I'll leave the decision on combining them to Bart.
> >
>
> We can keep them split. Do you want to address Andy's comments in
> another revision? I'm fine taking this series as is.

Please go ahead and take it as is. The only code comment was a line-wrap
nit in patch 6/6, which does not seem worth a respin.

Thanks.

-- 
Dmitry
