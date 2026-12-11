Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969875;
	b=xXKqJ+5R8YpCGjgbL32t278bY1MPENVc5/C1iict5x//f6VG+GTbEKzewHGsi2icEl0y
	 tBLz84x8oc0rZUdW/VvRIHsi4Iwawe1IpO1VHUNcmeKSq+3NXIg8CL1NCA6mRY3OAMDQf
	 OY3NbH7ZWG8rehPcMRec0zk41L9qeapb8mO3/RFrTttT3XUHD+e3GYrV1DN+ww89Iqg+w
	 H5qmzjZb4VYL1j2T9+vR9CY/esukO7iYlNGzarZDrR4YChdfthtPwoeNYjPafeD2EeGNi
	 T23VfLLbWfJja99hLRlIYt8+r3QA3wn/y0LSPnj8/hmkBvCnoklNqbGzmt+jD8TUV7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mmVdB3LSvDE9Khdxt+ZS3saqyMxy9P0w6iG5ox15+Ao=;
	b=ncLdt71qlF+U8UI8NnPXD5PqJvo8qSToSLA7D4wyNZNsDrgqltqs8j9vfkDaO32mMyZv
	 IYZyCc+vf2af6G3Uqo23r4trhYMH3wFKz+xk26k2sz8vMxtlNTEFyQADYR/4MjJb4yr+Q
	 OTYV22iwZ++r1UV3U2nqJk2kfupqxwc1Gh0yQLjpuHl3DCzku0EpiutknBO9XissQP+mk
	 A5NiP51C3U6WPDxLBjHwoO1x2u/O0l+9vITRIqgCm3RRG+0Pi39R90qE5kkYVDptNoXge
	 Efl9Obr/BYIz3R+bgf32L/NTSOOKLQl2/mgSkUNLzO4H0m8ryf3DJfnE0aUiMKhwbmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=npsQkmoS;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9948F606A680
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 06:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9948F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=npsQkmoS
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3866a784546so708746eec.0
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 22:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969873; x=1797574673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mmVdB3LSvDE9Khdxt+ZS3saqyMxy9P0w6iG5ox15+Ao=;
        b=npsQkmoS6erBFB6x99NXBtHYPkIS2AnVgLhbvO77vKyRnLgwdiuh/cZhe1AZR2DvWa
         sENjeeuddWbfTHKJXWCCwBlbjpoiw+fnDPUDbDWUFnlgZviKrns47yaZLLAUEb6ZlXun
         /k0MJqygml87AfCHeDikDYX1jY2gIRrW1kiLsdT+OTVGos9P3y3vDT1eC+MdgFAwOwTI
         T64TWRC0eXPLAvN0LRi2P/n6uT0zC8trlHQ/1GFHViMrbcEXrvou5f3mZnjlgYb0iOyj
         VEfsHOLRcAIpp13zLjLYAqoaTh3OtG3nf7epFEqfumZBDaZwmqdKNU4motHv3Ng+wTZB
         oXfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969873; x=1797574673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mmVdB3LSvDE9Khdxt+ZS3saqyMxy9P0w6iG5ox15+Ao=;
        b=pYKTqXYbNtPi165aH9L4i9D4XXtNgb/ORqilhW25faMVuOuyAs4rTA2wjxLDHxzTSP
         xeH0pIRrKXhaNHcvsh6X1+Rs1ZLXgwLrbfFRL4+94maPZt0c8dY8QakxZY8+FPy7wm4w
         49k0mgWE7y8yV3DkR6TMphSAhIoSToMn9dcGTuERYv+LXIfHRkm15omo9/I7Vcxiw4uu
         KKxzmUKkG8gMurNUgVBiGpcovJWxd4b7r4saRrCTmmssyafUdljD5AObNMX9szACKDuV
         xkYcJPEhOWkkJTcGYzcw0dvRqT7N2JG6vT8qKbeAjyr6lH9tBxbIXII/9TKP4juOUcmF
         t+uA==
