Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798223868;
	b=Tk/AVrtlZakOjGOEt+5VPoYQ4ul/bwdM9yOQwHN/vtuSxRr8DhX3zRz9bvPP9fBH8N5X
	 XiUoo14HCoORw/sBSVprFX1xq2m2f+ZXI26V/wKrwgO/7eSOEK1DwgK2F5gEbFa8C18Gg
	 CBYQIVWy0bge9DOePrkJo+dA7ycAsZTXKlny59xlWD5H37gOMGYs5O9Xs0fQ5QKCSYqYS
	 GFKpp2EEaqa0CO3cZn3u2swIHtol+xOhSSNA12NWIfHro7k6TMhJjCNuqnBComNe933Xa
	 Qo+HirbpON0v9DHD7X3mTqShxyo94cT6oK95r7L2x/oZoHYo+M/YOvEDdEt70iOkj3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798223868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uc9nCtiLB16wvWNnaSIeMKcqgaJvxaSPCanF+U6i3x8=;
	b=1s6nPF5W0Oc4CRT4L46O6KUaqVCSa5Wrlpt0KV6WZhVABiESCfkGtIPv+CkiPkP7RYnF
	 eVkA1dLE+K6tTkqWyrBSWGJ8PNsTkE3tIcDX+CTKveeRQHwCy4+ICKVFqGBOc8gb3wEIV
	 ZQHFIjYfeuHhwuex9vDxRbbQeYyUMYQIPjA4Ef3WEFCDVyIfkb/QClgHfz9VxSB5FsRHt
	 j/oeAtYsJBAt/gYhHIuxDFIhKEp8SVV8QvuZoBjx6g8DXc6atWunJ/wt/+ZHp6i47YhRz
	 Rsw03RULeUfW1vNF9WdNB2/zY+Pwa4aZPIH5Z1smCtnpBW6yydRQSewsIWtR7DRi4Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h85KrtRB;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBEE606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 18:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDBEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h85KrtRB
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso1973667f8f.3
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 10:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798223866; x=1798828666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uc9nCtiLB16wvWNnaSIeMKcqgaJvxaSPCanF+U6i3x8=;
        b=h85KrtRBnUX2d70Jy+yJY9u82jliADPl3mL4RmXIaCLo2jtijpQPQA6X3JytOPgqoy
         eIM0DVIe7NGwbyno6AOD8qQZDWbi/8PIeUwqj7/flJ/bLX6K5p08W/kdwzWROmPH+o5J
         S+CotXt5+LMqOetfUPxQu14M6zwPcHEpKWBUjjXU1PrTr66ucXE+H00dXPpogmSoeNXB
         HVHuQ+kLl+hUrqEXW39+MGshUEvkBUgkBtKEk00+Czvx0xsFzQDHO+QUhIF1qYl7V2Cf
         S5DHAGErfHH+e/rwat38KTc3PxH2bb3JdXI5/yOe0QPtjiAbxxwNJslI1PJXUYQ2/p1o
         E8Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798223866; x=1798828666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uc9nCtiLB16wvWNnaSIeMKcqgaJvxaSPCanF+U6i3x8=;
        b=kFKHTezCxeAPbEcaL3Tq8I0RUSKNcPXVewaqj6VJUqA5V/NF1ML8nl7Q8ahuhMpagq
         F/hoMJOc3RoVk2xCCE/UYJDp1l4ED1Xzw9ivT83L7E68Y9I+1yur80T4yQ+cNUr5zBJV
         WPq7VRptUIgBuG9HQFwx3f+9XHA0pQTwLsKX45ovjYkdiisN8hwczcVxuv7GWNOZuZrd
         T9J/hcqgsmH1hK0ELF2Wd/vfjFiw5Wm+JW31TEXqIIxUSPNa8FmwuITv6oHZdWXdTsXe
         qdxkYt6qCD9aR1hgiHJ4Ok1ALj3r9I0zqW1kJCz/KKSj1NnfK8X+O/zNx+XA1OBO9THj
         kjZw==
