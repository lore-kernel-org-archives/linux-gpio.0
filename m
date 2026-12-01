Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140093;
	b=kNCHFsvo+pl+mQSHeIeRZWUAxZKMo6j7WeSG49leIUeLBsMXz5HdDtt+cGxiV0v2Z/5F
	 qjVQxvIO7yMiuUlICGxXCfy1cpE9EsdcstT5d5UL2DabT6MIrQj2uVS6UAqoOR5LHCQj1
	 Rl+uI+8/4VW6cYc5nQWTRD+9cPLauGsWsooKO+dmXyuVNTrrMQLXM3hKJaUcUjiMzZr1c
	 eJvTiQGTWSJC8zScuw2cYKUfjI7KiSofyPKdYHPommcNNQsYa1a2mpDVKFPcg3p2VrG04
	 /f2GtLb7hU+r/qyD2XcejSRclnVhzwyiVmgJO4Q4MMLNoxdBKiWA7n7Lt2FWK6IIbZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=muHDgdbbUJm8CuQe92hXIYgJE03C+dTL+SaibHjpf9s=;
	b=b4mOP+fJ5SxdLNyZrUTe5ZphaeTwADeTKD7OBVE5U1slJcdCqB8F3KqcK+z1b6OfGnPv
	 09er0BcFsSLkwHeHWBLGpe4RuJNKWx7UWXd+p/V2C1S2h/Mhp1S9W9G8hwrIRxslUxrEY
	 VQtUbLAApojcbIt2iHVzVubVrxFT8i5Xkn8T5tQabcZJoFAwD7Xgt8GuB7kgrYF6UiHCB
	 ZQ0DdaQJEW2crQ+UTQYZj4zzd/luDZ5WP9fWJG+FvtzPQOXGgSt2kdfFFe9Ha5h2F4hc3
	 8lD1v0Th0ZuXPHAo5DUnnfqLqNxeGbKWk/HiGMtGi6RG7Y2tFs6Y3LVA43rpTZThhRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W1GZrEnE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kvtUjNDJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D28606A336
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 15:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23D28606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W1GZrEnE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kvtUjNDJ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7FZR2749886
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 15:48:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	muHDgdbbUJm8CuQe92hXIYgJE03C+dTL+SaibHjpf9s=; b=W1GZrEnEXkJc4P4x
	581aZkFFappzC4njEaTQSbJWjUpEtgukB6LKUQk7qDaLDNGalBIBGo38pFiCYWq/
	9BWBuU1EsmQ+bfXP4T9CtU/OYNgJcw9Cx8XNVw8PwTNMNyLFve/B9bQNmw8GSYeV
	+OY20qRFY3K+LfOtXG36n7Rmtx0JUp0sinNa/Rs9q6ixO5hHzW8sYSNEQX4GsfaP
	sxz/UYGTOpdVYlF45db4lMWvUX5DRrPRyZFuZSTXoLjci5+rjYkwcwvPe641yauS
	s+Rjy6unbTJl3pjSRapQaaDd1C1J4MFYrzG3X1TI9C+5FT3NNvjtFL43Dx83yX4f
	+PjGkw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33gy4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 15:48:12 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495c71055bso1250943385a.2
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 07:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140091; x=1796744891; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=muHDgdbbUJm8CuQe92hXIYgJE03C+dTL+SaibHjpf9s=;
        b=kvtUjNDJ5NMTzOW6Fh8hQasoVwuAxxR+1PBstuFAgxTqX1HgEVY2mdbok2H4pj/1V/
         c2Bo3UtdWEgEdgEYCbOtC8ieYJTvO/cdaXQcqZWOdyCJoyVUgpt1hfUB3tLCz0qb6YJx
         +72e9S/9d8PCwOjHNMpPw7lzzceVAoEydfTrJwEgV38pyGIBOAFIw3maZRSSrRNZ9v9+
         cmtrPdm8+uy6rKYaC0JjZDN2xnhrc4qpixu1TXVdCO/s1odfguYHxhBGsD8UCHbPIbdj
         Wa4WJwyZiFrMR/3r3kT+V0n530RMeN4D4iU9XCSGZbAIOWOt7aZICdylIquFbCRFM0NM
         3txg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140091; x=1796744891;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=muHDgdbbUJm8CuQe92hXIYgJE03C+dTL+SaibHjpf9s=;
        b=ZCfOyt2L/eYYY2OWMfyRd//805dqKB0b9HBX9qW08pb9lcHB20xOyCim9Zr5H51BIK
         kD+z6Suw3R/iOO5jiuG8MEdG/md+lR5oqfnQsbbPPwL7oKwXgUjfQiOAi/zXxF1v1dPd
         Dbcmt0VdA08haNMl5NivHvsqFxvIilNP/z7w7HWkYdaB+Buf/Rzn74aeG2bgRYyT+tkJ
         AqzN8I9zggi0gGd9seay+Ky/MNWARg7uOVTigUiNbPVyd5texbOc9mU8vVUNYQySZB1Z
         jtteu5lZii6Gfwt91CQRoWF3K6JIjICTzn5niU7y1iXMrDLHVyZdNp+GrV5aVeeat+B8
         Xnmg==
