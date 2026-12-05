Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452766;
	b=RkYgGvGG5kA/S5W11TMQCW2vtqm+TmSDE8gjreCw/U9zs3hFsYWJrN2eSMXAySG6QQ62
	 Lg1Znbih8gtdaV14V0bo8XsplRag/f0Y32x5SpRmSKiOQaIgadU2wCrJZbcEX2zYLmVz6
	 Mcr9vdfASVgZEpypdwVPYGa8sM9S0ZxdUXatwD4MHt5tG2GjDdsAjKwrWnQ2i1rZb59Wt
	 DdFfu6xvD3kM1VTe0477y1nQM10luvw0fyq8w86gXGGyDA/CuMVO7f7B1EPKTqQyIEt4f
	 heJh7uxrtVTl2Ey1EXa7yuRgNTz8lhAuqQfDK8sOqcOD28QTKFnpTFO9ZttLI3xRh/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FgwEI34YtVKm6XF+tnDCdIW3aOv8spS8kUfjMDgKKX0=;
	b=ubOGgs3b3XWacWlANmMKFGBoLY3qlB8agXSQ5YOWm6VIot1Csee9+s8A+3DD17Lgdswv
	 ZxY+SJQQXLXYK/0EmlCr24snFo7PywIO48IQHaFr5fUdLcSpqnL7f9jjM5OQGrtjBkiq1
	 uGRRbhWUmXKi3o16pnpzW9b3RUrwHo28qTwHrulI1w6XFqbyX1WgKbOgrqceIporDSPHC
	 m4ArkTAODIMpBdnGDYrdA3IxI4HXFaNWnwFu4DgSU/wOeuRTsEe3cjLgOebn0OJ25nCWb
	 eg57HvZpWBQJx/MMkAAL+ivZ+lDTvQVj5IUqCj7a6qv6iv6q5jRLIh6o0HyJXgN/Smw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1CXaQJL;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35A9606A330
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 06:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C35A9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1CXaQJL
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3866a784546so2341823eec.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 22:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452765; x=1797057565; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FgwEI34YtVKm6XF+tnDCdIW3aOv8spS8kUfjMDgKKX0=;
        b=i1CXaQJLfYcvaOLD4R7YpQiAC543Ctwj6PuAGHMBXW2yYGFgo/QJcGl6UDgevjcpYW
         VhtZ2tpO+fvE4XHhlLbFEru2BhYUqtTZEvzVx6YrwY9pF5Ar4cQGPscoLSY8o5iLMwUq
         nrGNhNXy4xam658O/jRaFKL8P2JOLhB4XeQN95h35kSYltcFmwxJ8GSNODLqlkxY6d7r
         VfrZfnwwmQzypqn9cSLxAZ9JXZgOAft5Wqw3M2rkzgh9MmE9QwlOqFZvj9Z4Ac4lNIIC
         fZzm3uGi37jReMi+mLAMAd/DUO4U7h5jbyJij/zlxpvpqFz6aUGtJxMxGcU3Wr0xNOqe
         u4Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452765; x=1797057565;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FgwEI34YtVKm6XF+tnDCdIW3aOv8spS8kUfjMDgKKX0=;
        b=UQuhezDKSoARp0cSReffo1qLY95+mJ/DsUU/2sQFGGaeJW9Ib4XJjLBbse8TnpJgsy
         2Oq+pVdHUXAIDx6kpqtdtG+4n83aeT6UQJpNgGO73F95YjQcZBvlNdAVjUHJ7DkMKTqj
         moGtkRJ8kZB1TGLI1Co+XGj5zv8x6gBQ0KZvtcZ2M69AtuwOPS+Lz6myS70oN42/Nug9
         UL1jlgd5mIOm3Wlenyr5WlgBPetiKWpT3Yk1zrTH1KXXgB5F9lwyAh9UbR5TRDlVK7rA
         oQK7TxJ5seitIyz1rtV8eVAPU4D9i0ZsYKbB+eASgpFtfPR/4cVgLsUzXC7R8DcCH/rR
         PUwA==
