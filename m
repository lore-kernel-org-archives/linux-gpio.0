Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814001;
	b=oqkt5u5npUkasFXa6u238cqlangX1b3oPMXczuU/8q0dKteqpmVfC4A7yHylfWpAtgfZ
	 ANo5M6VVM5qS5ONsMBY1jdFobLdVJoGskeplvlxvwo8CC6JxRp7mwHJmDxDS+FqArHMou
	 MrVqzIqD5GNxD9J5lLcdH/tHbADQLbxqG5b5BYcJ2BRqir4V4RtbKGdaD8F6qgOZb91hW
	 riPTlmlHnY/BbdIXuYAOsxX8XuDqnpbPGuX6tKRWOIDPS14TDnAXUZx9LrRiH1HgVfbcB
	 M5JTkXnMVPgr4ZSORnBp8/PUEayIMN+tT0WhP52SbCvMj6jp5TeDqeVn9KURpc4pfIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bFkAp5nK9SqGsy4r8fsAE3dbH1MFRfQKP9CO1IwCnWU=;
	b=jgdePKdROGQkXZ7zIaiJ22YHkoqsVqadA7Vo9iTdvHZpolgULoHUYtTVxAlvGyxzp9aJ
	 4nAqO3ayG2OSz8KquKrBKQtp2J/9XNF2vPu7mOu05bXhuzhjj5fp1hZalFz2RLVG3rSmf
	 LOKpFfRZFSko5seXcRmIO9evr4u/zphkV0ExZ8RJjjzPuS+O4U9I/aRzBwkIKYqE1MT9O
	 zDAAnGMu6+YV7z9cXbX4oomS7mwg40CBX6/wcZeiashFJHw3RpTmLJKgqpx5/yUQPdAWD
	 o8a27dKMaLQMah8yV1piZLDxz77Pi4t0JGiVdG3j0ym/rstnjFGJWF5vtBE7xltdU5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uAZptYp+;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D83606A31F
	for <linux-gpio@vger.kernel.org>; Fri,  1 Jan 2027 14:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D83606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uAZptYp+
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso7715461f8f.1
        for <linux-gpio@vger.kernel.org>; Fri, 01 Jan 2027 06:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813999; x=1799418799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bFkAp5nK9SqGsy4r8fsAE3dbH1MFRfQKP9CO1IwCnWU=;
        b=uAZptYp+4VOOIZGk/RUbxwTOUXQKJ5VberGe0bJWcwA/EFg7KS8IhWSNTuLUsvizkl
         eqNAoD3ufocijLY9fkgknkSfF4BQu0zCoMjk/ycSOpIyy0QCnLeiWBSophmR07q54gpZ
         R+6p5YdXJb2zV80ns0/y2iCWHAvs1iJcBo7J8g8cFJzKqM4N2SMN74QHJVNlkzgFOj5k
         spAH2lUH0PSdXCbh425zBAn99V9l5Bh7Abuc+qPzMHKcuphK0lgPQVF1gTpxkkW6W7V8
         udqD50Q8waY4URNv8fFMgv+3Ro0CMYX6RBh48DOa3rvVx9r7PKxBw7uu3AK0L+AKkhlY
         WMJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813999; x=1799418799;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bFkAp5nK9SqGsy4r8fsAE3dbH1MFRfQKP9CO1IwCnWU=;
        b=usWQpmlqH+8gcUo1fhwz9OKMyeE8anH/qui53IlGUjpYJ7x/N2QTOc1LkSGQmb3B26
         ob5CcJt1PWIyYT3IM6BqzSF8WkTpSmCAD2pcmgvhZfzke8XF/5ip27tVgGBa4+AFcgLT
         VNrDzk7fEI53m4piOn+aS0RL1+7TSRP2WVzZ+F6GLcoW7Awl7htgylXuNKF47azCRDb3
         1FXcIlaQSr3rhP2lTup8k7zRFcZm12NfQN0USNINTYAXZHw8hweUmf7UmF4pICSgo9k8
         1LBtgrNU0BfZ7qw/T/iGJh+kMiUBYijDZa//f9/pGAgerlfRf8RgvQnID1nIvA/WUFsQ
         UIbA==
X-Forwarded-Encrypted: i=1; AL+hErH6gLF26CVmV6OmT/5rZB+kytfsL4YGq9y7E3MtQfYHBCt5NR/gweS9Atyb97L38j+Or528bGvTvvfm@vger.kernel.org
X-Gm-Message-State: AB4q+uH9WcS7YzyDkdZa2BJ00QqWoWeXasC6uxVY79XB0uekOUGjvx6R
	Sjb67LjTRoFqs5M1fxqviZ8iDbTf9TCIJh8VUTe3olaU/3F9lBqOaYf7
