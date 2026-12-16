Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386812;
	b=HYY49ccraDE/DU/KutH/If7enPz5VTr3zsIurDI5AkPItTAeuQVsopZb5cJeSHDub0QT
	 Ot90LhIALgs5j7ggOTf6ZRLaciupBqt6YPGGjz5xQOefEkbx7FWGAZqh3bQdbxlmrwE+g
	 mlrjsVyx6IoKstrapoysXy03eHLzHDeDNWe52PSlKoQ0IkoFqpBCu0uaKPs5YD4MV17t9
	 3yXYgfBi04a9naJM7/iMxiQsNOU8KfEBIeVbxw9ldGW/hgZ/tnzwmZx54lrouO8ZhTa4C
	 9ZjoAIJDk6PZU4leNadPUfVtBasea55tEenVzmJzhrzOrJLSjpN3ZwTNfW/5OaYb2Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XiCR7sDZPed+WJdhyepDnQs4DNEnVF1wGzzxO6kbYSw=;
	b=dl+CGzQ3mue0zS65BtLgFxZy4x69Yn7lWEvcW3j6Z6X/m1RZdAJ0NyQEiLgBxBMOGPUw
	 aBmmRCZczbjmZCF4Aym0pOyrspKHYoi33iSTmZSlywg4EiBJT5mHIiN0A7miBiQx+VLEW
	 PhuphoT1KKgiciv9FRdaZwm5Zjpf8huXCngaEM6BaflEnGGbaShflz2zs9zTipKsN/YM4
	 lJrdR2/jWH3pshjOtRY+NEQKN3oa7dOM7pWzIeag4Jw0ubbQtbYqKXWK1rghvnabKdSfB
	 iy4NTU3WjhYDueVYzXpdJg3Eyq3fxTZgrCQqAKxgLBqV+CUrIWLlXSAJ050f9Cw9xIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FOlbzWQS;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3071606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 02:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3071606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FOlbzWQS
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so3364564c88.1
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:06:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386811; x=1797991611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XiCR7sDZPed+WJdhyepDnQs4DNEnVF1wGzzxO6kbYSw=;
        b=FOlbzWQS7KE3/SzSbDHbAHJXCDTWz/HUlj5Cu6vciVSjB0COzj7p5tD1m05UyI3ftf
         pRJAnzczz4mOnqpOOl1DGPegtEp4rnnltoGI4Nb+J9liZobQxB4R0GgbF5Dt31CDfYfw
         9j049vUOAIGtzm2vqi2j0LKB3anhhXhChtTP4ROyEQ5ZAu00trDMmNTp7UJw1lEdRAx1
         cYPxKlDHd6/32iMK3CCFR8MtNXLYAFfq7m6MYI0k+AwUC5wZDgCZ3dK44CsxNt0M8T6R
         aBIDbObp6S4V0fOHoaG/BNYvtKoCEsFuYsftqpzSc+Wb2drJB5DCR01mj9rKHzjO6CDC
         2ohw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386811; x=1797991611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XiCR7sDZPed+WJdhyepDnQs4DNEnVF1wGzzxO6kbYSw=;
        b=UJYQA31A8q5+E/rgW+3FnTD0LrNuVJ8FrqEEZMFEJk6UFuAyutkxa0xqQvgbv8fjDb
         ZN4WIXhsmTyx+53yi12AOrXmXQ1dsx8IXjnBmVNVynmzxm2wtcyCOlWEnLI5QqKkyTzA
         W9RcovqLg+zN8++g5OsbfUfW5KxfUiRwflFkXAB4YT9YHSMJyLKTm1PsqQb8EOo1awwz
         nd5TEcsR6i6CRYx/gHffGvsIPslAcCeN7I5yfobQi+xStqA1riv+ab17yxv754APc/Tc
         OXRZsvLUiiojj/8JTMxQdUdHSpuHP9TbMZQKrcn0UJXxRNwxFD/eQiO25ci86yyXozJf
         Z/HQ==
X-Forwarded-Encrypted: i=1; AL+hErHNNNr+/JaHhq11oRiQE7z8U97TQfVKUFpa4WHin5ujavNC+6mCyw1OpKNdls+XxEqMxhOvc8CthqK0@vger.kernel.org
X-Gm-Message-State: AB4q+uEx7zqwEodzvxS1GnvLLEq9Yyz3PwpqSTIaN7k1KKKtFn9w4IGh
	8dOkEGosM6NB7g26mmMCB4hnlPNc5oI9ko6ar7EoZ4zyifpY4stCZAUK
