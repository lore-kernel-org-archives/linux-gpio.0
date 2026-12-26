Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298444;
	b=MWe8QeQNuYNu4VM3jzhu/CSV2dxhUdCal7aUz19c/YQgVufA7Uijtr+wa/SXJ7vjSZKa
	 94/NFGMsqK6f0vAVb3H9gAuqk03tchj/Zq0bfMFAOU4cmuyzvtT+cZxAyyDE3gZOq8lSF
	 NstwGxqa10X5SlJkxEsALy8J0hozakWWRWnvr7BYQDlrVB1ETE/xQ56Q5XXfr9T94dEOO
	 JNy+IHmGnBgd4JdZCB/1nRz2kDLuvzwURLZhHLDF+nadgUXV7YqeFt2ipwnsqqW3aMGtZ
	 sskz91BlMFn8vBIQR8SBkNclenqsCLJScvf7rHFy6FDpFskhHIl6mReE/wQLOvqtS/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
	b=XCOs6wwgpIAlFrQdi/ogyY5F1F1e32lagiSclr2U8WrbTJFVcKnZVpEwfg+adLykcRTj
	 OsMt5S1fwgLxvlaoOENe6iIsY9AHbG6jBG9P5c3C0ORet0ckEEYmRk6t25u8uk+sQgUXx
	 /rnFqjQa8glG52IiIuKvCynKJ/MpdMBHiyStSahMZMau4QKMPilSIt0jkw78M5aErGLyn
	 D1m+aSWFdFAp/uIlj79xKgVDQzwTJgwmk3eLplCOixxXunAXOHGzFxR/AgO4fABZEWmvk
	 83JiIWhihaWGfT67THl8G4BIP0TkrQVnoWNCw7Lye7X6wUynSpjGna58g3g+Z8TY3vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eE9lUxcQ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE52606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 15:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE52606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eE9lUxcQ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso755227f8f.3
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 07:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298442; x=1798903242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
        b=eE9lUxcQRKf99R6W9hC2LMK9MGfuXdsptzvXXTSvKDVLMOhDboRZeSVASgH5hJJlve
         P5Is07r2WCu42EroxbA30HO1QgM86snJw3j+ZYFAVfLYEUlvKcW1SUKtUSuD1fps8sJj
         C7zAhROahfibGA+h8N2KiaqBKGNSbK7ZJJXi+CX+/2eHAI0oQGJTPBQvnrVKHEo8OQ3D
         BYwI7nqd+vLIAJgJQPWUxUZDoR8c8zpNwbaQK9eXogFiGZ3JNeSRZ0Gm2PrNWithL8Bd
         puyADuC89Vuf20//Gi2rJvUbGXZxOBtittXqaggN3yZQbiAozjBUp2ddWypsqDHILaza
         Cknw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298442; x=1798903242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
        b=lwp6kYEu9/n48Mtp0H8MM7LLA2WADyAiTtvjfsnlTv3l7wb0VNqyZiCnDKJ8OKOBYM
         xkNwjRwA5jzwUyhLm++fTSkclLU9paHF5udO6NTlZSaer7U81hA0/a2EFnTNBrFDDWL/
         zbYVS5uWfGwirgh5omP2eo3CwfW6D6FfNL7fzX2pXVuk5kI5PEbuMgXLVXLNhm9KWStT
         xCrO0jtVPGWM7QVhzYctgW5cgsz1lh/+A7bKwgykOuoZYnDIbZvt1Zht01ut+wqUwEj4
         gDJ0WI1FY0aZd+ib+fX6NYzkSBfIJFzPmwHtp04wS6Z1kmOTOAvftkPIGut77XcCXhHG
         Plwg==
X-Forwarded-Encrypted: i=1; AL+hErEanSFGkgWs8cnEpy23TiDMPrGZ2noixECoWoIEelZwSkVhc6EdSsx3hcJ90DFzrKADqaa+875JizTd@vger.kernel.org
X-Gm-Message-State: AB4q+uG0HSZg1IYJfRfwycVK4qckNRFm1DHrzuj3nNaCWgdiU7lzms8p
	SQmQe8G65a2E2syp0oS5wIfc8zED8otxKRa23SKeuRsXL691T5W2MWDO
X-Gm-Gg: AZFdTZfC0rIYCt4H7WsHezkOtiC+HQO/vxXtolcDB+2lZ3bCPaAZTeZ9A1MoUZdM5hT
	0EarjRbJqBOq/AmsVxfQXZ9qJ8tJwI/QsGXJpG7jXsk57PJ5Scmh+semzKqqcoElZic1z9SlEqF
	o0KchQ1VjdJPvIml5kQyNkGiNSogu9gOvVuPGMzO9HfhQEiV1Xdw48p5c4bfeSI4nZ2MLYLZ6GO
	dM/dw9dqUyPoWPKJ9aXXvNkegYxW4w3EKWlcxFsHaLjN2T1mijk7oVkH3/6TGnZHwdneHn4F6TM
	ZJtfHP+c88JY0aSbbuOw5ODzqpN6Hs2LJyk5/ViQVcvvqNlXEl2RnBucNxAo1xd0C6/POD8zJLg
	JYvlCB38csMEkJ03Eb6/d42jMNnU1nxyU8MYIn5u2bimCSrYLJpf9Skl4FVWecTTNHeApthulF8
	t/uFhRkRJufx/mGHqOxAJZa+U6ibdlqWNeU20wu+jj1uPjH1MNfG47E8y1u9cl4/xju6gEbAjgT
	pLsOnKBORnoeh76zfJs0tRwj4IvXtIhAG8TdVb147uqFgearceOjQ+dO64jlORBgzlXv27aOGey
	lus57BwylcdoZMe1DzVPbN7M9R1wxZbho3XbkguzhKvbuxVW0omiaUBCj6+emkwdyJuIdO48oDt
	S7sbmKQd8fwShcOCAONhVa7JX/mAXhhgvFQ==
X-Received: by 2002:a05:600c:8b85:b0:4bf:320e:f87 with SMTP id 5b1f17b1804b1-4bf320e1018mr18891315e9.11.1798298441720;
        Sat, 26 Dec 2026 07:20:41 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm583017355e9.7.2026.12.26.07.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:20:40 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: Markus.Elfring@web.de,
	lgirdwood@gmail.com,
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
Subject: [PATCH v16 04/11] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Sat, 26 Dec 2026 16:20:20 +0100
Message-ID: <20261226152027.1039334-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
References: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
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
index 7567182846a1ae30f08fe684988eac29c44de3dc..ec1ee8699723cce7666d8ab4e33bff049f8a7e49 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -347,10 +347,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
 