X-Forwarded-Encrypted: i=1; AL+hErEleRRfSGDRurtbOo3GqOG2MOrriahmLqcdheVySonMZfPbsQA7vovyqWlsUQqnD2JyL0VKfcgbkwgG@vger.kernel.org
X-Gm-Message-State: AB4q+uEYPcoOl6zK/S1KDvIyi2rRF2mbdkvavoRR7zc0GjH0VEGrXb3w
	mqnd94Yn1J7Lg0WwT/cHDsVtydIRBqIR07yBbMFPCXFLmNWk3pF+bPmm
X-Gm-Gg: AZFdTZf33e1XPjmgKBn5GR0SwqwiHOGAdKL76UIBi3lER+eP1oAOKUVW/eu8ELiUywT
	nBtCMT021QxJZnhy2X1zr+mPUrsw/2RAoBgZdEN19KVBcKVdKyEtVPSOCq6hCZ5tG/ked6Rrobj
	lpUlEgu7IoSL5OE4EimsfNrV+0Ef/sb10JGckaRBRwHdS5VL3ZqvzRoB49ByjhKdjtnG8PIDpW2
	4Qy6VW/6Al9nPppDRSJnA8JY4Amvaa+OcAQ66p5mQ5komet4V/jYu1vl6mN9rWU9ExlM1nbVh0R
	v6Dcq6ixJtbnU15SZ8j6W7NnB4HZhUv2rxT5+0NL/kUrigDXT1ila9pgkzPlbQmuXqO9J9+1S+9
	Z6Ay/gCFqyqZr8hNztjFR0fMI+0HOuYTGgqrv1IlszxGNcRrgWkfgzlLI3BIyMr33iXHUPQ1HUt
	ufCgtnVDG9uK1SzGgIDAt+50hdW9bBCBcYkbszpyskvI2Pp2RQ+pLdz8uYaK0ujnpr8rffNwqAs
	/Y39moFabwXd56JvQIUYqYf0KPLvyG7H//oRJGyDfpls5q+MQIw6nHIUkITbB39t1Uv9sKRhiUM
	N2FpYC/PfqFQOIVwarPxEiPTzB3aMe5D0auy2BFsGTf6QePOiEPV5OQJXJuSYy++e0lZKsFoJYf
	ByxCZqnXR6iUGstKEUY8wMLRVVYs+QlHVuDU=
X-Received: by 2002:a05:6000:3103:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4effe8b8d6bmr22407664f8f.37.1798223866244;
        Fri, 25 Dec 2026 10:37:46 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:fc8e:8753:f467:f494:bc6d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm13119646f8f.2.2026.12.25.10.37.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:37:45 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v10 04/10] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Fri, 25 Dec 2026 19:37:22 +0100
Message-ID: <20261225183728.805928-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
References: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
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

Removal clears KP_ENABLE. If a replacement is detected before
the interrupt is serviced, both accessories can have microphones.
Checking microphone presence alone then leaves detection disabled.

Check the volatile enable bit on repeated microphone detection.
Keep held buttons on an unchanged headset. When restoring detection,
clear the old button state and discard pending key bits that may
belong to the previous headset. Use the same recovery path for
failed enable reads and writes as for accessory read errors.

On a Yoga Book YB1-X91L with additional bias handling, a swap in
s2idle left accessory status at 0x0a and KP_ENABLE clear. The
stale key and I/O error cases were exercised in software.

Sashiko flagged the pending key latch after a swap. OpenAI Codex
assisted with the code, regression tests and commit message.

Fixes: 2880fc877971 ("ASoC: add TI ts3a227e headset chip driver")
Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index 8e56a75842551..efd401a2107de 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -351,10 +351,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 {
 	bool plugged = acc & JACK_INSERTED;
 	bool mic = plugged && (acc & EITHER_MIC_MASK);
+	unsigned int setting;
 	int ret;
 
-	if (mic && ts->mic_present && ts->phase == TS3A227E_ARMED)
-		return 1;
+	if (mic && ts->mic_present && ts->phase == TS3A227E_ARMED) {
+		/* Removal clears KP_ENABLE even for a four-pole to four-pole swap. */
+		ret = ts3a227e_read_state(ts, TS3A227E_REG_SETTING_2, &setting);
+		if (ret)
+			return ret;
+		if (setting & KP_ENABLE)
+			return 1;
+	}
 
 	ret = ts3a227e_disable_keys(ts);
 
