Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452778;
	b=sEtR/ZeuYVRf0VmclhQX575NcZlPxR1+VAxbaaUmQ8q5g64MTR9dvrQk1Mbztfqsjxbt
	 gRadH4Bli2NwkaCrmLyQ2x4QXFlG+NWkVjC6xlsTaUtAS8PPvAfVUdhnBSIPjc6qfhlKo
	 qwoN+r52INKYE0PMb/dNI3IfFSm8WEkSxyhIZmqV8uxHVO4/n+FDGflJOwwwgZdswsGa6
	 U1QortOQDe4NlBa9Huo8mT1oy5gMVyo+JKwZxLiB8UeJ3FaoL35m52JU6p7rFwiM7yBND
	 0xhkWJS7e8POw36Z1aoTI0XTydTjxGRnJ7rb2qLLxWON8ZB7g9qDBU2v8r9kXo5lQyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DSC2/Yyjvt9z0UeR+a91rwEBi0PdEvA/NGwaZ3A6d5U=;
	b=T4eJNt66pKlZW1tScWaet7m5/f6AJMeMGSgpQlczNTIgefJhbJjNhYEIJ0wv05aKgHLV
	 SwJ0oea+nXK2K2Wdw9iW0BBccqdlVvpouewa+E9vs75DvfdD7hU0fNkFFGGfzBApqb4gQ
	 r/A3tX4iyW159e8QgDeG6le6CkxGl7sNBpsgMDEgEnZhsQdYa+LdWHPr2ysqaubanzCRZ
	 Pca/fjCshVkJz9gddHAiC+eDNdBiBx8MVGLeMCe58KRPqoa7i6fhwy8H02iv+f2vv/jDI
	 6Ck8K9ggEKVOc1lBFgsDjeqqNlGAf9fJlLPQjlqi4nXEmpX7umjtpdbKHRVqI+/Xzgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lrLM8ybO;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1575D60A2600
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 06:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1575D60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lrLM8ybO
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf36e63so2354218eec.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 22:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452776; x=1797057576; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DSC2/Yyjvt9z0UeR+a91rwEBi0PdEvA/NGwaZ3A6d5U=;
        b=lrLM8ybOsjv0oQSHx0pfC3N7DlhTH7T4rvEORKO+1d3o+3KD+g990czoeSQSrgV6UZ
         yOS76EcoeT/RfZeCpD7AdUQP3rKY57ZHp9kflNyd6f/OLmMUMRO4czPgjkiBv0L11wSo
         elLAewYDBnlG3plyXRjtp2JlAtxc/ZJIEDSeJAjgzZLkdGCS1Wa2MpZEibweKPlIusq7
         sV+R9l99JzyWi3B1dPZMKgG9wzetLWPIBSfxJnghZPvsGk5d92XqNCE0UCOqziPa4hgT
         hDsHqAbs5EZyOhuQwSoMGfqwdd4K5BHYoKV70fKGUCRYotDxd84Di1VlwSC+zizVsxbE
         qyxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452776; x=1797057576;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DSC2/Yyjvt9z0UeR+a91rwEBi0PdEvA/NGwaZ3A6d5U=;
        b=1zqp1CsM50mUPx1EGNZpHtbi68C6szRPg7HosJqP/XzKYxTBYo1R0B2Pl6ly/TJrod
         hahoPb0Sbg8/YNPW9UTkQ9X1coyS1Z3/cNCzNg/PzFx7euMWB5/bcKNvbAVKnWjXl3iT
         0gc4ka2Y8YPY3Fner6BSoK3Q09Jyth7yBsW8sEcPK9HfkrLfARPv5osPNtwWtZMPoUVN
         jzo2W4+C9ipCbu87d+iI8ugaHUraRM8cSDx3+OsaHBkkTQRAs5iAu5tFVU1YR2t8A42Q
         zmoyi6pmeO20VXoM7v+sjLZaNk6kcn3k7/o1+j1PDnSZ+fWbhIsYFDTHvnR2TbvWUldF
         KBog==
