Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978407;
	b=11APXVfviabSiZhBC49gnMxFZCInyh1KJPVZ7QKEaGhKfRrA1K4px5wxdqoFnyMsWnrU
	 Wp1DlMUb1Wi+AyKJFHQOWA5SSjchweJuR7Wtc9/h7QhUtI0/oNl4NTGifWJ5o0zqMrMXz
	 WdwWpkTMjkr0sGhEIzrDdwOJ2dfZBz1bjC6hHUvLjN0JF2EgM2/QIUhxSr6pcpCr7AZ3b
	 UMORC5JdW9EWs/OiTakD8Qh2bGyDvU3khiCFLMKm2o8R5pxnOydTLqpB8gZywhAv+GRWI
	 V9VaTllD+lYjU5cIUmlOMqbJs4S1a6sWg30FWcVyXNKKBfd1xeCA1Ov7OOvDjEnWSVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=6G9GyjV6fVt7gDQ/ZvtAtcKpzpQoaI4/KuGyZVXCS/Q=;
	b=Yp5uDPncB6bWqlF8NJnRv00+O9UVAmH4QYBJHCLlt03rZujY4QIYiJ6tETREHkL3CjKW
	 1rG6Y5K7E9UDFnj+z+TH6fmr6eOlJ7xqWmZ7o0NSiYjQeA7cQ85tULoh7dr6yakeUZ7n1
	 lo2IzEs5/ia5MQk9Dsa2MecNFswVUAF19uryfAd7FSjI1cptj5F0pSCWGHPpQDONNPQZY
	 FgZ1tJGRKx+WeSMO1bDkF2QmPwsTPSXwyex34VHWVCrWjIq1LMr6NDi3PqLFXqacDWt0K
	 ZImE+DZt3QwChF7fGhR80VNDKtlcLWr4ZbW5FC6vAW7fC56NPDHhe15cdMDtggb8apg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=qVLpba3g;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28142606A6AE
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 08:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28142606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=qVLpba3g
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-49d05d51553so4234345e9.2
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 00:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796978405; x=1797583205; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6G9GyjV6fVt7gDQ/ZvtAtcKpzpQoaI4/KuGyZVXCS/Q=;
        b=qVLpba3gsU+dUQbgOYfsuvX8zHmiftE5nNsH6FMoZpgeoXAaG0LABadVL6KCke6345
         RJFWovkU/tzoJtn95z0MJJfd3agiHPhhEIfaabVFBR5Tc+bOcRQ31YjVrmfIQzAFRSG/
         BnDfktTZt72eZ0SHjqotcxRLD2p8kepwLKrVt4UwdqP3LeKqfgWun2uvcbaiXuRKVZ18
         8XlKWOGWoGNGRl9KcJ2/7QqKrd2FTkxHP4qn+Yd9U45/bwdldH/yu8v/rxgeTxTnWZDP
         Jl00vKnNuiMuAK7jHoaTeKFtVzPg12Q+Ly/Zw/H2+JgimoDN1MiyTC8/WKIh7rfNJTM8
         BRFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978405; x=1797583205;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6G9GyjV6fVt7gDQ/ZvtAtcKpzpQoaI4/KuGyZVXCS/Q=;
        b=tF8t1UqT6GECrJF0tZ7njAdIhT/GAqCCNwLoWs5xF2UYUhEjZGC/VThKjo3G0n4J2U
         6RB4rSGlWds1H+kaYxfjCpStgiOavXqebn0+FmbY1cZzci1wiRyiNUfQyYo7qkD4eaFM
         WX+WS+HEqmM2hyDlwULzXD4AzSasM34QoT8Ak7KsRs090Sz+/GACk8z+BE1jQjtqwtEw
         diJqesKVgc6S5py0BbvzrIAwnAXBx3RgPuAYiDyerIk7vJ/nL6j+xdxDUwZsYUTls50m
         g4Nbn/HYNrR5K5G1Way4B6OK5/UknhxI7oE6+vk0KNdqDWBeKDsT6cPJHaV0IRiaplNG
         me5g==
X-Gm-Message-State: APuU4Z/PLY7vsTLEOJSGdk0Sz16PWanN49fbJnZFMyufvuAyy674zu63
	t7JNGn5MDx2vEoLkSpjgp9+g1OOQaIVYLWrY7xv5wY+VuBG1b0aBfb+7UOmCBWLtY2VFSl/QtAI
	EThP4
