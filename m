Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911110;
	b=H27pYMufgQuziXxN+bsge734QH+iwXZrVexEbsB4alnKQ8N5UiT+B020ZABjiWZJlQxb
	 fhgfiOLQrXMDBk/Iu6/fffo3fluuu0Tlzjyuts2Zneg5fR3+fj998Lt4Rpk+Jt2hZsr5J
	 lFzqkTL5qxE9q3olfPRSLu8d9B1RKVLEFcoZkin7q11IEa96/i/MwDyHsJFK0fflaYegK
	 4O3kwRe6fFg4esDV5909s607VLxRF0o4ALESzRmmnjY6Tq19rvWMlMYuDqZ9YRvD9b4ca
	 WKXYgvk0/8HMLuDexjzduEH5cERXsZQpaew7td8Vtumx6kDU5OlWXlNls19tiYKOH2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7lPi0KxMLIPUr5WoKCOazOl+vDJqjdA4RgBNd8KBUh0=;
	b=jckDwF8K3/gEDc18db9komg2deZ5iTFpSpEVg7fhFmnkBkTObJHepzFzjpzC4sCYMp6I
	 hd5oicBS/OeguMqpqYQ40GVh0f6fNTDtwoHp9gl9+4LrvkgtQe086qSRLCbEPPjhidNAl
	 2fxnnIMibGRg6ecvlOZK7DNSUY9qx+zBYJpxu0yyL/ck2AU8paMWW2ix6NHxY9nLeE0nJ
	 FAxlXbkSFEUo9fLTIG/dFypbG07xn61Ipdo42ln08Z2mts8WSc3qpjzDgYmFGPXvucrZJ
	 pEDQSe80/TfsDSlw9vzBjvsQ2uh8qGRCc8aDMwnmilE0qfpEdh6LhE6lfNQ8hPDVj4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8yMW8Vd;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DA1606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6DA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8yMW8Vd
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc20334795so6212005e9.3
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 05:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911108; x=1797515908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7lPi0KxMLIPUr5WoKCOazOl+vDJqjdA4RgBNd8KBUh0=;
        b=s8yMW8VddLLRrup36LjbmZg/ELFGiEhq262MFUZePkOL5tYT2XbriN5bVp1XtyvDdA
         oQIfbLEqvw2v85mXXhoVh7JdYvD8Usm1TqFXB6P+uJTbt7htV//5pbibyBCz+t8mE9Yh
         B79IoIwlTLzTrHPi9ZBFOSbo6BhtrLzWAzQo2mezAItQfYIz3bl71yL+rV5UAvBht9u4
         nNQIZG9lgrFmzvIVob2B1vkrfMoRsSteIxKhjgnO9EA2ovBBN1ka/hphUSChbI1GDdFW
         fM9qX76k2XtUQdmhmrYlfNn2ApdpK/BZzVhxFRmV8Hqi2FHfpZvOvWshZ9j2ePTdRQ0M
         cR/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911108; x=1797515908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7lPi0KxMLIPUr5WoKCOazOl+vDJqjdA4RgBNd8KBUh0=;
        b=qS2J64DYTdUBPQJckZ+sdQC5vGRdm+PK0cXh9W4C3AxL3yZkEXF9sLCVjt3sKu4n/p
         MLLtAb0ZaQQ3kbKfOoL9AM2Vxg8pz3B3cvWGocNGEyxZi3ISbQumxHFNuymDjQzd8YGT
         4qIXEWGyjHcyBIneM5ylLRW6poEjDdRaDS/l0rA1cXY4OTGUY3P6xFlfyA2X3m1VbE4E
         Wg+NIW059BYtaGOKLQLMYJbFyfVk7eERJPBuaiokdSMY3HpSXS96sJAr1QeYPeqEUHbu
         2SaRPp/yvsL8CD7TCoNY6GdPPoMlxk6ysxLmScUTLS6kbe8X2jXkrLERRu4bVZ3jm19K
         qKmg==
