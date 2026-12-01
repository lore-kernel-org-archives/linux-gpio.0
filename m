Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141010;
	b=CTqClStg00SLdhiIB3eQuoF7siz6CdqO5qOUvBCDDp6rJ7ammkCxKBFcqb5L1AZmLXsI
	 3XTKmTk6lukvBaXX5dwTmYfAEOZITpS48OWuzcwQ+7CuZw7racYm2bttOqp2ZOSwkTSqv
	 6+4Amwag9Nes1yVneJ3MtfmKyUE6w2vRzDjX0E5FKJGdas2it+v0KMEuAfSwr0In1lUqO
	 m/oiAMMXtcaC6US62Kb6Co5YsMo2q3HXah3qbcBXcl+/KWWIfe5aBwVSlBlpZ6LFp7aBD
	 uf+MF0rWqf3zOyzcteat1UUrUjaSOo4Tx0BlUhWzKDPF6yTT7iCy1xG161fcF//eXpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141010;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Hw88tAFDEARbgT8GshkRhlz1I6zv8+2Hhvfvs6S59nQ=;
	b=I3UmtkaGskyTr+tFwLguc7dsaiwbQqRJZc8Gazq9fXmREohvMOtxG5Gx2RAy6gFyAOOc
	 eZ0U5kZrGbo95ZN3zr+94qIHdiXTEmmmn/22WeWUCWW0bowzy3MJFI9uHBqct8jNclWIh
	 gyHf4L2SJtOcG4aFlODoQB++3J01v7c9bozUTfgUqmGrlxBPD32OhNzgGmASEJ0FmJlvF
	 VeFwAtc2rEHKDteRQjeCylzI7WnhzwPqUEvql+bAm64entbIrL6m0Z+JYJesrl7cZAKG7
	 N8veKFGgJ0DD+GghuFXxFWiPG2MzCG6KjR4iUayyGKO0bUL/m8n0j6rXy1vUxPzF8zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3EHB91C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bxPHoTu5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AA6606A329
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 16:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6AA6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3EHB91C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bxPHoTu5
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6mi11575205
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 16:03:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Hw88tAFDEARbgT8GshkRhlz1I6zv8+2Hhvfvs6S59nQ=; b=n3EHB91CmgjlZKAF
	05noXP/iV9sec+BJbXloJeUKczpr/teoMHazwAe+gDl61pcpfqShHOIo/YIxdz+r
	/HL/67rdPbwr4oOOWrJ1CoQgftGLyLCTWeZWcl2xFvyi/A5i+ToC0XyNLo85nauO
	TY7EV9P52OIyBNzjiBqPM3pJ0+eu5wvKSWxMJl8aAbcBaOJnVus7xy5fKTRZ/Hwm
	F/a9vTBoujN09Eho4uePWWSeRjhUxAZa8ULqaxABmjkP5X2Kwxas0lqtGlse5qoX
	l9K/66PRm8FEgx4a31CIN0JsEF/Yhz4x9kARHIF3FiIsli74zgX6B1YE8kdF8x/F
	Tnra+g==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa2295e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 16:03:28 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71b16539e0dso7913736eaf.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 08:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796141008; x=1796745808; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hw88tAFDEARbgT8GshkRhlz1I6zv8+2Hhvfvs6S59nQ=;
        b=bxPHoTu5nvgISiTe0Tz8V5q2rrKIhny81EdxlGKufTr5Ifcv8AHpZSyYd9eTVuwnxc
         wfXoUlKvoJRnJcuIZmTGnU8PQIszHh3HU4/v+hyQAUMkWxJ+mNN5A42O6032eIRxFV0J
         gHGDcQnQEP3biUp+1BCx87s9wmGIaU+JX5e6TR2Vj4SIy0nTF7R4HQ1weS9No0nGRpbl
         +uQhPxgnJDBzXHtnY48p8yL7K59gyiRV70WFeF9QKFbQaepvnTRXUge86VZ7O1zYaQf0
         Uxmz+17hBcPnn1Oe0qO4ke5G1X37z5xhWJVcqsenO99hM4LGeZB+E9JQZv05uFEniTOI
         6CyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141008; x=1796745808;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hw88tAFDEARbgT8GshkRhlz1I6zv8+2Hhvfvs6S59nQ=;
        b=gOWbPJ/1wMWz5t/aIqZN5iJr0l2+lgzvJI5FO9IOvCco0lOVqbvO3fmWNlsCRHeGUr
         D4tprtNDk2Yjja8MrZmq2paAW8cI0no4XYPC42LcJ9ddJQZOZbIabelM74L9/0I1Ikbl
         zVjjkNwPbo4l2IritCeCph48ukU5v90CL7TkwFRYSDekttpDK7UxWHQlQS2sKdjQssVD
         mRpoTz2bXMxDGm3KTaZ92LbdTacTA2tCbpSg1NFLu1Om1S4SC8ZNJmCajXJe1kttxkjz
         Siw2nfpHwO6M/ZbKFCPiezLKJRjMN/84xnvEzL++JaYN1NaS4Tj1GCgH/UgovgqnJzxB
         tLaQ==