X-Gm-Gg: AZFdTZdfvN0xrYJhZwtjNwKkAPb9ue7s/tgqm/GU+yo6tSPhcLMYBeTXQ7i68lP6PkS
	zJ6twFUl67ZXqnKPo1XURQSSrRNlvGyE0PaLlhyEe/y+v2l1IcUVrQm7EhnKrTk71JgP1NhOVlb
	aJsqpGKzw9ju6uQVMb8+5OqiiFu2Af/RFE4OhnXCbsc9YaW60DghFm9EJLetNvSjxIDsLovFjNE
	ifJO6b0Rw9+ug/cj1txU7ROw+pRyHTt5wwYuafYGQEBrcBwvfWKsY8ABe9iPDknr7CxlYczpwEg
	9JgKBcmoevaqNZHan5iZXWyQIxus9dgdXDViD6JMbtRaFCDwKmSvtO243nNrGPyvToIyIlcvU4W
	owzLhkDVlz2LJ4Hj2zs/Yp4d7eH+tJZbY4+05Pq6ccMNlqndXY+php7uhTyVNdMa/UGBRmrRTUT
	B4oW3eEzSmQut9t0klLhAG/55ZxBEon+pXa9chRuSmDCgvM/Q/wJOaqoLilnAk94kO3neEQ2yvP
	t0/WhLogimr/WiuxYi3URLJwrMvwE0hxXQRJ68yR9ezMNVY3RggtPnzqPr342azJUAHjueE5eyx
	rk7Gmyb5Q6mX/kSN7wR/AMBgoeNnf2Clxw/jCUbgCels+Fdh6KmwzIMSx/ApVUpo47lBFQdAhC8
	HyCXuoRP+FWbAxXj/VkObsxBsaf6jhNU=
X-Received: by 2002:a05:600c:19c8:b0:4bc:78e:3a70 with SMTP id 5b1f17b1804b1-4bc27beeb0dmr31896075e9.34.1796978405517;
        Fri, 11 Dec 2026 00:40:05 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c80sm34949955e9.0.2026.12.11.00.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:40:05 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 12:39:37 +0400
Subject: [PATCH v3 6/6] Documentation: gpio: pca953x: Describe
 level-triggered interrupts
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
Message-Id: <20261211-pca953x-level-reenable-v3-6-5faa8dccbddb@flipper.net>
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
In-Reply-To: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, Potin Lai <potin.lai.pt@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-gpio@vger.kernel.org, linux-doc@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2132; i=alchark@flipper.net;
 h=from:subject:message-id; bh=GJ0lunV9+FM+Z8G1Aa1mgTAcL/BiU1xgcXHTlaop9mU=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLb7saty/R/efqKrE3E/yuf8939/zp1sLydcc64fNns
 qYGytUUdExkYRDjYrAUU2SZ+22J7VQjvlm7PDy+wsxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkY6xjpGDFycAjDVZscZGW41b7w8d4m93rYFE1NuTVpts3lS0bE6thCfBqn3zu4pzHmMDN93TTf
 YG6oWEvW4yFZi17RZ8XEvNrW8c5Ms05+Y9OfuJF4A
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Document how the driver emulates level-triggered interrupts on chips that
only interrupt on input changes, and where that falls short of a
level-sensitive interrupt controller, so that boards can route their
level-triggered consumers accordingly.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 Documentation/driver-api/gpio/pca953x.rst | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/Documentation/driver-api/gpio/pca953x.rst b/Documentation/driver-api/gpio/pca953x.rst
index fa4a57aa82a7..43c68defd8c8 100644
--- a/Documentation/driver-api/gpio/pca953x.rst
+++ b/Documentation/driver-api/gpio/pca953x.rst
@@ -598,6 +598,29 @@ level change at read time, and may not be attributable to a specific edge. This
 does not reduce detection compared to the generic path, but reflects inherent
 atomicity limitations.
 
+Level-triggered interrupts
+--------------------------
+
+The chips only interrupt when an input changes, so the driver emulates
+level-triggered interrupts: after handling one, and when one is enabled, it
+reads the inputs again, and keeps raising the interrupt for as long as the
+line stays active, as a level-sensitive interrupt controller would.
+
+This has some consequences:
+
+- Each re-check is an I2C transfer. A consumer that returns from its handler
+  with the line still active makes the driver poll the expander in a loop,
+  and other devices sharing the expander's own interrupt line wait until it
+  stops.
+- An expander whose interrupt comes from another expander re-checks its
+  levels only after handling its own interrupt. A level that is already
+  active when its consumer enables it, or that stays active over system
+  suspend, is only noticed at the next input change on that expander.
+  Level-triggered consumers are better served by an expander whose interrupt
+  goes straight to an interrupt controller.
+- A level-triggered wakeup interrupt still active when the system suspends
+  aborts the suspend, as it would on a level-sensitive interrupt controller.
+
 Datasheets
 ==========
 

-- 
2.56.1