X-Forwarded-Encrypted: i=1; AL+hErEZ8NoJHiP4OvovY++Gykc+3Q8ORTaWRWEvw3moj2qX4SgvaxbL+otyeYODOFhvI1SWxgfwZJOKq7MF@vger.kernel.org
X-Gm-Message-State: AB4q+uGQt7AcclhgIYOGGTHiHWtqqgVj5dn04JaRlzlztqRESKKyFR8k
	2fS4fhk30sIAljxibjj0vFF72ori8lY0r/g1+lOmZ4R2R7oerAxUixFA
X-Gm-Gg: AZFdTZf1Svt53khMMQKwzNCu4aAsBxtZeNqJ+nJZEN6VPzOzNXQlsNaQApgWCfU8zr+
	27PEyyaR5N8+zxqiBNQCDRzayAgU2jG5NmTM1EKGEBbSDwUtGN6zjBq5/oIWdewu//49F3pkkSe
	iD+BxnvLED0Ne1GkDABrQDcOQkW1T5p3Xy/xf9RiuWIg/a32KVOA7s10KjMCkN6+B0exr70FK/S
	Ur/zk83GQTzTAjaAm6FC164MVaN5dEiPHw2e9AFUcGq1msy0delxvMkOCGhWHN3Z0VVLYXBP6ew
	yQzw+7mbKOxhs0jqqUqwL1Dw642TTJnyku4/4Rn2OGXWpZuiO7jK4MI3XoEMid2X3djbGryfV1S
	sOFnA7d4SJIdE0aSXhx5ldf6wFRjUOWxwhHzZA0XW3k8eqKjIwtWDU4elT6lYjD7KoUSpDBKNxh
	boVnSQh5DFco3lO2qYieBhIttNHK2ifMZJOzvkMMiij2RFoPLMYAgK2kxb/LczNgK1ZvDrA3KFn
	xyIos0ynb9p+Zt+OI3u1HToQY+mihjbfKqY5mLCBCo3wUw/F1aigKsky9Ay0l3KIEjQsJShdKy+
	pfrdb8cZhszTUAfsj+8xKHzGZVtrpbe7LJsfnFUeceeAbOfA29myWHSp1X6bqE14ua2LiePxrt0
	8Q/CYPo2AFDC5TH98KqjOJZ7KjNW9wg2B6bM83xvpoTGWnv9+V1Pcz+3uptA6jc1oDE2vZCO+a3
	qJsNrKc4ZX66tsUPaGsGMzgipZb3M6mT8wDBBsExGmabVKSUvBcSAC+tupGLU=
X-Received: by 2002:a05:7300:b58c:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-389e35ab37dmr1542437eec.7.1796969872466;
        Thu, 10 Dec 2026 22:17:52 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7798af3sm2410207eec.21.2026.12.10.22.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:17:52 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>,
	Thierry Reding <thierry.reding@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Rosen Penev <rosenp@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 1/2] gpio: mvebu: report the PWM polarity in .get_state()
Date: Thu, 10 Dec 2026 22:17:42 -0800
Message-ID: <20261211061743.887745-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211061743.887745-1-rosenp@gmail.com>
References: <20261211061743.887745-1-rosenp@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

mvebu_pwm_get_state() fills in the period, duty cycle and enable state
but never sets state->polarity, so callers that do not clear the state
first read whatever their stack held. The "actual configuration" line
in /sys/kernel/debug/pwm is one of them and shows the PWMs with inverse
polarity, while the hardware only generates normal polarity output and
mvebu_pwm_apply() rejects anything else.

Report PWM_POLARITY_NORMAL.

Fixes: 757642f9a584 ("gpio: mvebu: Add limited PWM support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index bfe4721eaa9a..0757a784b3a5 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -721,6 +721,7 @@ static int mvebu_pwm_get_state(struct pwm_chip *chip,
 
 	regmap_read(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset, &u);
 	state->enabled = !!(u & BIT(pwm->hwpwm));
+	state->polarity = PWM_POLARITY_NORMAL;
 
 	spin_unlock_irqrestore(&mvpwm->lock, flags);
 
-- 
2.56.1

