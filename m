Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260994;
	b=4wg8kFFzVlcwtcP1Gk0nPmVh02dY/kkwLxY+VGVkhB/lQRZLfTWnWyX3CZ7nETl9ak/u
	 BXf4zRt5/zDf4u9CTfvUg/+4bXtz8p6DYqd6C7ezX4b0E4HyzUs40gTrrbpB2fdl2zVYe
	 LPeyKA3T6Lmq+QoGBpT8gDL4KtnO278mBeeXF3Qs+uXs29EfYj3klg2wwSUD3Zh0pxSoJ
	 68FT75CRJIYe5OW5GglpKS3eTN0m3rGScF9uA1EMNjG7xYdW0ZbMvQJaEToTgp6NPiQbs
	 3zlI9v2uey6sh/0BvvhwVQyYymvqj7K8LPsIEhSpYCiB/6MWsxIRVCeT0NExbkOr1IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Z2Rz73ktO5ktROpPmFmHPXFRlrXi+VERF78yfROAnfQ=;
	b=B2YCY+/v1q4mophuzAIPMwPAIuivJlZKEBVBDx2W4/n7Eur+uBGIV0Hrc+RphQNECNSm
	 MC+AIe6tTjAL8VMZ6kYLxtCuSV4R/N6ksVricyMI4dZBjDRBJrvkLKXjlq5TQyg1U5UoZ
	 MMi1SxK9e/coruvIVViYCmwnil48yjJV35Lk5+H0ZrTDnr2+d1rFggQtQ0IautSwEKi16
	 ed6hPI9TnwX2IB3xd0dME+r2b2hwU+uJ6DqaW6k8d6rRBnf9u5918ehMXgj5N0G1kWzIk
	 A+/WmRAM6bGvr8aQpy+007pPaZisMGaKJ2ijVn1L6HmG2v34lIqd39Sm9SKboXX9SAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=n50Cz0Kv;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F6E606A33B
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 15:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F6E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=n50Cz0Kv
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2956783f8f.1
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 07:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797260992; x=1797865792; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z2Rz73ktO5ktROpPmFmHPXFRlrXi+VERF78yfROAnfQ=;
        b=n50Cz0KvakvkTFaI/jbHd5PnO5japJ8krMwTe4fotd0veZXBmsBDW35sGfqtaH85Ty
         9caqL87ENVoljCqssmcUgCtBxn2JGcmdiCQA9oMgrJddGLN1NZ1wFbmxA1v9TCf1qI9Q
         WuslD7NnBVoxXtSt6I4rj3AeD8b8lsYPvGfEYWfa9PJXTCdpSc9V9WlvtQmOQXU6Y1NZ
         suII1mZ+/Jd5hByt+00sheo7fVlb/bpZJmv4Hla9k3TieqvO06O9n6CO/v6cvJaOxDmJ
         61fJPbr1TDcZcq8rOmVMDsaMk1RJlTTFolvt49oTN9nO9rNJGSwF1Ls4TBe+cTiNXpnT
         884g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260992; x=1797865792;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2Rz73ktO5ktROpPmFmHPXFRlrXi+VERF78yfROAnfQ=;
        b=dQfADoj2JoQ7PU79u9e9Hqq+UrfbeKHCAOAKl8jm/Ez5l+DcS13KjMX34uVM6FBv8m
         ZD6hqPog8s/PtH6WYYyRzZk6ztjGGjfhRYYXZkYvVZQocqsdOutphg3KMm0NR+zfr1nG
         TbWRUeS8pgtAJ7/z0gnMJZq3QX7p9deGeGiRid3bkSieeTN7P0/xJZTAchA+CZ3YWqn8
         iKfnXedjuhmsR3zbQnKLBZ++7kRggeBadSv4P0+4oX2raEa7U56kry6g3gzAmaU7Ugbn
         l/+bEiKNkH99IIa3dUfGD9Lc7tKjvBYBpXLVJ0LfnT/zMF5VJAp5MXJe9lfZxZLgRRL8
         JeZg==
