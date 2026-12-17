Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528656;
	b=G1LCTx/Y9hZvXgvzmA+b66nFoVGSbxLKUDUJl2xJAC1kaMNv6mc/9hnoxRCYeIbGsNcf
	 ZlFzuKyJ24e63k8yQH5sRwyCQtNBfjLxTwOLYK/fnNG6QCM3/lgaMve8bYlvLW34wHizK
	 ZE9RFONHzo4UhrGQ7Bptg3swmvrEL3DYcifsFHSkpx5AtkQN1O5USvEQhX5U42oxcslRx
	 sPyS0Hk8N4mVemYWtU6etsJca+u/J6sccQMKynKtCIAK9PS2Gch48P4J+UbNWix3Eeiio
	 OI3VNJyf/ryLxGYo0IPPwYy7UMMe53GKlx44pVZez26L57+Z96w84Lw3JGIWK7e6cKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=isTMXFYNZIZmdZ+MxH1Y5biuVOh0mB70/qTorludt6o=;
	b=PAyau8KmHdwun1LHO3+Z5K+0dF1uENjbJro9yAeIVrVUwX2Q+62yEZ4HQ3Ourp9PZlHu
	 FnWLeha89gqqLo72wn9tYTJDPEIMH41XDWQQdg5M+T0ktqSB8GQtFQMwUzdPkhJjP7IL3
	 KvgEbdEa5E7phzaUK4IRTZUOSkzkpq3op3uqe6RMOlt20LlMO1BEhVdaWDVMNyF/6hMKy
	 LvXjeUkJV17LS3PcPSwJtC4RBAuNCGhsFgpjJWBuudTHLqdiJRARfhkPwsuYB7y59hMIi
	 dN8TrYxRoe1T0mpR61hwQuyr7ei/CwWQxvwZjPoMBsoxpVsWvaCYGgo+G0SKolsVwRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sb097LAR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DNkmYWqZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 562BB606A6A2
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 17:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 562BB606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sb097LAR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DNkmYWqZ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8l8x1169682
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 17:30:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	isTMXFYNZIZmdZ+MxH1Y5biuVOh0mB70/qTorludt6o=; b=Sb097LARdUuF2oqN
	Mu4DECd63sesNRVtZMDcwRoJ3KTW5VAtSlwHQHBi42JsYY0zo3GJeB1R/Pl+zdhN
	7nYdVxkxRKTC5Xrl1cYpy4hrPugSKrN3Lc0d5EJl3wm6fBXsHmVo2P49bXB81aTE
	gnZr7ZB8Xhlwza7+Y/r0jg6RwHAjcKYq3iYDvElSomgnUqIXHjufit+i7u9OcUEg
	YZClYbQyXIXy0NlZ0B2RXzq3TWZOVovSG+OECWeD/rOaxjihCw1+xM+flUBxzdjy
	v67OZqZdfGEEXS2czqXCmuOkcGHeTpCrPlzETfxQWGGPYDU6+5JR4vliGCwnOwP8
	Zxd/lA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunspvy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 17:30:52 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921d44e2cebso12737086d6.2
        for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 09:30:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528652; x=1798133452; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=isTMXFYNZIZmdZ+MxH1Y5biuVOh0mB70/qTorludt6o=;
        b=DNkmYWqZkgIAx5pRWIeY30DqRrurtlUrZ+xyXfd3DzUHEhP6ZH5M2gta7R7zFGi+gN
         HXtV3ygk5q/oK7BFF+Mj28sokh9bE7XCv2K+A+Lch9WbFCQMclDocNNWZQnwrtts697K
         YKbaGWuS/ToZZlWm96OXcdY0uUsLij1vbX4d2vMqwGsC+Jce/rDGRTT5lo+ZRGmvZqYe
         3C6+r3g2G60uk24RC8Tulo3NejkXhFT5QUizbNaKQ7C9Ymsn7Ql2YByY696aJLhSrdrf
         Q0iroPSnPJBS/9mnF0n/0uf8HTUad1Qw/cY/ULGApnJhSNLO3plFwlBzKJsN8ZvM1bNx
         eiLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528652; x=1798133452;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=isTMXFYNZIZmdZ+MxH1Y5biuVOh0mB70/qTorludt6o=;
        b=oZgw28lpCdoh1atYjWF5n0BaOsTRt3EJQ8nQ5OlL7XuJrlGXhjsPRwzfITRear0P3d
         S50E+HDo7WR2Vzrqzs0ccpU7Mz9AwKL0JSH/pj3nVhrWhlOgqo6Z1ZITtBwqNB/pQlMF
         QPJXTW5sqAeaPufMKNapZ2C2e2GbwNRzkBzmaqnU8EXrbAbEN1bMRdr0fvcICcdMWGkY
         2kH7icwKZp/2nmCRuJBTeQoR+iBKuNqGirjPutkINXa1HRp6oEp81LucOF0AzJO6GYeG
         7erqgugRQ94sZwGSt0Xo+bx4HNNF/3DrC+qsRILTp6rgrZBpLnkFbrxyoGB/yXG9K5XF
         JQhw==