X-Gm-Message-State: APuU4Z8F8vIfYKxopNNQdpVtsczlumzisX8dZJubcywIvaSwywVDXtAJ
	7LHh/v03tdRFx+atjBjF3f/h6qKuvFbifmLzr8wSkHQdH7Ljoh+C8FgNgZQjBR2wIinJ36cnqRT
	gqMGcATp4zW7n+aRTLJ/Xka5n+0aQlMtIPJfAWWgaK0WP8PW/g7L5rYBlZJNYN+UNxbgIWisF
X-Gm-Gg: AZFdTZfY62L+wqLx2AGTX+WMYzRJUC/T252p3VjFgaJdC/Y4lKWCStEZCnvNR870Cd7
	1cuWBU7gu/JObJCPxOb+0U8EfxbCX6lyv52v95HxI6UiIz2rNqZ+Y+FdEGsZYN2gVCXtBOff6W5
	sHTB672tqn5Dr/X8AYs3qBEtiAZYOeiOTOdtFLATIsKXK6pgOsBeduwbPZP+sfyTUOCIlBcbnoK
	tEzLZRYUv8sZEKJuTiSdMdGu2XerGHgIOs0+jwttUFiTjftpbqsgBMFnR26O/rY4Txcn+3QOwgV
	H5wwGBwv9qQKx0EOEcE1cSWbdsHk/4frFrui9QtxcS7L5KK1kO0x4R5vBt2M5jKXI2x6n+zUCWx
	X5ujcRxgqW6l7OQR4eML/aU50Pd1S4mK7bkMknY9T2sSxtuPq6lC9YZVt8ueyiO1P0diB3R3f7w
	2db3FhKnOSbcIgZob0foO91Nwh3IKfbzwaMnogHJ/vpHJjfrD+uqtn2vvgvb3wM+U=
X-Received: by 2002:a05:6820:a64c:20b0:71a:ed81:a2e4 with SMTP id 006d021491bc7-71b392943c1mr22599488eaf.12.1796141007738;
        Tue, 01 Dec 2026 08:03:27 -0800 (PST)
X-Received: by 2002:a05:6820:a64c:20b0:71a:ed81:a2e4 with SMTP id 006d021491bc7-71b392943c1mr22599335eaf.12.1796141005838;
        Tue, 01 Dec 2026 08:03:25 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad644140b5sm68163833f8f.17.2026.12.01.08.03.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:03:24 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 17:03:12 +0100
Subject: [PATCH libgpiod v3 5/6] tests: bash: provide a helper for
 disabling GPIO sim chips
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
Message-Id: <20261201-gpioctl-v3-5-569754d2229d@oss.qualcomm.com>
References: <20261201-gpioctl-v3-0-569754d2229d@oss.qualcomm.com>
In-Reply-To: <20261201-gpioctl-v3-0-569754d2229d@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1713;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=znXBpZ362cXXSeJKknrf1K3UaofB8wjnNn2X4kc3IaE=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDu/Cmv92qIs81zdUfMxAdJ6xV/eejsNyTFphg
 qhRvWCRUViJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7vwgAKCRAFnS7L/zaE
 w2iVD/9EeAmstKiFctTyM+UH2HSzjk31ghuAN29MGDgu0Mrtbfy09PjoLTyAqpLwMgeu4aP7Su5
 3MtUfuttDmX2uCFNDa+nExbSgUCkd7q1mw3FUfx2vGWQGvbMftSVes/xcmH9juXu4FIpxNlnmLY
 zWJFl/+X4+rf1CY+e55WNwLMaD+z0SWMZ7yU7R5Lzg7l7Lh3Pm5VxdJYthuC/UZRbhHv7trVZXH
 qAMiK36NeMnlm2noajgCkVP3ORz4CCMaFGzJkmjH5wxErVaOhw2boLj3iSKc4P9ZdTnNIiEjEaF
 G1ws0TiBGtP2aUaiudO8NObEreDG6Q4H9Mj1heS/D2CH5umu+T8qwcQahtZXqOu9yipa0gecJHM
 Pm/qJ2jUVQr4iV3JXnM2BxPqY60hcJSoqQaXYvsGTR1L/PvTc8dgFsqlEQEV9lXnFV/i02bjqbw
 5wHPHNjT0xac72fwkkr3mOO/5e4AjAfRCorrnI03wF5V/1+sMqPHQCYDGftuWmNRVqm7ZwskmuD
 gg2UygaYMWwH3SX5tKfNQ4cxyvPJ2hrt8jPVAsLMGHHSlQwh0YownW6Ur6v/r4LkjSHhSJdiKvy
 UozGcHB5kXOQi5RpE5fCp8ZHYkHXnB2h5N3cnhzGRrSPahdlSg87Vq1uKUbiNERnS0KatHjNrne
 ry+olPI8m3yNQEA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0eefd0 cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=DQBMy24Z1w_fO_OaarwA:9 a=QEXdDO2ut3YA:10 a=-UhsvdU3ccFDOXFxFb4l:22