X-Forwarded-Encrypted: i=1; AL+hErGannMk3ptNQgTu+oKBxBZvSLEG8ruCEnUxAQQgI6XGLsA6XmygoZy5W6732f+ONmO/P/6SET0wpUyT@vger.kernel.org
X-Gm-Message-State: APuU4Z9GBn7x5eygfSKWrZg6JN5Rs0gD+YHIlcdvp8OjvK9Qic6AVGql
	s9bSEN1sd4iD9bv5JQ/Hk5tsz/BWc+JtYVYw/XqH3EtN01bizq9KrwGKBVokyIuhNq/Hoe70Gwh
	2siCrKXUoOna0jovfjj3RRAcKm8adm2izANRiD7KQx/iT6VCNpP5S63oBVaHdGE5e
X-Gm-Gg: AZFdTZeHpecMuluYnjwoN96Gx1d4hk7e/XOwgKF9Bxjow58rOVM8jU+cg2hnlwaGLP9
	rP+2JY2VaeQ8wdkyBAI+wDJFcPf1ZPkL2Fb7JM0DVv7jDGVLU5iXYxaoRG9QbmX+Reu7Ojgm6oQ
	8GY+f0QIzCEmzM3bzAbhG0o6aXyQAt0IhD+Ppg4a4DrDaCQl55QM3R34h/UYKPty5NzanyAXwcH
	YIevCDtR/YIMWxfZ+hgO/QuFbk/uHrsMtcpsurWmfYiysez42gJiX6gy5gnFKo7i3WVn/aAH9KB
	Uj9/JP282aqPQF67aMXM6gqjXQ7DaVtVJ9tyvDrblMplZXl6Uu02jasQT5p8WG28Zgj94efkDV8
	wJVY09yfYepeQN2clMgdgpy0W3beladvI9YK5qlcYJkZXL86c+YnnuJ9IVTlbRB8VbXt6CCNocz
	91YFZ2flbwa34BtzyIlKRU/EMtNjhP5JrBRTIbdzKtDEnxNFFch73GyrmTvntrr4M=
X-Received: by 2002:a05:620a:a99b:20b0:94a:e52:b566 with SMTP id af79cd13be357-94a0e52b840mr2839618485a.28.1796140091461;
        Tue, 01 Dec 2026 07:48:11 -0800 (PST)
X-Received: by 2002:a05:620a:a99b:20b0:94a:e52:b566 with SMTP id af79cd13be357-94a0e52b840mr2839613585a.28.1796140091013;
        Tue, 01 Dec 2026 07:48:11 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70348718f8f.49.2026.12.01.07.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:48:10 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:47:57 +0100
Subject: [PATCH 7/7] dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an
 off-by-one bug in GPIO count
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
Message-Id: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-7-4cc1a5c7ef72@oss.qualcomm.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1927;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=x1ZRjUigM7oqb0gFhmhLkQmhEH6t/v7ZmE360a/qUpI=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDuwqTABnkoJalaOpSnD02RehAL+dDJEIbKVzc
 bcJrcC+lvWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7sKgAKCRAFnS7L/zaE
 w9xEEACPi3ZC5KCRZqdOplbFZ0roq7UDvZUqfe8D4JIyOZmeN42GoLOVxULfZwAb8I5aHy7oc8Q
 ZZEALfbvT5V7BLMfg91KDwC6E36/QzMldQuSiOLVipK8tP4lKiL/HI9O+A2k6mjM5Re7G2bmtRn
 A6Ij132TqqekQUpU3uLnU1mRL7hs9qcim/XhHoXLxbOcP/G03ZqYQir8gyiozU5Pt3cUtn7uORf
 RURlrtffbfFwjASmRBYraNGmw0y4cxmUqWZ28M8F5uDBdG2W1kb4ZcGtCJ5/sQJONYJNa2cz1sr
 YJjdmTVuHj2inJKXfYrgO1pGtL+slukSWc4smYCkuZ8TNY1Ssfd6g6LBsXlqJHk08rR5oQJ9XS0
 xCJFyg+91r/Om1b4kFqQMkxw9GCrFiWWMJQ4iVx361tDPvJYYHETyqRJUMoeG0bPHNhuGH7y6C0
 awIEGND5cq6Us+biRyxP42gUb7osxnauo6gQp+LzlG7soFAtYMuexoygqyk+QfoncD1i7xeAaKf
 PIG9mWrWV51ck315v2stxi7lDAJmrK92NYrNpUavYVCP/FFQxVSaF33nsdGFduDkZ36JnO+Qbkm
 +7RE55BhfrbiEZWot9kw5sUAk5F5fnBHTqPkD1FJFEcyQGZQzHo7csL9gQ2T927x02UA2iCJTT2
 0Ob0JRCaYIAYkOA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: 2dm7qI0ogcBQbviG5KTakZuhNS4ysFFV
