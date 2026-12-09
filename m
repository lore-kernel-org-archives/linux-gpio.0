Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829573;
	b=a8zyy5piFrXKNGZc+ULrBYzVBhgDu00wYC4IihJV8KWnD7by1dr0LCc8OfN2N41swIVF
	 kPwXiZAfpDLQVHae0gVWVLr7uSWLKaorM9tXpnF/VAjIICRxXwhXJfwhJcKKMp7P6//fr
	 2yQ5R1Qa+//wLPuKplqn+4IYiVbwFjowXlkKDUzdB4I8uFrGmq+hbbQtZCvfzFzehou/u
	 j15ltMK5kA/H01QR6QS9CeoUbhi7o68moYQkP9w6YDdTFKqyZtZHyTVCn02E18qLRsRCK
	 mgiPZABgNExKLp24eOOQ3XAnCLdLVnXbhgNsyeCVoWGoDhAOPZQ/ioHdCzz/pV3UW7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829573;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AtJ5R5CIQLHsRrcXojEj8mZlyOiiQ0506W8TLeEtj2Y=;
	b=skAviGXAljYHB7gSvTmrOGzkBmcqDNrryqORCC8KvrGRPdT8fswpaVXjSw66wOfmpNV8
	 /pLzNb0n9eKtPj8Ahf4OPaCkqVtpgYBKHiocINpHUlDSc/EqeiftyWbKceKY5PKZEdiEk
	 +IYXZ6wT8OotLyZ7vs6guXUi+qUOHI4hxEmVJiuIHi3LnHuithxBLJwSbQjYEEfYP6lMP
	 Q/8LbZh7N4SbZkE4T/RIphEV+4FIfFoO/7BjTHLwtjm+AtUNodqILosYOO2ohbi8ugLkn
	 IP+z4lKY0ynlGsaEyk2CG4toTVpiZqQuvYFKUk3DOqG4aOdM3cx2wVaD10M1UHDraVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OFsLGjM7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="M/AMmiK+";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED465606A330
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED465606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OFsLGjM7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M/AMmiK+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EdmZi1658297
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AtJ5R5CIQLHsRrcXojEj8mZlyOiiQ0506W8TLeEtj2Y=; b=OFsLGjM7DEQ6bMqG
	5Fiqyq9mA1RMmYTn0sdWP/0vmxTa1teFQV2D36+rGaHSKo8Bk1w/KmaK+qdN4zuw
	4Bq+qU4pI5z3bKq19cRmN1PXdHTTFC8TD9rkS0nmIoEl9z2eQfsbS4BSPSAWWgwj
	DvAIMZhJzZeBtoQ49fh88zk7jHgkIY43EEPoXSi5NdYQqdxsckf3l6oQj5r60Ap9
	FpW4F4hScNcIGtXcYvqUVAA3YCB+qk7H4HQfdvPkj4mCNP/8sC3LdCvqyw7j3D9W
	wKXPv6JR3r9kNY5hn77gGOuR3gSt4YQLrd147AF59/PGIWWLmjV/MwO7r+p24Bjj
	fU3DsQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv86te-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:31 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f040f23f98so319272e0c.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829571; x=1797434371; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AtJ5R5CIQLHsRrcXojEj8mZlyOiiQ0506W8TLeEtj2Y=;
        b=M/AMmiK+v5PbQK+Xi+uB1YuAoiRnH7fzTjfN7l4ESWKJQIofd7FYcOR5DLl6OFsUQs
         Q6vGkAlpydApeol0m8IPcYhwyeM6jXSP7q9iVHhY9Xd1ISCWQhe4CfGSOg9J4LwEn+Y9
         w/IcFkLWQKtK1iP/7ATXe5Mg/bOpVfngN/Xrl1xJ8RpdGK75RnKcrVHJtBu9fvCNBbC4
         4CyzohDtv7msC2QFJRpWjo66XGLzrB8fpmOi4RrD5rPxepM5/jqI87wdj28KmRk2J/3g
         A4/YHWBBnbPZqvIo3q/IMA6SM+1oFTHfW8W6JCBF+DZ0lMwupnEJQ8AJ92G3uq66iRXg
         ej2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829571; x=1797434371;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AtJ5R5CIQLHsRrcXojEj8mZlyOiiQ0506W8TLeEtj2Y=;
        b=oWCk1jy4LKSMxZGl8nWkwRoJ+1D+dy8UPOpKyCa8yvU7xkc3bJX1VpX0vREexZSrVR
         wJ5wH+lXMbRy2jxIwAnShF4w15dXl1UxTkOhNWnkzkexkY24zlkhI1AfBKjztz6Z3XZ9
         rq5iAM41g8Aa32ZpeUeXX5ncMuQ9cQaRPa8WFj9XLDTX9GWpZyOLhoWCpfjpTDwlljOq
         oUsauEDpJdxNN2xkUB/9thuD0z0bmKAOuS41q4YztCbjvrkRyN3Ba+QMMuVmwL+Tbv5p
         AjtIWS+8ruPfqLRKqEGKn+XKm7b6Uftigx1uIdCV+ZRppuZODknsgOepeEcUldl+R9y4
         aKuw==