X-Proofpoint-GUID: WyN9ZDHy1SmCP5mDnMKZ3ilw7wU2aAz4
X-Proofpoint-ORIG-GUID: WyN9ZDHy1SmCP5mDnMKZ3ilw7wU2aAz4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX288KRSDRrJtZ
 OrFuUC1H+zkRgpA1n0a4kBMfJxq1/3qCY92aKt+qXuRtMAZo2uSW/eSlNDNqjWfOGRnpwzrc4mJ
 x7QPjrUanSJUh2NpGG+9iqSlXWC7gTs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX1c85OxGX/69w
 RBb7yWxKgFBnAXTXO01QLOGOs7XRDsw0E/Pob7eZRHdSJeDda8KS0FJAiKIHwg1zK4UAWRKnwDW
 +RcmA5hskVj0pd9qipYrDwhWCuU019URQecnbQX28XUHrktFB+iTEBOk4pZr5ZkQUU+nHxPLmLg
 c4mjLOALTlGmjLguibS6PnDjCMPMt6tQTS/Y6MCokydPKSzqkuK3jL684vm3ctpx5J5serHTuur
 HUghpB1dvlgrSvclJwaeWGOoPBKKN6OynyVYo4Qf+IrjlszKGjuFYE2pwoMxLh/B6/ngAb0lvzf
 IYbziFQNpiik1fdWB/NdYMrzzcpocQwFpjBFR4k6HxlJIcN9jricuGVxxUJHIrXPf5GA8Akkv0+
 7VqMRlpC8KEaFt5u+OmV/QOyIH9LtbeeFmAGn/LaRMIQLQLEHKCMclkihSZebiykJuiSRCBib9S
 pXv0Suf7A2i4DEO+YaQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

Add a function allowing test cases to manually disable simulated GPIO
chips.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tests/scripts/gpiod-bash-test-helper.inc | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/tests/scripts/gpiod-bash-test-helper.inc b/tests/scripts/gpiod-bash-test-helper.inc
index 6f36e0a0cdac9a51b4fc932a0c30817803e9214d..c55317c0c6a57d81542bf9e2f550729a8ca0cf39 100644
--- a/tests/scripts/gpiod-bash-test-helper.inc
+++ b/tests/scripts/gpiod-bash-test-helper.inc
@@ -17,6 +17,7 @@ DUT_PID=""
 declare -A GPIOSIM_CHIP_NAME
 declare -A GPIOSIM_CHIP_PATH
 declare -A GPIOSIM_DEV_NAME
+declare -A GPIOSIM_OFFLINE
 GPIOSIM_CONFIGFS="/sys/kernel/config/gpio-sim"
 GPIOSIM_SYSFS="/sys/devices/platform/"
 GPIOSIM_APP_NAME="gpio-tools-test"
@@ -99,6 +100,13 @@ gpiosim_chip() {
 	GPIOSIM_DEV_NAME[$1]=$(<"$DEVPATH/dev_name")
 }
 
+gpiosim_chip_disable() {
+	local NAME=${GPIOSIM_APP_NAME}-$$-$1
+
+	echo 0 > "$GPIOSIM_CONFIGFS/$NAME/live"
+	GPIOSIM_OFFLINE[$1]=1
+}
+
 gpiosim_chip_number() {
 	local NAME=${GPIOSIM_CHIP_NAME[$1]}
 	echo "${NAME#gpiochip}"
@@ -157,7 +165,7 @@ gpiosim_cleanup() {
 
 		local DEVPATH=$GPIOSIM_CONFIGFS/$NAME
 
-		echo 0 > "$DEVPATH/live"
+		[ -n "${GPIOSIM_OFFLINE[$CHIP]}" ] || echo 0 > "$DEVPATH/live"
 		find "$DEVPATH" -type d -name hog -exec rmdir '{}' '+'
 		find "$DEVPATH" -type d -name "line*" -exec rmdir '{}' '+'
 		find "$DEVPATH" -type d -name "bank*" -exec rmdir '{}' '+'
@@ -169,6 +177,7 @@ gpiosim_cleanup() {
 	GPIOSIM_CHIP_NAME=()
 	GPIOSIM_CHIP_PATH=()
 	GPIOSIM_DEV_NAME=()
+	GPIOSIM_OFFLINE=()
 }
 
 run_prog() {

-- 
2.47.3