X-Forwarded-Encrypted: i=1; AL+hErEdx1StqUSI04d2lilYeNPAdvs0Ct/FJIOgoumz7vDLnpQeNPS83YnPNIV2g0pz2p6BswBa02hUReNR@vger.kernel.org
X-Gm-Message-State: APuU4Z/X4mLWu0BHtC7CJeni3Juxc3+DF5uYoqRZ7AZ7Ypbwoc8lQyHL
	BLHc0lzqJ2A8iybh2NQ6mqe3biOl7HRv0W7UlEfMezWpJ97um508gdS7
X-Gm-Gg: AZFdTZcEUjmr4cD1JVbh5WoZhJtY9gTzgsr3h1BXNLUuc3bTVXZceDQNsh0iSvhVn1w
	buDwneEAnWL/F5LG4B+9vOegBpWl+FOScvy2QjKJ2pXEf42YgU+jxFfhHZkrO6oR5OoQhxXWNYn
	j72i+84LtmkhaUiRnkN2GGmnVAqLnvYy7X+WrHuu9E7S8BZK3XD2KHhNvRNDJbvfOxVPZlKbh77
	UN+SldIxldyMjyV5+p3i9YUOnc6ZPy7Q1JQXHsdw/mF6qH8bztMCnVnPPbkKIYDOLmCJAeIGbQl
	FkuqEJrZNyniq6aCKvFDfz7PqTh9ms/7Y6cgVICWYYgcJI01IaVFObofDdPTjv2wVnjqi1qZv/r
	W5gNVO2vr+bX7e+CGsx8lh8xDpuOUjC/oN6Hlf9NymBOWSgPLiW2gRqh/a0v/VZkhwBrlyTYAvl
	uJQXptvheUmt0Y2Uq8bSiAYAJaaO5GtSa2JbdMs0q9pENwiQmdTEXgD63CiWRiIITPcAZm0b8UP
	rxNblBHTC6e1AS5tGdq0x/249I7gTlQAE1urhQlgj+2CHHlcBr7+e1rgt3WERj3rWUhcB8T3kag
	Kn/iYCodmkxRJ3icL7Emj2lbL0BgHdluG2wx6xVJ26HpDHAJ0yYWgz/HH34tU1nN0CqSPT+D0cm
	cWIk=
X-Received: by 2002:a05:600c:8718:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bc0ed3ca47mr119331945e9.32.1796911108308;
        Thu, 10 Dec 2026 05:58:28 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([128.77.115.158])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc22d52ecbsm26185425e9.3.2026.12.10.05.58.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:58:27 -0800 (PST)
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	elena.popa@nxp.com,
	cosmin.stoica@nxp.com
Cc: patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 1/2] ASoC: wm8962: implement GPIO .get/.direction_input callbacks
Date: Thu, 10 Dec 2026 15:56:26 +0200
Message-ID: <20261210135627.1031-2-laurentiumihalcea111@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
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

From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

The WM8962 codec provides two GPIO pins: GPIO5 and GPIO6, which can be
used as inputs. Implement the GPIO .get callback to allow consumers to
make use of them. Also implement the .direction_input callback to allow
consumers to set the pin's GPIO function and direction to input using the
GPIO API (instead of gpio-cfg).

One important detail to remember is that the .get callback will not
function correctly if the input pins have debouncing enabled and DBCLK
is not enabled. In particular, for MR-NAVQ95 where GPIO5 is used for
headphone detection (LOW = unplugged, HIGH = plugged), what would happen
is the get() function would always return 0 even if the headphones were
plugged in. This would happen whenever DBCLK wasn't enabled (or, rather,
when SYSCLK wasn't enabled since DBCLK should be enabled automatically).

We might be able to get around the aforementioned limitation by force
enabling SYSCLK before reading the pin's state. See TODO from the code.

Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
---
v1 -> v2:

