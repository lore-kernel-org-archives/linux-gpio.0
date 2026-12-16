Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430361;
	b=glRYQUH9ABDDwOCDfBNOlbNu2uhEirK1wYy5EnYcuPtQ9FgATBLUydad6ZfexIY7HVh1
	 DdMiy8Hcyrl2NYuyarX9sdObecWRyvikFVjVhuy7196RGim7X0+vRwlmhrZ72pmeVouCi
	 hBRi9S3FVyqFftKH6gzgLkuk+P4qwb4qJZ0odiaiuODgz7dhr0mQ8c4iL95Ps/dppM7gT
	 6ho27ySiumRgmbry3+zSc0U/eZewFb0QobJz1beaAXXN8EqcYbmVd/cGRGuX8Yeq7S31l
	 AyQ4SZrFGcfQkOoUvHkmgMt9hdTk3SIGvYuZ+X4OpdZjCysRcC73HB7VQ2oOfpbRM3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430361;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YZ4aKhQf8yfKgmIE5CdgsHCc2Yq8up+bdv7GkA3n6P8=;
	b=Qjt/kTkHxv9VTSTX+uW6nJ7z9NjSvr3MTp+QDuMTj4D0BpWDy6dX1IJ7w+GtjnTn4iQI
	 XWoZSRQtcHEj9VGkGP+JOB+DLBV+zEO3ka9Da0AN8DANx40gjHwGMH8BS9uZJtUPdBY2g
	 z//Zo7FBSn4/NDJfQo7IOSeeUABDviw1BzhYqG0TrugArtgQuPhiNk1noLkkP8YLiYDNT
	 MZwYA7OnGDv7rtap+aW1qZET/2yuN5qv11Dx2o5gsTESJgpK3i7W8oock5EY1862C5Gg/
	 6BI+1cnyh6OlnZTi2iIuKeZUvGKHJDkeP0j3j9N8wFT4oDL8MnMxpyKV5Q9Ltt06cpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XvFIHv1b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6DC606A32D;
	Wed, 16 Dec 2026 14:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XvFIHv1b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93EF81F01567;
	Wed, 16 Dec 2026 14:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430361;
	bh=YZ4aKhQf8yfKgmIE5CdgsHCc2Yq8up+bdv7GkA3n6P8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XvFIHv1bznaVUELKr1EL455YX9RhZvtldxPHUCVbnVBr+Ux49Q5/qIML8QrX5CvfY
	 JFLXMHKBXc1NyXC/JF30WYmsxcynV7CW5NcgZoibxcI3o0HylmXfDbYMvLUEpD4BT8
	 cTLbrGkx8aH4qSX/U/OB+wDce/aBztjz1f/Oy6C5XWcC9PTnSB0Aa9hYe/CI9AqoYi
	 QcznEl65hA8bE7TNrj+p/ycFZf8MVPGe0L4ye/EoyZGEQVcod3m772wGH5PIZ2sZgL
	 hzgQ+567cBrcWp9HLK+GbtGrtAjreiCHzjx1yshsviFqZiASPIpwmn6sw83uTWnegX
	 PAmwmu6qBcypw==
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	David Laight <david.laight.linux@gmail.com>
Subject: [PATCH v5 2/4] pinctrl: berlin: add optional pinconf support
Date: Wed, 16 Dec 2026 21:52:04 +0800
Message-ID: <20261216135207.18344-3-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216135207.18344-1-jszhang@kernel.org>
References: <20261216135207.18344-1-jszhang@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add pin configuration support for newer Synaptics SoCs. Support bias,
input enable, Schmitt trigger, slew rate, and drive strength. Drive
strength is expressed in microamps and translated through the SoC's
selector table.

Use the generic pinconf DT mapping and cleanup helpers. The generic
mapper preserves the existing groups and function mux mappings and adds
group configuration entries when pinconf properties are present

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
---
 drivers/pinctrl/berlin/Kconfig  |   1 +
 drivers/pinctrl/berlin/berlin.c | 279 ++++++++++++++++++++++++++------
 drivers/pinctrl/berlin/berlin.h |  18 +++
 3 files changed, 246 insertions(+), 52 deletions(-)