X-Forwarded-Encrypted: i=1; AL+hErFAihsJZzdv8Lv5T89GGGQhLbsRFg8T/K67MySwWlo7oadttWI6WU6XMta8mT6PUIWahg8lnZTYaijm@vger.kernel.org
X-Gm-Message-State: AB4q+uE1hNmCn3GgqpEwWZJstl9RwwVCgFnVev9vYZSrVileE6gyW99M
	hlM0Wn0xnl+kXwhDKVLqrWvzRErSu3OPZ+okQMYn2NkY77BORImOo82O
X-Gm-Gg: AZFdTZfdTV9K/e3i8qP2e4Aes/2BRqHfUOaSIGsf2NtEX8mCPktTmdjON/vCifL4Ox7
	K6zCgiCWMsIHZwpnf42XaCtacasRrLTtQXZRaMRyy3J3KedrS5ktV/ssIAhDny3k4V20pYCOvga
	KOVZmaGxTNmNG0KIxeOaEtq1CpwLQui/qQFB8T5E581K4XQYcza6XboWh2GEVRNO8r0/8sKbDWy
	00qHaUb8ZdKOjzr24LZKXieJ3Z5xiYdEHNLZ6PEcCgKm28AgGqrzPbjhhnbaSy1ovdQz7QzRfYZ
	exu+AZIu/ZXqXwjUl9/YGX6pXgcdXHwpui4nUPflJ5qFRWg9lqRlEVeCrqWtB4vQUBIf4D1kwcf
	UpJQj5V7PDyFKzz93nEolS5xmY29VqgSBOdJUNwyMx7Zury9RN44gC63KMuPAkAe6mYmEH7xeRR
	l9Kq97BRbCX2gHrJr63dQYyLfQGXy9jXdjRqL53g2VOlY2vq5Q5wdn4Xlk98EGo/V7r7u1K26UZ
	IvgCddiC1KuIuxsfiJrqWxOaBsFLV4HYzOWWj2R0qRJf6wjrlEnD64R2Hf/l5g14negejY6nk7L
	Mvcn8DAdghtL2nuhN+0eGJzYUktdWQxc+aTb2ilqbGRdC6qrgPVyOs18MTl3fy2uTfRo1DYYbyj
	g+G26B9dwRjlWUjNuVQ==
X-Received: by 2002:a05:7300:df04:b0:386:b070:6f1c with SMTP id 5a478bee46e88-387521080eemr6203593eec.21.1796452764884;
        Fri, 04 Dec 2026 22:39:24 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:24 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:33 -0800
Subject: [PATCH 05/12] pinctrl: as3722: Fix firmware node reference count
 underflow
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-5-8589cbd35fb2@gmail.com>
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

as3722_pinctrl_probe() attaches the parent MFD device's firmware node
to the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via pinctrl_desc.fwnode and gpio_chip.fwnode instead of
mutating the registered platform device during probe.

Fixes: c8ce87820607 ("pincntrl: add support for ams AS3722 pin control driver")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-as3722.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-as3722.c b/drivers/pinctrl/pinctrl-as3722.c
index 08d1b55b014b..470d55b86072 100644
--- a/drivers/pinctrl/pinctrl-as3722.c
+++ b/drivers/pinctrl/pinctrl-as3722.c
@@ -542,8 +542,6 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 	struct as3722_pctrl_info *as_pci;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	as_pci = devm_kzalloc_obj(&pdev->dev, *as_pci);
 	if (!as_pci)
 		return -ENOMEM;
@@ -558,6 +556,7 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 	as_pci->pin_groups = as3722_pingroups;
 	as_pci->num_pin_groups = ARRAY_SIZE(as3722_pingroups);
 	as3722_pinctrl_desc.name = dev_name(&pdev->dev);
+	as3722_pinctrl_desc.fwnode = dev_fwnode(pdev->dev.parent);
 	as_pci->pctl = devm_pinctrl_register(&pdev->dev, &as3722_pinctrl_desc,
 					     as_pci);
 	if (IS_ERR(as_pci->pctl)) {
@@ -567,6 +566,7 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 
 	as_pci->gpio_chip = as3722_gpio_chip;
 	as_pci->gpio_chip.parent = &pdev->dev;
+	as_pci->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	ret = devm_gpiochip_add_data(&pdev->dev, &as_pci->gpio_chip, as_pci);
 	if (ret < 0) {
 		dev_err(&pdev->dev, "Couldn't register gpiochip, %d\n", ret);

-- 
2.56.1.987.g2ec0ab4260-goog