* as discussed with Charles, implemented direction_input() callback and
moved the offset check there. As a sidenote, since we don't have
get_direction() implemented, user space tools might initially report all
GPIOs as input. I believe this shouldn't cause any harm.

---
 sound/soc/codecs/wm8962.c | 70 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/sound/soc/codecs/wm8962.c b/sound/soc/codecs/wm8962.c
index 1832685aca40..8023ac36c83b 100644
--- a/sound/soc/codecs/wm8962.c
+++ b/sound/soc/codecs/wm8962.c
@@ -3505,12 +3505,82 @@ static int wm8962_gpio_direction_out(struct gpio_chip *chip,
 	return 0;
 }
 
+static int wm8962_gpio_direction_in(struct gpio_chip *chip, unsigned int offset)
+{
+	struct wm8962_priv *wm8962 = gpiochip_get_data(chip);
+	struct snd_soc_component *component = wm8962->component;
+	unsigned int val;
+	int ret;
+
+	/*
+	 * only GPIO5/GPIO6 can be used as inputs! Note the difference between the GPIO
+	 * index and the register offset.
+	 */
+	if (offset != 4 && offset != 5) {
+		dev_err(component->dev, "Only GPIO5/GPIO6 can be used as inputs!\n");
+		return -EINVAL;
+	}
+
+	val = (1 << WM8962_GP5_FN_SHIFT) | (1 << WM8962_GP5_DIR_SHIFT);
+
+	ret = snd_soc_component_update_bits(component, WM8962_GPIO_BASE + offset,
+					    WM8962_GP5_FN_MASK | WM8962_GP5_DIR_MASK,
+					    val);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+/*
+ * If your input pins have debouncing enabled, then make sure DBCLK is enabled
+ * before using this function! Otherwise, the value returned by this function
+ * may not be correct!
+ *
+ * TODO: can we work around this limitation by force enabling SYSCLK before
+ * attempting to read the pin's state? Is SYSCLK's source clock guaranteed
+ * to be configured by the time this function is called?
+ */
+static int wm8962_gpio_get(struct gpio_chip *chip, unsigned int offset)
+{
+	struct wm8962_priv *wm8962 = gpiochip_get_data(chip);
+	struct snd_soc_component *component = wm8962->component;
+	unsigned int val;
+	int ret;
+
+	/*
+	 * we are forced to resume the device and bypass the regmap cache for the
+	 * read operation. This is because the GPIO level could change at any time.
+	 * Remember that the GPIO registers are still marked as cacheable. This is
+	 * because the configuration bits and the GPIO LVL bits share the same registers.
+	 */
+	ret = pm_runtime_resume_and_get(component->dev);
+	if (ret < 0) {
+		dev_err(component->dev, "Failed to resume device: %d\n", ret);
+		return ret;
+	}
+
+	ret = regmap_read_bypassed(component->regmap, WM8962_GPIO_BASE + offset, &val);
+	if (ret < 0) {
+		dev_err(component->dev, "Failed to read GP%d_LVL: %d\n", offset + 1, ret);
+		pm_runtime_put(component->dev);
+		return ret;
+	}
+
+	pm_runtime_put(component->dev);
+
+	/* mask is intentional! We (ab)use the fact that GPn_LVL fields share the same mask */
+	return (val & WM8962_GP5_LVL) >> WM8962_GP5_LVL_SHIFT;
+}
+
 static const struct gpio_chip wm8962_template_chip = {
 	.label			= "wm8962",
 	.owner			= THIS_MODULE,
 	.request		= wm8962_gpio_request,
 	.direction_output	= wm8962_gpio_direction_out,
+	.direction_input	= wm8962_gpio_direction_in,
 	.set			= wm8962_gpio_set,
+	.get			= wm8962_gpio_get,
 	.can_sleep		= 1,
 };
 
-- 
2.53.0