X-Gm-Message-State: AB4q+uG7VAYo91pmKueWOvlhg59uAyZYfbwtX8tq+9LuJXRmQ4vULpP3
	Ko/ZO3fIlYLhS9aFXRpWvw0e+cEQxNs+pEtRF2KW3Sp+WOcdEitUCpSyw7czMrnRe6FxhkEP4EF
	8GRbvrXKPRFkwT67qgqpzQ6V85CsjbMq/d0fgIHTM7JxlmLkFcAm6HlftpZ4dTtdA
X-Gm-Gg: AZFdTZeQfxIyifZ0F0+H5jR9Zc/v6h2ocE3nBNF9ZL3I6Sl4VCgiu1S1TGdhjP5Zuki
	22IB3cnTG3CjElboZxwwNSzAQGMEpG4sCMur5dleAQLPuI710dYy+1S2YB6BPVF8pGemP+w1GYx
	k+vFUFegr/5pEOX+67wFftVFcYW7DbXn8oYONK7PA08fAJiQN9+7/lBY2oTw4z7W9Simhux07G/
	XMUWIM/1LHBenmi0ODlx21mgp2zKJtMcoSSWGz88YdLJ1DTRwYUduG7aU+xe/+0+1xyjB+VIc/f
	QAeGmsQMkoPNr/vPRSTqpTcrduhK/DiBwWEdxOhvMShZiFTtQSWD0feZDw2d36AITTzrd+Iz2PY
	uuicxFg8L+M3qxO08Gk90G7sjUq4A6UikFkS1ZrghKTUH0h4bs1VQsLXYvCjxzEbL2+sejFUoz3
	ztjlX6TdZOh6TDINSfplt6kPUnnAnq3yLzc+wjh0AYuqhwjhv6IC2S3tnKXLLPSGo=
X-Received: by 2002:a05:6122:e445:b0:5f0:52d8:1b8f with SMTP id 71dfb90a1353d-5f0532ca393mr782120e0c.9.1796829571113;
        Wed, 09 Dec 2026 07:19:31 -0800 (PST)
X-Received: by 2002:a05:6122:e445:b0:5f0:52d8:1b8f with SMTP id 71dfb90a1353d-5f0532ca393mr782061e0c.9.1796829570566;
        Wed, 09 Dec 2026 07:19:30 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:29 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:47 +0100
Subject: [PATCH libgpiod 37/38] tests: gpioctl: don't lose edges in the
 slow client monitor test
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
Message-Id: <20261209-gpio-tools-fixes-v1-37-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5046;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=DZCBnmJed2ZxUUzUi4ldnluVYzUa9uf96/wmsor8Lgs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXFAWZnAOREYoKr6ah6M3LlItTt6L7c8semjy
 4ocoTRg4vWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxQAAKCRAFnS7L/zaE
 w+l+D/9lD7dq2Z0l1CZ16LFzFYJgxkCxdsdVnDMAfmEwAs1dvJK6ysMt5bksihwvfBLR58ZyML1
 IlDUq5tZeVZW34hePiiU49aDROG4zKhrkPQmiVj8U7RUAlkZlJcqahLxGVBwRkldEgNtYyvg9UB
 iSxVfGMTE/FJgJQP7BRGOORW75E2VncgqMkNXAxd0aasxlln8XRBXXqKacfR6M6DgfOaxGmdfFL
 ejoCt9R9VMPTLebAzwV1D5dI3CzXJrOdbwwnAUFSgzlv9JIqgZD2aVwosr9V2LrOqISnJxGSc/v
 p3RUHB2W0lWJemFdNvLhlDdcABhhsJYp0/SzT2zDSEV2gYzgFksaLTv2b0eF9ybP3Xn7W5IXstN
 Gnh+mUNJR+KiJ4IbnDxuehqdIZ9+luv01JDm9fNDK9N7+SleCTz1s7c663b9kwJk/zpIphSXKZb
 3mpswc0YfKsythignUMcr42uBbfPnvzzdd1PhUDM6VQTMKwe0sWfxmnzGUaQuJnjuE4enYHhHWf
 tNRN8rvqfkiMI27Papy8YWz5LQ619ezpkTrwsDVVGXnMsXBvj99zp9MZAwhKSF+qPPmxxxKE7Cj
 ACG6FGcPuNXpHOpMNHS+mxZZDQhaTBa2krFuGiIwfPN9izVBrNGEWB23ZojJFymXFXoK1KeKI0t
 /O5zD+x+MJMrlvw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXyMwX7Eyopdj5
 46XL3no1q2+FAZ045tJZdKITml+sPK7GLYGrT5BHOI6nqhy7M0ooF+yhkLdu3G8bbCSC/laWowq
 RIR3iiU+SyJI0uH/fqiy3EoYgoHQ/qE=