X-Forwarded-Encrypted: i=1; AL+hErFEH6/G+E8VRmZsC7D2Ujrw0K9FBBTylzx6YOdgMLm9xLbIGDrXyFA9XceZc6IDvRPX7y0AJ7q8NbEv@vger.kernel.org
X-Gm-Message-State: AB4q+uFug+DscwjyGHzaNutOUQroC5++1h03N569oyRjV+3fdIzvnS2F
	Zw0wKO9Cd7ZVJgh8KY31xij9kVTN5ttf5bzzcKwRfz8XQrTTMAxIk97btc6s7+P172IYpoJARoN
	vvPnl0V2qF5Z/O7RfrFD3zku3EJz6GH/1zfTB0Y0eRHMmKqV0eMfR57vDe9KsfFt9V4HPaZCW
X-Gm-Gg: AZFdTZeUwcyQKEcMKGK6qnfcmPBzOczKACOXaZuT31Yt1gK9wLPwbuvI0yFym6P2YUD
	9WZWUKUrgYaFjtcklPvPv3o4IW9MQS8tHlsUgaV87r/2c9NrDxSHptQsnmk/FMHyh9nj2m/GQHc
	4eUWfJ3u6hwno8SJ2ylloGkEPikG1mA5M1FDqeyyNoYe+FhqcWiVQpcJZ4KX+XNTskeQOY6H3/J
	Jbxy0Mipk7by2JgORz5//JwjECgp3Yk/6jIxIx3umsgbOnq4TBE575MfBqB227IjEQq6FbkPVh2
	XIWuR/2o+3khrtDpwtbZa57ve6M0KCbcPJQP8QP1+b6FKeEMyGxcgTEagrec/rt68V6cU523qCC
	Zj6BrmIMEZBapdB0rQfgWAqYmK8QWKkowFtqxJV+YAPi5/WtNYjqGnjt71HaesngaONMzzVF4pt
	P6N+jHaevipIySYbxHfB33RsHs1QTH204obK+wBSG5JxMqOKtn3q3GYgtf482k4YCwGwTTEP6i
X-Received: by 2002:a05:620a:f04:b0:94b:735:c04d with SMTP id af79cd13be357-94f123dde28mr397719885a.56.1797528651450;
        Thu, 17 Dec 2026 09:30:51 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:94b:735:c04d with SMTP id af79cd13be357-94f123dde28mr397712285a.56.1797528650807;
        Thu, 17 Dec 2026 09:30:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc247a5a84sm2717321fa.7.2026.12.17.09.30.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:30:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:30:12 +0200