X-Forwarded-Encrypted: i=1; AL+hErHLTM4NDr4jFShsbylkbOKeaeCHiwJ32gN5h3ZqKClgWMEsS1Rb98YwI1OH+STLA3yDX5Qtn3wJ5Pp4@vger.kernel.org
X-Gm-Message-State: AB4q+uEGLjjo1Sg9b0DST5UnfkDGycqvffFUy6xePo2mEe6SNqV4OT04
	KFGCCNQOZ2Fi/cRtqI8tstEhD4xBLNTfZaMtcfCElqS7Xm5Z28i/1tb/
X-Gm-Gg: AZFdTZe31gKMyTctJhjyo9LrY+AlUAekzB3klSu/HQdsQBtz782yGEMRC4JIcfB4pQq
	80ntDXdkzDF+7EiWk2eO1ebSwaPfizOjnzlKGEsQ0pAK1/qXhgPWm9qw0YoiM2TD8xhjWlJzuCQ
	Sojhf/ph50vLCPG5I/1jNa9+6IkBljS1hvEDMVocQP4flg978+o/rJSHhQ5tYXyKWstk25XRBDi
	iLmZ7t/Sa+c7jAfdMn6YdMuMu3X+bTX41OJIHOmEMycWeqe3Q6Zl4V2RGteI7syRRgq6J76JAKz
	p74p5hZwobq0dRJaAhWhZg07062LPgXiSwfKA4CSeG6ZvcZ9siJpuh7NgdWpajmNMaIB7FXz+Lm
	VOy8n7U/9X5+vCfpeVXv+Mai/KGcmMXS3vRdGd8/4z6Zuac9J6y7GTYL3k2CM2keX+5lI/69J9j
	Fd6lhwVqvo/3LS4eqhGgOBtkIn9gdSM2N6LzoGfGX9kZMS1+uMkSIbjoThEe43yHxQxOdoHXhD8
	bjNxQg4gpGY+AVL/wQWz3DD1NvnVyL7xo+LICv7y/rk+niFi6l6E5PgxQFwi8E6e4Kt1cvwm5kA
	6ZWMPTcAF/uBzQbjrZYk+HiLsSH5v+er0pMDbaD9PzEUg9MI/zXQ21ADz+NpCLJQhIxb6YcAuvc
	+ucWJRRTsLSBOkPFJvg==
X-Received: by 2002:a05:693c:4150:20b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-38752199c53mr4625160eec.34.1796452776219;
        Fri, 04 Dec 2026 22:39:36 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:35 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:40 -0800
Subject: [PATCH 12/12] pinctrl: ep93xx: Pass parent fwnode via pinctrl_desc
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-pinctrl-fwnode-fix-v1-12-8589cbd35fb2@gmail.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
To: Support Opensource <support.opensource@diasemi.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
 Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Christophe Leroy <chleroy@kernel.org>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
 Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

ep93xx_pmx_probe() calls device_set_node() to copy the parent device's
firmware node onto the auxiliary device so
get_pinctrl_dev_from_fwnode() can match it.

Drop device_set_node() and supply the parent device's firmware node
directly via pinctrl_desc.fwnode instead of mutating the registered
auxiliary device during probe.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-ep93xx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-ep93xx.c b/drivers/pinctrl/pinctrl-ep93xx.c
index b357aa2c138e..d21ae47bc857 100644
--- a/drivers/pinctrl/pinctrl-ep93xx.c
+++ b/drivers/pinctrl/pinctrl-ep93xx.c
@@ -1401,8 +1401,8 @@ static int ep93xx_pmx_probe(struct auxiliary_device *adev,
 		return dev_err_probe(dev, -EINVAL, "unknown pin control model: %u\n", pmx->model);
 	}
 
-	/* using parent of_node to match in get_pinctrl_dev_from_of_node() */
-	device_set_node(dev, dev_fwnode(adev->dev.parent));
+	/* Use parent fwnode to match in get_pinctrl_dev_from_fwnode() */
+	ep93xx_pmx_desc.fwnode = dev_fwnode(dev->parent);
 	pmx->pctl = devm_pinctrl_register(dev, &ep93xx_pmx_desc, pmx);
 	if (IS_ERR(pmx->pctl))
 		return dev_err_probe(dev, PTR_ERR(pmx->pctl), "could not register pinmux driver\n");

-- 
2.56.1.987.g2ec0ab4260-goog