X-Proofpoint-ORIG-GUID: MIxsXfL4Q_EWhRhqgbxrWORrBINbQfnZ
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b197183 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Ui0x4oMm_iAj3VFWUa4A:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-GUID: MIxsXfL4Q_EWhRhqgbxrWORrBINbQfnZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX8LsC6l2TwsPA
 p0qh0NwQZVqCMDMWyVGX1Xycht935FYlq1TR4q8DYPgwAnF6dvXzQApEYF10b9gXiiXLWGpN9+1
 lApdfWWAjUHMkz0OJG8VSr4YufS2qsn95vGrmmLQK7GfMj8T5x3q++Qpu3OBFFD01sChBuxcdFI
 e/KEfsBnpkXZf8a31RMSHlr+Pj8rsR6DRrzq3P16w6OUf1TauPhsfKwCFUS+X+EXrdHfMQs4j0/
 3w7FTSLq6Wb9r20Y0ez5fMLLUPuY5caC9CraBse7TCnGlBO+yAGsF+0arW7NjVum8MrMEZqqOl5
 ruVGRD5DVbDXlSZNv3tJOL1BNQSHDpWtAnkhv7bosqlmOyFzp1bPSTmJm9pEazUB5M7YAg+J4gX
 4a7bK7E+0g/pTEpTvlLeSVeAZ9SONE1dhYXm5PNLYmESVoZZ4uz9PLT0oZFdx9dxZjbZKmMmqHF
 yTFiDKBoUNJALM4bIHA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

test_gpioctl_monitor_slow_client_keeps_events() toggles a simulated line
100 times as fast as it can and expects at least 60 edge events to
reach the stopped monitor. It fails intermittently, more often under
load, with fewer events delivered.

The events are not lost by gpioctl: gpio-sim delivers its interrupts
via irq_work, and interrupts triggered before the previous one was
handled are merged into one. Under load, even gpiomon monitoring a line
directly sees as few as one event out of those 100 toggles. The test
can therefore neither rely on the number of events generated, nor
detect events being dropped by the server.

Add helpers for reading the number of times the interrupt of a
simulated line fired and waiting for it to reach a value. Wait for the
interrupt after each toggle so that every one of them produces an
event, and expect exactly 100 of them to be delivered.

Fixes: 462f13dcf959 ("tools: implement gpioctl")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tests/scripts/gpiod-bash-test-helper.inc | 56 ++++++++++++++++++++++++++++++++
 tools/gpio-tools-test.bash               | 27 ++++++++++-----
 2 files changed, 75 insertions(+), 8 deletions(-)

diff --git a/tests/scripts/gpiod-bash-test-helper.inc b/tests/scripts/gpiod-bash-test-helper.inc
index c55317c0c6a57d81542bf9e2f550729a8ca0cf39..805a1d2a4d7fa25e7b91b7be6aa442c10c6038bd 100644
--- a/tests/scripts/gpiod-bash-test-helper.inc
+++ b/tests/scripts/gpiod-bash-test-helper.inc
@@ -158,6 +158,62 @@ gpiosim_wait_value() {
 	return 1
 }
 