Subject: [PATCH v3 3/4] arm64: dts: qcom: shikra: Add the uart2 sleep state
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
Message-Id: <20261217-rb2-bt-fix-v3-3-e7cffd2cbdb8@oss.qualcomm.com>
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2054;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IM/ZrGrZe4Qc9STs0G+9XHjNyE2o5KaxNO0BNiLrscg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJBw+TyeqWA9QqXrKdm7sEodg60h4GDHyb2nse
 268wz0WoeCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQcPgAKCRCLPIo+Aiko
 1YFSB/9fvf1iX7snwtbErFyXa8zjMu9UT8VSD18wH5/8YHQENcKSoAcPnAirIj6ssSNGSSuhpAd
 AYDdisn2LMiox86bHRdS4nY3S19Ma82qQUVIDPVrw1PPtDk0l7udG1wJqAF4Kj4GxJKzgMsqXJ6
 2ufGEsPGa6ZwWq72XVWX29zsCDkeA+OutQcIesm0CdS/+FzpYSMvQ2KqAsu28/YHgYQejGaESI0
 LHYTXY6tW2t+KnIhHEAYpsmVRQ0+u8Y7ugLe7sTg9W3oaC61uBWW02Jei6f6qLwql8gZPp/VpOU
 ZSapjn1CKCuhSLLpbjdceh3gEIOsCC4f8uCe/7hWQ1sQAwGM
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX4hjNHkiXzAHo
 fju6QfV6vXuec0uMWdPfH6LU8sGMS3eaRuNZ3yz3Woee0GrCXjCUk174YmuNk9Wg6Dq1gczvi63
 cvwMamkrr0trxVVHdXTjWZPMMQ4zDus=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX+pKpxh/012df
 9guKFBHWyHgql5jzDOTQ/qXXWt64osXwlK/mhGbRrAl0plQNzYkBSvblpOKgq3nlxwnGf2AZ+27
 vCL13Hg8Cx86qn/bxkNUjCAAkeXnmCXw6lKWYUDbQ7UdKcCihogXCDboI3tUkUqors3PxGph/fM
 2k7jcxnYR3Ci5JleWRYElPtONJlUTHAf8ii3KHJiCga+bAEF/gDmHNLuF55rjNI4Fv5dm+iuqZ7
 uUan+P9ffBEP/dep5hKljooYukAJPPRSAbc0MluogK8RcWVoasHW3fpmj9I9F6mzZsMbGpAyNd8
 izoMarDOK9/v464pPTf79GfHOS7NcFRrTBI0lLCFFsaJ+eU06hD0OOZ2CWYc9B3BmHKApoxxhYQ
 Iy3nh4xzBPV/TEuwuKOTNCHWc+FnDKPho0s6SGI+5A11KqcJUDmtezStvyTD3XjqzSOPhM8vjMu
 0auRGRspBIV5duLPLgA==
X-Proofpoint-GUID: C4LIVluEfqlL47H2Ynzl_my1t67660aM
X-Proofpoint-ORIG-GUID: C4LIVluEfqlL47H2Ynzl_my1t67660aM
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b241c4c cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=gW_0erXYIfWoxU0kQ88A:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170069

uart2 has a wakeup IRQ on its RX pin, but no sleep pinctrl state.
Requesting the wakeup IRQ muxes RX to GPIO behind pinctrl's back, so once
the port is enabled it would stop receiving, as happened on RB2. The GENI
driver now skips the wakeup IRQ in this case instead.

Add a sleep state with all the UART pins muxed to GPIO, matching the
Agatti and SM6115 boards, so that the GENI driver can switch RX between
the UART and the wakeup IRQ.

Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 33 ++++++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..96bde9296bdb 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -761,6 +761,36 @@ qup_uart2_cts_rts: qup-uart2-cts-rts-state {
 				bias-pull-down;
 			};
 
+			qup_uart2_sleep: qup-uart2-sleep-state {
+				cts-pins {
+					pins = "gpio6";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-bus-hold;
+				};
+
+				rts-pins {
+					pins = "gpio7";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				tx-pins {
+					pins = "gpio8";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				rx-pins {
+					pins = "gpio9";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
 			qup_uart3_default: qup-uart3-default-state {
 				pins = "gpio10", "gpio11";
 				function = "qup0_se3_23";
@@ -1714,7 +1744,8 @@ &clk_virt SLAVE_QUP_CORE_0 RPM_ALWAYS_TAG>,
 						     "qup-config";
 
 				pinctrl-0 = <&qup_uart2_default>, <&qup_uart2_cts_rts>;
-				pinctrl-names = "default";
+				pinctrl-1 = <&qup_uart2_sleep>;
+				pinctrl-names = "default", "sleep";
 
 				status = "disabled";
 			};

-- 
2.47.3

