Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156305;
	b=Q0fklckd5eBvzHjQhI0B/ycMkMy2nLkpwv0+x1pFDlYAk5ab5wV4LkMsXfEQhMHjgzDs
	 IyErLP8nUmVBwkAsKZmfbg/DKp4zQGt1zFewBBTRj0E0+d20N8DvPevIt8OIyv5tdGABG
	 Cn7KhU18zWoKdjFPS0jOfwrBb0wu7xqbNYOe/DgMPbQC17sYdtELJrFLEZTbsb09QI32i
	 9f+6hpZt55naYdgZXtaFNsXXItgBRloqPdLfGAIdjYlq90Dt/+dLPXdxJ4bw3AHBxQZ/Z
	 26ptL/fIei6iictzhN5sxkSokD7vspiHnrEDqBRNUz+gGwupqpEv5sP2cje1lHN2gig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VMD/+joQBA+rnNy8E8bJvaOgffWthE1Guv2oO9Ijskg=;
	b=qL/Y3Ay4/2Nzf7IUZ8ehsu3NQ9inPi0hSmrQiK498GWGNA0gACB05CxOyRH9kiwt8+GD
	 AiKlH5t/i0MIKnT5OcPcaoCWf77M5fwnRTl/BMVRur6TPIJdRoG4kHzQ7klSFi2wpKb+7
	 0Xoh4/7ix86MbGJUXjZkYGETTVZL+zvPLYnyiaYtCt5S/at7S1YXi8FpXQ2Yu12iTiMTW
	 ddEaNXGE8vHy0BVRE2Sn+qOExVwaQcByOlomXKgqm0FuoDlWnp1tL7nzlwE1yQCbiR4Gl
	 /Bwc9WGkDlZ0jcW/hrF2Tm8vALc/FHvV9a3lUO/8NGw/oxxkt+fEEKQ/Qzy7lORgHbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxfbZBrL;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A1D606A320
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 23:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A1D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxfbZBrL
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso25803135e9.1
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 15:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798156303; x=1798761103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VMD/+joQBA+rnNy8E8bJvaOgffWthE1Guv2oO9Ijskg=;
        b=lxfbZBrLwl6yuuL7kwDJnZyDo+rEv9TTXFJtjd8m876113v0egVvGCbOtwynJRPOt1
         U1YAyifiS/WP2T8n9BUeQ5vEV4Zn0PGT1oEsR4gK0VIH3jy6AQB8OdsvHpnT1QOqRbUt
         uS9RM4KQRb2vqfeuszcnNBObLwBFlAQ1MskOJtMzMR+BpYU/D3oOyT4Pu/WMvU6RRk6f
         x2f2qSmtmvUHOJBKeWZaNA5QQ1jRHz3HK59IAGH41MkpXBh0ubIIgmu0z36Zurm8CuQj
         BfQRSwv6o4HS+Xu7IoIF13wD6OQIHysIC0JY5dOAZx1lN7JuYM0mZhiNn73N8b4FL4By
         DggA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156303; x=1798761103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VMD/+joQBA+rnNy8E8bJvaOgffWthE1Guv2oO9Ijskg=;
        b=pguX5BEUOaUzVzLrxUw3ELS4+kNKrmYQkWOnubZzdE5ue2eEWEpfuWeaMm/7MpL/aL
         CzWPCACMdakwJOeij9TApFWBu7E/4oFtqf9Am7hajRJfUBBAa3ljt/20IUsWSt1LSy5U
         BegVgKMm3eXqhZhL2S6SmP5CZTFxzMpw9EN1jUxZqb1lYFO52uYOv9CwXH3bqZ/UiIff
         bRN9tRb0DJ/vc6ikAv5BPZjAt8QTN08+11CJq/CTJd/0uBaqWGx+89F37BOFYGbXf+1I
         VsgUHnVeYmHXH77/PFBycrH6PRA1GR55GdK9bKfSe8nhi+qtzXmqWu2uNMtzffO/7CeJ
         ur0w==
X-Forwarded-Encrypted: i=1; AL+hErGNI67ZANasAe4lstq1qRgxOgD5dwyBdEPKNxINXKGXC50Oc0y9DZlv8ZvFQJs8w7LkoSZUyfmQBBAT@vger.kernel.org
X-Gm-Message-State: AB4q+uHKoLiT1WV/sMXJxr2htN/eN5qJQCsnE0637Q7WhGhs4u+TsXy3
	80DrCUj2hgwg++REwthDcJ5Mt8O+NP7cnLC90Hqx4JvpIMXpEGhtFVsS