X-Gm-Gg: AZFdTZfFmejKkL4u2rnzk621T45Z7TG57c7qcceyM1ibu1S7LMZjxjCgAhCvTJPt0Y+
	4nw7eqz24yzGwCLbtwCSBESYxpQO31aukPXq9GDSYhcA9po1AnE/9QxE8Lt25oP7HZLvuUW99x+
	PswHPohatINIpu/zNtoOPqTfrhgYuXnwviEmD1NZFwEY51jMy5PQPsi1LSCG6BxuwFES+DN1adK
	4NzZ7+72GdcKGA1eyCMZs6CYuAyJTYkFoqAUsb514/k4l5oOtID7my6q/uj1vl49FwwxRrWvLby
	hTKsHnEvL/jLJPcEM9McRppoUs3kvIApOo72pvKKBdyFVXzAN9XI1Tq2tBARcs0cbw99EPwKWyb
	JmgSzUdo5w5zvNKHzhItHu9MjC4dT9syeA4oi0vD7Hg/4h/+8sxkxsQM3crEFrdTPuihPhzvfWr
	280jlskUDnPhovrnnfGSI4+DMI/h9I7cDo3Uhu/fA6T8K8Fp8YLCJjnngbumlnNdxr5gp+9OtBW
	yD2Wxuc2D5bN0YDx+ro4rZy1m+1tNjNkY+SPsoAlXhvGgs2TvUFQ9oIE1m19HYaH3aC6FzWQldO
	S9erEpmCWDaxvGGuT1Iiy8A/sq0gf7iFmocUihGgtDXJIPreUYWdZMq017HsHTajwBYiUg==
X-Received: by 2002:a05:6000:41d1:b0:4ef:df7b:223e with SMTP id ffacd0b85a97d-4f00e1d6275mr51193433f8f.48.1798813998743;
        Fri, 01 Jan 2027 06:33:18 -0800 (PST)
Received: from user-MacBookAir.. ([79.117.177.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm45822049f8f.14.2027.01.01.06.33.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:33:18 -0800 (PST)
From: Constantino <brainlessvibecoding@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Orson Zhai <orsonzhai@gmail.com>,
	Baolin Wang <baolin.wang7@gmail.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>
Cc: Wenhua Lin <Wenhua.Lin@unisoc.com>,
	linux-gpio@vger.kernel.org,
	Constantino <brainlessvibecoding@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gpio: pmic-eic-sprd: fix interrupts of EICs 8 to 15
Date: Fri,  1 Jan 2027 15:33:16 +0100
Message-ID: <20270101143316.970881-1-brainlessvibecoding@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The cached IEV, IE and TRIG values hold one bit per EIC, but the cache
is a u8 and the controller has 16 EICs. The bits of EICs 8 to 15 are
lost, and their interrupts are never enabled. On the SP9860G board these
are the volume-up key and the battery detection.

Make the cache a u16.

Fixes: 0f57b21300c8 ("gpio: pmic-eic-sprd: Configure the bit corresponding to the EIC through offset")
Cc: stable@vger.kernel.org
Signed-off-by: Constantino <brainlessvibecoding@gmail.com>
---
Tested in QEMU with the keys of the SP9860G and emulated PMIC registers,
and on a Nokia C01 Plus (SC2721, 7.2.9, out-of-tree 32-bit port): the
volume-up key on EIC 10 works only with the patch. Not tested on an
SC2731.

Found, fixed and described with an AI coding assistant.

 drivers/gpio/gpio-pmic-eic-sprd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-pmic-eic-sprd.c b/drivers/gpio/gpio-pmic-eic-sprd.c
index e8b9ce5cd231..d577921c3091 100644
--- a/drivers/gpio/gpio-pmic-eic-sprd.c
+++ b/drivers/gpio/gpio-pmic-eic-sprd.c
@@ -57,7 +57,7 @@ struct sprd_pmic_eic {
 	struct gpio_chip chip;
 	struct regmap *map;
 	u32 offset;
-	u8 reg[CACHE_NR_REGS];
+	u16 reg[CACHE_NR_REGS];
 	struct mutex buslock;
 	int irq;
 };

base-commit: 7744d7b5ca3e2db8d51101af766cf5dcffb75028