diff --git a/drivers/pinctrl/berlin/Kconfig b/drivers/pinctrl/berlin/Kconfig
index 548b9005d3cc..70458def2f00 100644
--- a/drivers/pinctrl/berlin/Kconfig
+++ b/drivers/pinctrl/berlin/Kconfig
@@ -3,6 +3,7 @@ if (ARCH_BERLIN || COMPILE_TEST)
 
 config PINCTRL_BERLIN
 	tristate
+	select GENERIC_PINCONF
 	select PINMUX
 	select REGMAP_MMIO
 
diff --git a/drivers/pinctrl/berlin/berlin.c b/drivers/pinctrl/berlin/berlin.c
index 9337de1973af..6afb382f0139 100644
--- a/drivers/pinctrl/berlin/berlin.c
+++ b/drivers/pinctrl/berlin/berlin.c
@@ -7,22 +7,49 @@
  * Antoine Ténart <antoine.tenart@free-electrons.com>
  */
 
+#include <linux/bitfield.h>
 #include <linux/io.h>
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/of_device.h>
+#include <linux/pinctrl/pinconf-generic.h>
+#include <linux/pinctrl/pinconf.h>
 #include <linux/pinctrl/pinctrl.h>
 #include <linux/pinctrl/pinmux.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
 
-#include "../core.h"
-#include "../pinctrl-utils.h"
 #include "berlin.h"
 
+/*
+ * DS: Driving Selector
+ * IE: Input Enable
+ * PD: Pull Down enable
+ * PE: Pull Enable
+ * PS: Pull Selector
+ * PU: Pull Up enable
+ * SL: Slew-rate-control enable
+ * SPU: Strong Pull Up enable
+ * ST: Schmitt Trigger enable
+ */
+#define PINCFG_DS_10BIT		GENMASK(3, 0)
+#define PINCFG_IE_10BIT		BIT(4)
+#define PINCFG_PE_10BIT		BIT(5)
+#define PINCFG_PS_10BIT		BIT(6)
+#define PINCFG_SL_10BIT		BIT(7)
+#define PINCFG_SPU_10BIT	BIT(8)
+#define PINCFG_ST_10BIT		BIT(9)
+#define PINCFG_IE_TO_SL_10BIT	GENMASK(7, 4)
+#define PINCFG_DS_8BIT		GENMASK(2, 0)
+#define PINCFG_IE_8BIT		BIT(3)
+#define PINCFG_PD_8BIT		BIT(4)
+#define PINCFG_PU_8BIT		BIT(5)
+#define PINCFG_SL_8BIT		BIT(6)
+#define PINCFG_ST_8BIT		BIT(7)
+
 struct berlin_pinctrl {
 	struct regmap *regmap;
 	struct device *dev;
@@ -47,59 +74,11 @@ static const char *berlin_pinctrl_get_group_name(struct pinctrl_dev *pctrl_dev,
 	return pctrl->desc->groups[group].name;
 }
 
-static int berlin_pinctrl_dt_node_to_map(struct pinctrl_dev *pctrl_dev,
-					 struct device_node *node,
-					 struct pinctrl_map **map,
-					 unsigned *num_maps)
-{
-	struct berlin_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctrl_dev);
-	struct property *prop;
-	const char *function_name, *group_name;
-	unsigned reserved_maps = 0;
-	int ret, ngroups;
-
-	*map = NULL;
-	*num_maps = 0;
-
-	ret = of_property_read_string(node, "function", &function_name);
-	if (ret) {
-		dev_err(pctrl->dev,
-			"missing function property in node %pOFn\n", node);
-		return -EINVAL;
-	}
-
-	ngroups = of_property_count_strings(node, "groups");
-	if (ngroups < 0) {
-		dev_err(pctrl->dev,
-			"missing groups property in node %pOFn\n", node);
-		return -EINVAL;
-	}
-
-	ret = pinctrl_utils_reserve_map(pctrl_dev, map, &reserved_maps,
-					num_maps, ngroups);
-	if (ret) {
-		dev_err(pctrl->dev, "can't reserve map: %d\n", ret);
-		return ret;
-	}
-
-	of_property_for_each_string(node, "groups", prop, group_name) {
-		ret = pinctrl_utils_add_map_mux(pctrl_dev, map, &reserved_maps,
-						num_maps, group_name,
-						function_name);
-		if (ret) {
-			dev_err(pctrl->dev, "can't add map: %d\n", ret);
-			return ret;
-		}
-	}
-
-	return 0;
-}
-
 static const struct pinctrl_ops berlin_pinctrl_ops = {
 	.get_groups_count	= berlin_pinctrl_get_group_count,
 	.get_group_name		= berlin_pinctrl_get_group_name,
-	.dt_node_to_map		= berlin_pinctrl_dt_node_to_map,
-	.dt_free_map		= pinctrl_utils_free_map,
+	.dt_node_to_map		= pinconf_generic_dt_node_to_map_group,
+	.dt_free_map		= pinconf_generic_dt_free_map,
 };
 
 static int berlin_pinmux_get_functions_count(struct pinctrl_dev *pctrl_dev)