X-Gm-Gg: AZFdTZfYboNm22nmrZDwKt679ixJVwZElV5KW93jvG7dhzFOipN922UR4cRf5i57pEe
	2KW2ftsyTFj1qqIGbC7foueJK/epI7lc8oAT3UQpATLHROWg9ywPJe+0J2T5tBua+ORgVgZNgFX
	Zg3Co8juoKiZI9o4KAr73bm6qIm8vH3kdXGOOgiX9PavBNa7Vy0ct2bBjrVmi+nKOnm9ElsoV3b
	Dg1BeAOehrnI3MBTdqTrBQQeJe5Hf1I832LlAcbVlrietIykKYNrzvuT2W6w8dQ01lUWS+yvFnP
	hWKwDMdKOKIkTzrsChALS1l4zUBXyNyNVX6CTWEmdneoTqWKWoVHhaJt0UiFimLTSod0WlieXny
	f3Zs4bueRrj71esKGg7hqcrmZ1qbc72+8k8rzk5WjM3HFD/5FrXwMBvquGRgBxM+XJgaVl1bj7m
	PJLB8GHkyeoPkAT/8TAVd+vTLmxnvLMrP7vWQm4U9zKLh48YgE/OaRI5JBZxlDA16i6GqsW0Luy
	k72WkBSgD8PeOc/JBJXDlzfARNRaSSsYiM45egccqkKAHXLj9ej4j4LLqcWAeXkPm7X5ndZ32Mp
	vc9Mc3cSihBZCRpiR3+6M8FA0cYQsggHdlZFZ5nsFR9rPtQS2s0f02y2OgqnYeRjTW2kjxPELtm
	TUHgv6d4cP/ClZpls/jdVm4tsTY2B/TQf1Jc+Rw2oXszMAmGiG8MfzzbiCR52voqXB0jItxmSnP
	EA5zml9SHwIM/M14DcrAJ/JiJH4FU8WBeEL5oXGfmv25lEhonpsNuS77BIPh8=
X-Received: by 2002:a05:7300:6da4:b0:376:6530:248f with SMTP id 5a478bee46e88-38a577d0d00mr659399eec.24.1797386810699;
        Tue, 15 Dec 2026 18:06:50 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm9500603eec.8.2026.12.15.18.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:06:50 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 1/2] pinctrl: armada-xp: fix the soc info lookup in suspend/resume
Date: Tue, 15 Dec 2026 18:06:40 -0800
Message-ID: <20261216020641.12973-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216020641.12973-1-rosenp@gmail.com>
References: <20261216020641.12973-1-rosenp@gmail.com>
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

mvebu_pinctrl_probe() sets the driver_data of the device to the struct
mvebu_pinctrl it allocates.  armada_xp_pinctrl_suspend() and
armada_xp_pinctrl_resume() retrieve that driver_data and use it as a
struct mvebu_pinctrl_soc_info pointer.  The soc info is not stored
there: armada_xp_pinctrl_probe() passes it as platform_data, before it
calls mvebu_pinctrl_simple_mmio_probe().

On 32-bit ARM, soc->nmodes then reads the pctlops pointer of the
pinctrl_desc embedded in struct mvebu_pinctrl.  With the usual 3G/1G or
2G/2G split that pointer is negative as an int, nregs is negative, and
the loops never run: the MPP registers are neither saved nor restored.
With a 1G/3G split, nmodes is positive and the loops dereference the
first bytes of the device name as an MMIO address.

Use dev_get_platdata() instead.

Fixes: 12149a20b863 ("pinctrl: mvebu: add suspend/resume support to Armada XP pinctrl driver")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pinctrl/mvebu/pinctrl-armada-xp.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c b/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
index 8bf51bee221b..ee2d8c54ed89 100644
--- a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
+++ b/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
@@ -539,8 +539,7 @@ static struct pinctrl_gpio_range mv98dx3236_mpp_gpio_ranges[] = {
 static int armada_xp_pinctrl_suspend(struct platform_device *pdev,
 				     pm_message_t state)
 {
-	struct mvebu_pinctrl_soc_info *soc =
-		platform_get_drvdata(pdev);
+	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(&pdev->dev);
 	int i, nregs;
 
 	nregs = DIV_ROUND_UP(soc->nmodes, MVEBU_MPPS_PER_REG);
@@ -553,8 +552,7 @@ static int armada_xp_pinctrl_suspend(struct platform_device *pdev,
 
 static int armada_xp_pinctrl_resume(struct platform_device *pdev)
 {
-	struct mvebu_pinctrl_soc_info *soc =
-		platform_get_drvdata(pdev);
+	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(&pdev->dev);
 	int i, nregs;
 
 	nregs = DIV_ROUND_UP(soc->nmodes, MVEBU_MPPS_PER_REG);
-- 
2.56.1