X-Gm-Message-State: AB4q+uEDtF3AQV6C4MfPvzw92rkzffLKcYn1Xc/VMo2JU5xcFUEI7szf
	GwXtX8QwJrwuckmAeKMQSgu8sX7324bjrp/YV2Hf4KsJ+R3ENkmc/Tq36nXOISof9fA=
X-Gm-Gg: AZFdTZeI4qFRUmdoYDBCUUSccENeTmiE5U12yFAa8n4aS80g36ogxMNLMa2k25ETrH+
	RPf+wkGKsT6YdHOBtfdwtB2T4WLv3v4LjNS5Ww4+gVo0zbDRri5JRXzeafABcLxgSJRc7zLfdxJ
	XdSD15X04xScCzAzkOpzyMtivsdC4Y4/FwU/TMwHib1iwNi0XMHRPxMtKZt5AjxbB4kqajAgTm6
	VNNQfMU2MrXw+LjtLaAyAHvdGEMdON7c3wNPOiovOuN95t9RLFhdKat2/Z2KzXpsCjsmyDI1RoU
	NhaEohWWwuU2ST0GUEkEOE3oCrpR1Ofo5obL5RVHPlaNpG6Te3J0SzIFvnpj2f/BX5st7r5qE4q
	lSATE7UljC+YlXu2VyGErZb1VfuKrvYdkqf7ItT207ndkizz4LVCNSCn7cXMvfYNrcjS4wGGKfJ
	4UxSTV2tFJvrXccq6VwsuC8Z9yEeHDMmy/4f2wIG2iNH0RswLIaeiRlo8LuE3r9DirYhVoAM4ro
	/U/ky5oPgKtkj064UBuZsBLTPeXo8M9r/foc4uHskM7MjeQZp78fO2WSN4D6tTtrFJy3+JPpQhf
	BF26xVSyfy7VqQ0n7AKunKUMjBmuo4USvFiCdpNGoZdU/686fLik2clmoxo6AyLqwdiNJzBUqVD
	lhuqnInU3vcIpuapXo/FuQ5exFujdOW0=
X-Received: by 2002:a05:6000:188e:b0:4ce:31be:15d with SMTP id ffacd0b85a97d-4e559c4f434mr11652579f8f.11.1797260992148;
        Mon, 14 Dec 2026 07:09:52 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm1556366f8f.19.2026.12.14.07.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:09:51 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 14 Dec 2026 19:09:34 +0400
Subject: [PATCH v4 5/5] Documentation: gpio: pca953x: Describe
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
Message-Id: <20261214-pca953x-level-reenable-v4-5-8ad94586bc57@flipper.net>
References: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
In-Reply-To: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2166; i=alchark@flipper.net;
 h=from:subject:message-id; bh=R+7UhEaHNcGWAAGDsTBHUt+Ow4Syig7fNzFccV8PXfQ=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWQrsK2fkbbC/wzPs9hLTY36LZ3KFjIHby1e3/9n6bVHM
 ULnrZ2LOiayMIhxMViKKbLM/bbEdqoR36xdHh5fYeawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyMdYx0jBi5OAZhqk1WMDN88qhJLc9UfcjMLMs5uLv83c6KasdrPuxy2V6LrNXXeVDIyPOaYtiG
 UfQpTbEGXjuGWebZ1n9+tWvVp2v+37tK/5kftZwIA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Document how the driver emulates level-triggered interrupts on chips that
only interrupt on input changes, and where that falls short of a
level-sensitive interrupt controller, so that boards can route their
level-triggered consumers accordingly.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 Documentation/driver-api/gpio/pca953x.rst | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/driver-api/gpio/pca953x.rst b/Documentation/driver-api/gpio/pca953x.rst
index fa4a57aa82a7..c637970c35f4 100644
--- a/Documentation/driver-api/gpio/pca953x.rst
+++ b/Documentation/driver-api/gpio/pca953x.rst
@@ -598,6 +598,30 @@ level change at read time, and may not be attributable to a specific edge. This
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
+- A level-triggered wakeup interrupt still active when the system suspends or
+  hibernates aborts the suspend or hibernation, as it would on a
+  level-sensitive interrupt controller.
+
 Datasheets
 ==========
 

-- 
2.56.1