+# Print the number of times the interrupt of the simulated line at the given
+# offset fired. The interrupt is identified by its offset only, so this fails
+# unless exactly one simulated line at this offset has an interrupt handler,
+# i.e. is requested with edge detection.
+gpiosim_irq_count() {
+	local OFFSET=$1
+	local IRQ CPU_COUNT FOUND= COUNT=0
+
+	for IRQ in /sys/kernel/irq/*
+	do
+		[ "$(<"$IRQ/chip_name")" = "irq_sim" ] || continue
+		[ "$(<"$IRQ/hwirq")" = "$OFFSET" ] || continue
+		[ -n "$(<"$IRQ/actions")" ] || continue
+
+		if [ -n "$FOUND" ]
+		then
+			echo "more than one requested line at offset $OFFSET" >&2
+			return 1
+		fi
+
+		FOUND=$IRQ
+	done
+
+	if [ -z "$FOUND" ]
+	then
+		echo "no interrupt found for offset $OFFSET" >&2
+		return 1
+	fi
+
+	for CPU_COUNT in $(tr ',' ' ' < "$FOUND/per_cpu_count")
+	do
+		COUNT=$((COUNT + CPU_COUNT))
+	done
+
+	echo "$COUNT"
+}
+
+# Wait until the interrupt of the simulated line at the given offset fired at
+# least the given number of times. gpio-sim merges interrupts triggered faster
+# than they are handled, so wait for each one before triggering the next one
+# if every change must produce an edge event.
+gpiosim_wait_irq_count() {
+	local OFFSET=$1
+	local EXPECTED=$2
+	local COUNT _i
+
+	for _i in {1..200}
+	do
+		COUNT=$(gpiosim_irq_count "$OFFSET") || return 1
+		[ "$COUNT" -ge "$EXPECTED" ] && return 0
+		sleep 0.01
+	done
+
+	return 1
+}
+
 gpiosim_cleanup() {
 	for CHIP in "${!GPIOSIM_CHIP_NAME[@]}"
 	do
diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index ea42bf8c83b6564c42b3d4f647798854d07f0777..2094f58012cc93640b5e4dd287103c2f3ae6ad8a 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -5688,11 +5688,17 @@ test_gpioctl_monitor_slow_client_keeps_events() {
 	gpiosim_chip sim0 num_lines=8
 
 	local sim0=${GPIOSIM_CHIP_NAME[sim0]}
-	local out="$SHUNIT_TMPDIR/monitor-keep" pid count i
+	local out="$SHUNIT_TMPDIR/monitor-keep" pid count base i pull
 
 	run_prog gpioctl -c "$sim0" request --both-edges 3
 	status_is 0
 
+	if ! base=$(gpiosim_irq_count 3)
+	then
+		fail "unable to read the interrupt count"
+		return
+	fi
+
 	gpioctl monitor --banner "--format=%e %o" request0 > "$out" 2>&1 &
 	pid=$!
 
@@ -5704,22 +5710,27 @@ test_gpioctl_monitor_slow_client_keeps_events() {
 	# This many events used to overflow the socket buffer and get the
 	# monitor dropped. Now they fit.
 	kill -STOP "$pid"
-	for i in $(seq 50); do
-		gpiosim_set_pull sim0 3 pull-up
-		gpiosim_set_pull sim0 3 pull-down
+	for i in $(seq 100); do
+		pull=pull-down
+		[ $((i % 2)) -eq 1 ] && pull=pull-up
+
+		gpiosim_set_pull sim0 3 "$pull"
+		if ! gpiosim_wait_irq_count 3 $((base + i))
+		then
+			fail "no interrupt for edge $i"
+			break
+		fi
 	done
 	kill -CONT "$pid"
 
-	# gpio-sim coalesces some of the quick toggles, more of them under load,
-	# so don't expect all 100 but more than the ~50 that used to fit.
 	for i in $(seq 50); do
 		count=$(grep -c ' 3$' "$out")
-		[ "$count" -ge 60 ] && break
+		[ "$count" -ge 100 ] && break
 		sleep 0.1
 	done
 
 	kill -0 "$pid" 2> /dev/null || fail "the monitor was dropped"
-	assertTrue "too few events delivered: $count" "[ $count -ge 60 ]"
+	assertEquals "events delivered" 100 "$count"
 
 	kill "$pid" 2> /dev/null
 	wait "$pid" 2> /dev/null

-- 
2.47.3