X-Gm-Gg: AZFdTZcFHxH2kOpey5ZpJ2Op+jA0DSyklutxW6MvjI83CbBWOmQHYn4DE2/f4Ut2oEh
	+dIg+JL8dMTQ+9hkEnUqwNqUrMJVQ242+ju20rLcryiqFWHpPKRTRvBghNeEtHtc5lD8cA18L6g
	7lEjpt6S5F7wNEMPWMe+C6XZBxGpVeIJsMGAmen0Ac0bnCqFHVxKOJwvLL08DD/4hG/5bYu3V3P
	HdHDQrM7ZFrgEpnanmyubesnU/5iXOdlppL+mTBnlY4kYUxlhkfakAJ+Ks0pdERJ1efCok2yqHX
	bOR5JAxzlBkophKip8RyoPNLbWXZPoPOhpHOpmwZfdRadyr4TnNHC+XAahL4wg7aCej6OQdw3c9
	ugXHOBD6EHfUueR1WScfhEfhANP44f6g/uKVsKkjlgi/24t+Kp4y/WgACwamUE08178iDZNOSf6
	c2Oqqwt0IcgLYhd/b5T947sblNPoAz9zWPJzlWbp6L8sFZQOgq64FT+sMc3s1V2FhlChrw74sRI
	WBkeGLWgOA0TtZ6+UAwex1LAFROgaD80qwTi1BgAo6fqT/SqkJLXrn6phqfEaPzAM6bf41mRceB
	b6b1Ly5EPHCYdLHJp/6b9TLMtaEhXDIzBN3E8t/h9XeSBAJjm5O7JokvTXdqxiQCpKARM1c8SB/
	LEnarPp/w6RMC0fysjTB+/mMHXvytL1MaVXXebLjWJWBR8uuECLWBAoTT
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bdcf8bd431mr160818705e9.9.1798156302974;
        Thu, 24 Dec 2026 15:51:42 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm18208705f8f.10.2026.12.24.15.51.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:51:41 -0800 (PST)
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
Subject: [PATCH v6 02/10] ASoC: jack: Allow button release without changing power routes
Date: Fri, 25 Dec 2026 00:51:22 +0100
Message-ID: <20261224235131.607267-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
References: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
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

A button held across suspend needs a release even if the machine
driver has already suspended the card. Reporting the full jack
state also runs board notifiers, which can power up the microphone
bias and synchronize DAPM again.

Allow a driver to clear its button bits under the jack lock and
report the resulting state to ALSA without repeating plug events.
Leave the normal jack reporting path unchanged.

Sashiko identified the suspend ordering issue. OpenAI Codex assisted
with implementation and testing.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 include/sound/soc-jack.h |  1 +
 sound/soc/soc-jack.c     | 24 ++++++++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/include/sound/soc-jack.h b/include/sound/soc-jack.h
index 3a81d4b8ca8a2..e0a49cab5461b 100644
--- a/include/sound/soc-jack.h
+++ b/include/sound/soc-jack.h
@@ -89,6 +89,7 @@ struct snd_soc_jack {
 
 /* Jack reporting */
 void snd_soc_jack_report(struct snd_soc_jack *jack, int status, int mask);
+void snd_soc_jack_release_buttons(struct snd_soc_jack *jack, int mask);
 int snd_soc_jack_add_pins(struct snd_soc_jack *jack, int count,
 			  struct snd_soc_jack_pin *pins);
 void snd_soc_jack_notifier_register(struct snd_soc_jack *jack,
diff --git a/sound/soc/soc-jack.c b/sound/soc/soc-jack.c
index 05985ccec571a..ba3596af9d500 100644
--- a/sound/soc/soc-jack.c
+++ b/sound/soc/soc-jack.c
@@ -76,6 +76,30 @@ void snd_soc_jack_report(struct snd_soc_jack *jack, int status, int mask)
 }
 EXPORT_SYMBOL_GPL(snd_soc_jack_report);
 
+/**
+ * snd_soc_jack_release_buttons - Release held buttons during suspend
+ * @jack: Jack whose button detection is stopping
+ * @mask: Button bits owned by the caller
+ *
+ * The card may already be suspended. Keep the jack and input state in
+ * sync without running machine notifiers or powering DAPM widgets.
+ */
+void snd_soc_jack_release_buttons(struct snd_soc_jack *jack, int mask)
+{
+	if (!jack || !jack->jack)
+		return;
+
+	mask &= SND_JACK_BTN_0 | SND_JACK_BTN_1 | SND_JACK_BTN_2 |
+		SND_JACK_BTN_3 | SND_JACK_BTN_4 | SND_JACK_BTN_5;
+
+	guard(mutex)(&jack->mutex);
+	if (jack->status & mask) {
+		jack->status &= ~mask;
+		snd_jack_report(jack->jack, jack->status);
+	}
+}
+EXPORT_SYMBOL_GPL(snd_soc_jack_release_buttons);
+
 /**
  * snd_soc_jack_add_zones - Associate voltage zones with jack
  *