X-Proofpoint-GUID: 2dm7qI0ogcBQbviG5KTakZuhNS4ysFFV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfXxZ76HudQt8OR
 YznMlXiEFMf3XxYTyhiV1gkUwQRYDZglpVKBxYFvprWlC9Sy+gMTbY7H8J36G0JNLhZXWnVZGk3
 7ECrTfhAl8mVEA8+KDZ3XDTGh3IWOrAayt80/josmjEQSwcsbhS/3oaSuW77sehowD2PDleitmL
 xLIc9PnmED7N7fwutclBKnL9Sd6oe2xHjz01SSas5h0VRQZXBxYYGCwR5NXGXruzWZZ/K7jrVUG
 R/vlWG0wXGzIPQRdwrHtfLlUTmIdkYnCJETbA1xnj7IxPQGyGf5spS4t7zWN4tDhD52pRIQ7dEk
 MyoK3uPmeZjcaAulLnwM0ArKilzXQ6wH+AMjKYvTlhJN/Ji6eirDne/w6guEM+ZD4emU3pAaQtA
 JfXb18fu9e4TInmscsJaxHQmTyHQJyzKQ9xtyONSY0FZVeIJj1O98/TTv6ADjp6xctk3iGGsHLj
 9FR+sLhDNydFCdRA6pA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX3As237e/ceb6
 mfj3cb7xDVrkZSPjpSZjAQK7ZYeEgagoCp5dK6NusAiAe4tOTDuEDs4llDuYehnwLVKGHsyz6eF
 Qkex5ciAX1Fhl8YXbXfcWafgF7fgjA0=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0eec3c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=fOPHXiKvEl2O3HGZSIQA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062

The SA8775P TLMM has 149 GPIOs (0 to 148) but the binding limits
gpio-line-names to 148 entries and gpio-reserved-ranges to 74, the pins
pattern stops at gpio147 and the example uses a 148-pin gpio-ranges
which doesn't cover the UFS_RESET line exposed by the driver.

Update the limits to 149 GPIOs, allow gpio148 in the pins pattern and
extend the example gpio-ranges to 150 lines.

Fixes: 9a2aaee23c79 ("dt-bindings: pinctrl: describe sa8775p-tlmm")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml
index 1100ddab52290093af87250e4181043e924497a5..7e53f389a6993a35cae7b39c2583c0f2737ff584 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml
@@ -33,10 +33,10 @@ properties:
 
   gpio-reserved-ranges:
     minItems: 1
-    maxItems: 74
+    maxItems: 75
 
   gpio-line-names:
-    maxItems: 148
+    maxItems: 149
 
 patternProperties:
   "-state$":
@@ -63,7 +63,7 @@ $defs:
           subnode.
         items:
           oneOf:
-            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-3][0-9]|14[0-7])$"
+            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-3][0-9]|14[0-8])$"
             - enum: [ sdc1_clk, sdc1_cmd, sdc1_data, sdc1_rclk, ufs_reset ]
         minItems: 1
         maxItems: 16
@@ -122,7 +122,7 @@ examples:
         #gpio-cells = <2>;
         interrupt-controller;
         #interrupt-cells = <2>;
-        gpio-ranges = <&tlmm 0 0 148>;
+        gpio-ranges = <&tlmm 0 0 150>;
 
         qup-uart10-state {
             pins = "gpio46", "gpio47";

-- 
2.47.3