@@ -177,6 +156,201 @@ static const struct pinmux_ops berlin_pinmux_ops = {
 	.set_mux		= &berlin_pinmux_set,
 };
 
+static u32 berlin_pinconf_to_8bit(u32 val)
+{
+	return ((val & PINCFG_ST_10BIT) >> 2) |
+	       ((val & PINCFG_IE_TO_SL_10BIT) >> 1) |
+	       (val & PINCFG_DS_8BIT);
+}
+
+static inline int berlin_pinconf_to_10bit(u32 val, enum pin_config_param param)
+{
+	u32 bias = PINCFG_PD_8BIT | PINCFG_PU_8BIT;
+
+	/* Both bits set selects a mode this driver does not expose. */
+	if ((val & bias) == bias &&
+	    (param == PIN_CONFIG_BIAS_DISABLE ||
+	     param == PIN_CONFIG_BIAS_PULL_DOWN ||
+	     param == PIN_CONFIG_BIAS_PULL_UP))
+		return -EINVAL;
+
+	/* PD shifts to PE and PU to PS. Pull-up also needs PE. */
+	val = ((val & PINCFG_ST_8BIT) << 2) |
+	      ((val << 1) & PINCFG_IE_TO_SL_10BIT) |
+	      (val & PINCFG_DS_8BIT);
+	if (val & PINCFG_PS_10BIT)
+		val |= PINCFG_PE_10BIT;
+
+	return val;
+}
+
+static int berlin_pinconf_group_get(struct pinctrl_dev *pctrl_dev,
+				    unsigned int group, unsigned long *configs)
+{
+	enum pin_config_param param = pinconf_to_config_param(*configs);
+	struct berlin_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctrl_dev);
+	const struct berlin_desc_group *group_desc = pctrl->desc->groups + group;
+	bool enabled;
+	u32 val;
+	int ret;
+	u8 conf_bits = group_desc->conf_bits;
+
+	if (!conf_bits)
+		return -ENOTSUPP;
+
+	ret = regmap_read(pctrl->regmap, group_desc->conf_offset, &val);
+	if (ret)
+		return ret;
+
+	if (conf_bits == 8) {
+		ret = berlin_pinconf_to_10bit(val, param);
+		if (ret < 0)
+			return ret;
+		val = ret;
+	}
+
+	/*
+	 * For 10-bit pads, SPU only selects pull-up strength when PE and PS
+	 * are both set; otherwise it has no effect on bias.
+	 */
+	switch (param) {
+	case PIN_CONFIG_BIAS_DISABLE:
+		enabled = !(val & PINCFG_PE_10BIT);
+		val = 0;
+		break;
+	case PIN_CONFIG_BIAS_PULL_DOWN:
+		enabled = (val & (PINCFG_PE_10BIT | PINCFG_PS_10BIT)) == PINCFG_PE_10BIT;
+		val = enabled ? 1 : 0;
+		break;
+	case PIN_CONFIG_BIAS_PULL_UP:
+		enabled = (val & (PINCFG_PE_10BIT | PINCFG_PS_10BIT)) ==
+			  (PINCFG_PE_10BIT | PINCFG_PS_10BIT);
+		val = enabled ? 1 : 0;
+		break;
+	case PIN_CONFIG_DRIVE_STRENGTH_UA:
+		if (!pctrl->desc->drive_strengths_ua)
+			return -ENOTSUPP;
+		enabled = true;
+		val = FIELD_GET(PINCFG_DS_10BIT, val);
+		if (val >= pctrl->desc->num_drive_strengths)
+			return -EINVAL;
+		val = pctrl->desc->drive_strengths_ua[val];
+		break;
+	case PIN_CONFIG_INPUT_ENABLE:
+		enabled = val & PINCFG_IE_10BIT;
+		val = enabled ? 1 : 0;
+		break;
+	case PIN_CONFIG_INPUT_SCHMITT_ENABLE:
+		enabled = val & PINCFG_ST_10BIT;
+		val = enabled ? 1 : 0;
+		break;
+	case PIN_CONFIG_SLEW_RATE:
+		enabled = true;
+		val = !!(val & PINCFG_SL_10BIT);
+		break;
+	default:
+		return -ENOTSUPP;
+	}
+
+	if (!enabled)
+		return -EINVAL;
+
+	*configs = pinconf_to_config_packed(param, val);
+	return 0;
+}
+
+static int berlin_pinconf_group_set(struct pinctrl_dev *pctrl_dev,
+				    unsigned int group, unsigned long *configs,
+				    unsigned int nconfigs)
+{
+	struct berlin_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctrl_dev);
+	const struct berlin_desc_group *group_desc = pctrl->desc->groups + group;
+	u8 conf_bits = group_desc->conf_bits;
+	u32 mask = 0, val = 0;
+	unsigned int i, j;
+
+	if (!conf_bits)
+		return -ENOTSUPP;
+
+	for (i = 0; i < nconfigs; i++) {
+		enum pin_config_param param = pinconf_to_config_param(configs[i]);
+		u32 arg = pinconf_to_config_argument(configs[i]);
+
+		switch (param) {
+		case PIN_CONFIG_BIAS_DISABLE:
+		case PIN_CONFIG_BIAS_PULL_DOWN:
+		case PIN_CONFIG_BIAS_PULL_UP:
+			if (param != PIN_CONFIG_BIAS_DISABLE && arg > 1)
+				return -EINVAL;
+
+			mask |= PINCFG_PE_10BIT | PINCFG_PS_10BIT |
+				PINCFG_SPU_10BIT;
+			val &= ~(PINCFG_PE_10BIT | PINCFG_PS_10BIT |
+				 PINCFG_SPU_10BIT);
+			if (param != PIN_CONFIG_BIAS_DISABLE && arg) {
+				val |= PINCFG_PE_10BIT;
+				if (param == PIN_CONFIG_BIAS_PULL_UP)
+					val |= PINCFG_PS_10BIT;
+			}
+			break;
+		case PIN_CONFIG_DRIVE_STRENGTH_UA:
+			if (!pctrl->desc->drive_strengths_ua)
+				return -ENOTSUPP;
+			for (j = 0; j < pctrl->desc->num_drive_strengths; j++)
+				if (pctrl->desc->drive_strengths_ua[j] >= arg)
+					break;
+			if (j == pctrl->desc->num_drive_strengths ||
+			    pctrl->desc->drive_strengths_ua[j] != arg)
+				return -EINVAL;
+
+			if (j > FIELD_MAX(PINCFG_DS_10BIT) ||
+			    (conf_bits == 8 && j > FIELD_MAX(PINCFG_DS_8BIT)))
+				return -EINVAL;
+
+			mask |= PINCFG_DS_10BIT;
+			val &= ~PINCFG_DS_10BIT;
+			val |= FIELD_PREP(PINCFG_DS_10BIT, j);
+			break;
+		case PIN_CONFIG_INPUT_ENABLE:
+			mask |= PINCFG_IE_10BIT;
+			if (arg)
+				val |= PINCFG_IE_10BIT;
+			break;
+		case PIN_CONFIG_INPUT_SCHMITT_ENABLE:
+			mask |= PINCFG_ST_10BIT;
+			if (arg)
+				val |= PINCFG_ST_10BIT;
+			break;
+		case PIN_CONFIG_SLEW_RATE:
+			if (arg > 1)
+				return -EINVAL;
+
+			mask |= PINCFG_SL_10BIT;
+			if (arg)
+				val |= PINCFG_SL_10BIT;
+			break;
+		default:
+			return -ENOTSUPP;
+		}
+	}
+
+	if (conf_bits == 8) {
+		mask = berlin_pinconf_to_8bit(mask);
+		val = berlin_pinconf_to_8bit(val);
+		/* On 8-bit pads, pull-up does not set PD. */
+		if (val & PINCFG_PU_8BIT)
+			val &= ~PINCFG_PD_8BIT;
+	}
+
+	return regmap_update_bits(pctrl->regmap, group_desc->conf_offset, mask, val);
+}
+
+static const struct pinconf_ops berlin_confops = {
+	.is_generic = true,
+	.pin_config_group_get = berlin_pinconf_group_get,
+	.pin_config_group_set = berlin_pinconf_group_set,
+};
+
 static int berlin_pinctrl_add_function(struct berlin_pinctrl *pctrl,
 				       const char *name)
 {
@@ -286,6 +460,7 @@ static const struct pinctrl_desc berlin_pctrl_desc = {
 	.name		= "berlin-pinctrl",
 	.pctlops	= &berlin_pinctrl_ops,
 	.pmxops		= &berlin_pinmux_ops,
+	.confops	= &berlin_confops,
 	.owner		= THIS_MODULE,
 };
 
diff --git a/drivers/pinctrl/berlin/berlin.h b/drivers/pinctrl/berlin/berlin.h
index 7e7096842eda..78cb52c08a64 100644
--- a/drivers/pinctrl/berlin/berlin.h
+++ b/drivers/pinctrl/berlin/berlin.h
@@ -20,14 +20,32 @@ struct berlin_desc_group {
 	u16				offset;
 	u8				bit_width;
 	u8				lsb;
+	u16				conf_offset;
+	u8				conf_bits;
 	struct berlin_desc_function	*functions;
 };
 
 struct berlin_pinctrl_desc {
 	const struct berlin_desc_group	*groups;
 	unsigned			ngroups;
+	/* Increasing drive currents in microamps, indexed by selector. */
+	unsigned int			num_drive_strengths;
+	const u32			*drive_strengths_ua;
 };
 
+#define BERLIN_PINCTRLCONF_GROUP(_name, _offset, _width, _lsb,		\
+		_conf_offset, _conf_bits, ...)				\
+	{								\
+		.name = _name,						\
+		.offset = _offset,					\
+		.bit_width = _width,					\
+		.lsb = _lsb,						\
+		.conf_offset = _conf_offset,				\
+		.conf_bits = _conf_bits,				\
+		.functions = (struct berlin_desc_function[]){		\
+			__VA_ARGS__, { } },				\
+	}
+
 #define BERLIN_PINCTRL_GROUP(_name, _offset, _width, _lsb, ...)		\
 	{								\
 		.name = _name,						\
-- 
2.55.0

