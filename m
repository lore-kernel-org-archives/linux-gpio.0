Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360710;
	b=CC3KzHWQM/Dy0R1xOnOLPDmu5atbNcD337uJfU3wzMgA3KqlV37FsOMpuF3e5JzlX7r6
	 MWvPJ1Utn+y1+4iot/b5QUhk6M51/JNN0NxewtLDHbs1uAMXKOoq0MafK+Rwn+Tf6F9C9
	 BZpBn8RSPhQrMc3Yx1yTcaao0U0+g0b8ZjgtZfsAsIkJ1l7RbG1/tFWlUWqFBUQ2AmWpm
	 d+hQ8yMzP6esjKAEQ148qaz15c3hwFUkLNtX5L5z1Ppzv4AV3BeXxSuUo6ZpTCjiYSefh
	 nNXbiPiBl9E9DzY81ULpT1uPwxS188jb8/SOZXfrY4Y//deLbkBXfDRhiSERcRZvnkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360710;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=;
	b=AA34fsjEYbsLYnPNqB4F0jlm//0HJ6w3EL6zklPYqlMhny9CJGomVlhrlmjZhim/sQA9
	 V+ivowbwZFXFZaUSKP8Nbgp8BeCohAEInCw9YlaE49S3jAMX3DZQcIer0psz2G4dWB6ox
	 ttCzrmWkrpG0iQwDK9Tyc70LaRZIPVQZsAx7rY/9O3BGvlKOepifdja8k+CruM9C5Rjdf
	 4XdMXR1UgQUk9SqJHZ2bT3zYmKpaleb3I9U4yidfIFjrtCW7HSlnSyitZsohKseMJeh8N
	 hD9hu06jzhqbNXzBSh2xRMsaxPPRBTymFtuqd8p1lwqUDTYvf8xciqBT08EnGWLQSvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KKqyx13J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="AuM/qK3j";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929DE606A33B
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 929DE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KKqyx13J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuM/qK3j
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGx0353110074
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:51:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=; b=KKqyx13JQBxiyq3k
	+ni29G/ZMubruJr9HfsILddBON20ZSYzEwAKM7XRFMVYTNBpwESDrGtr5kK9BtTe
	PIo0+4vSRJKUiQ7vWOHu9yNKWLFk0r0C+cksKNbWg+tT6Im6xBoMqCUhsl+2J/6b
	50ZeW1iIC/c7jyLLGMtx5Wmp3S5qLipGR+eqiBKB6MAoC5MXcS6YvbBfVoulgeKh
	6LIVJtlWaX1YRKkll1Unn2QTIy+jmz/RslL4UNIthh33CEqspBFCuBYzJE/WzGBi
	ybmzOiZasz2xiyTH5C916ie41p2tXexMXDUs/tDBAYttZiuS+v/ItxibFWgwDDM5
	c5HwtQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy43h5t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:51:48 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5364f562140so20661121cf.0
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360708; x=1797965508; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=;
        b=AuM/qK3jEAI1BQVbgO4W+xa1rHzQmQdn3GUGyLvTn6BbKnqJ2yExHCyDoW9/6xx27b
         uD7PLnv6hfdPCiXu9WE4SszpdRkOYfI6dg82JAqtaVcSFpx+CjY9iMHMmtqVSkrA6lO7
         icmeEFknq2qFAU24UBN9HQULsEQ+Y9NVQ+9CgEgwUixFuHg30j0JpIIouQ1YlSWObJFQ
         mlgW+JQBkzpXgZspQ0RIF6bB+0YR/9GTMaP6hxsRJoTNm7vQB+R8KP3xKwtN7hobU1JM
         2MXM3CKMZTXqYzoyr3hgiBR1cLlfDHKX+j2VKltEHPtTsZkZnxrurzPBkPNkkDXnmXDa
         yt+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360708; x=1797965508;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=;
        b=tQfmDcRONnl0QNuqx4CYxSIxnPfcDbzBDaakUPldnOc7kilsA9SWcxwI8QPQaPjMxe
         hqtlUPk2A6lRYBjz0qbkTX5+e+R+9SMuQigx4N70RunDEdnJWO3LtLWxEc7dUI8jzej9
         5bwdmD0YmnaDkCzTi7p+dz7fRhpAIBwbiQ/dz3CnAxB0cwCGeLSKsnXtY6DDRPtPW0P4
         ymF1srK6zSjGk0dOrOCKTiRho0neRl4UvvzvWrIp6z9iY1eYKGUu3b8bGqyoRgRrq/VP
         e/NwoBkCY3xh33jn8+NnlwBB1OsALmZHQVKR0rTloakmXOwB10HxlWsvrM/FwzT75NbU
         /kvg==
X-Forwarded-Encrypted: i=1; AL+hErFD7nRzpKge2EgNVN/hbAEyJVz4mdifoFQ4d66erZcjhvde/yN64pILqOgODCifPTgagRa34TIvcXUl@vger.kernel.org
X-Gm-Message-State: AB4q+uFPb7sY/UK0/QKf88BLr/AcSGH/sk2kV4MI8XqD4xbtGwQi5GX2
	xYpFljWPVQX2jORFPpnXhbuELR0V/m/yO9P1YF0Of7/BvKb3TNjtlRiSMuT5ygM8OP5QZzbC30U
	rp61VvdBmpyfsqlUUClEOZzDqS285dMIvCrb6Ss/SRnQOM5icUwOXZ9oSYdUdqAT7
X-Gm-Gg: AZFdTZdHyYjQ0eoy9PyBKcdTmHJwdz81TCUyvH/tLC1MoSEPLS2iAarZjXcG5yI/rGA
	UzHWDaFkdv6zJwc7CRyGbX5zXRul99CuCtElpFt3/fqcNLqF40tqQE3wE/6JpMJfQI8hAIueMz2
	CGzAvyQuw16y8wcvaIdOihfnk6+nK84eapzkKkomRnFGQfKds/TkxNy6rG+fAw64P0rl9JMvUpt
	m1uYyyWUA+6r0XXLQj+aSFsbicvM57u41E5xczAAvj+h874ZSfsNndM7kIJ4hgZPSSR0jgibVDE
	bj8JB5f7eqqAIItfO9/41uyLZ4ZGNm0KFLQjd3gkIpGLXvLcO2YceJSIKk9wYXnWk2Db64JrxL1
	kdnUB6PvmxISVf78/oBlI3ch15HFmTUzR1JLb4vDfdWNSmnp7ZGf0lHc++w74bW2SUzkjbV7DCS
	RVIFx7q4/UJuK6qPUtuQI5FIBGfmINW7jRAFXHbAfOyV/MlInEae9kCGghgmjd1KLsD2ID3ITZ
X-Received: by 2002:a05:622a:1921:b0:55d:b673:cf4c with SMTP id d75a77b69052e-5602fff3089mr58702271cf.9.1797360707650;
        Tue, 15 Dec 2026 10:51:47 -0800 (PST)
X-Received: by 2002:a05:622a:1921:b0:55d:b673:cf4c with SMTP id d75a77b69052e-5602fff3089mr58701741cf.9.1797360707089;
        Tue, 15 Dec 2026 10:51:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:38 +0200
Subject: [PATCH v2 1/8] dt-bindings: pinctrl: qcom,tlmm-common: allow
 functions on the HSIC pins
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
Message-Id: <20261215-msm8974-usb-hsic-v2-1-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2007;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=9q8NGWQK6ii0/t9zqZL3aclWNrTWoQOecacK7QQMB1A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw7JYEBF3HzPcWGnXYJfkOjF0ge15tztwoMi
 q5EArQISaWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMOwAKCRCLPIo+Aiko
 1ehTB/43sGn0DyQ5uF4Qh/vU07MAMCq6CKTYUSEGCUAiMtHSCUj5TXDBXVeB81Gf1Z3EuvfX1id
 tdLOlfZJ+ecTu2zX6trHpkgRsPgLix6ypAO3LwaYSlm1cKyK99oe5GaUNBwXM1T0VgndXSLl9an
 02BoqzPTzwC1jFznHUp88tERNfxQG/lQ8UIszq1vg5Zlx0I8sRbvXunj8VxCumy5OeuCeGuocKW
 oUgq6T3bjQw6lmqsGMOETjwnluu6EI+VEirfBtAZIRqjBjJx0rJZ3DaX17nIygN0hX1e/V7nI+M
 qHV5cgM1Iz/umrx8iCz0OjD51teTSUXcfG38cwEtgpYPG96/
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b218c44 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=ajVk9B4GSH7WaVlF-OgA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: QkRRBChtn7BuDgMm8FIUot2fwQ8O3EDA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX0eh+/tIV6ZZg
 5y5OKmBB+12+LMINlOCG2L06sWFpeR0VDzWbzPOA1X80Ba+1qElOqPW/a5HwzabKSL4Vjcl4opi
 Rl0W127IzlGwc/iCTxs9NFlXB1D/aGhkJuhLqY+7nF9zXqc8ucqlc2dHV+uiGn1wVkoyqb3PcqM
 fMuiLwKtabXc0k6Ovizg36oOc9HNQodqT6mxBNhsC4XLRUZhdzrtAJ0//gIcMuRBVLHKJEb7ZvE
 u/BeXGmTKuTi2wgGExgXm9PbwtYiFJBxxFJ/6jswo6ALqE9ivJj2tCYJcJLtHRdY22tfH5M76Wm
 FymrqpblKcL2V0bOCK+faNmv1uxSc0jMXd7zFvV4/6u+wjGQ0OHuTuyGkwB/1mw4YOvI2qj8bzs
 u0S/F3mg+QZncYQxmaKdqmd/KXVvjnUaYPdRC5+rZ2pR4KsCoZxWXIcNGJqkYuTD/ue1V3lWEOd
 KtIYmVjmhM4NNCDEhDQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX4R3rKJzHZ2f1
 ZoM4imYKqkVsvmy663c0PmABZm612suIpuf46sqgZZ8M6m6vH5fHUqV2g1u8tiCDEkq+QRcQx3O
 nDfdwimIIU72nLlvMyLcIBQyBD7z51s=
X-Proofpoint-GUID: QkRRBChtn7BuDgMm8FIUot2fwQ8O3EDA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The common TLMM state schema requires the function property for GPIO
pins and forbids it for all special pins. That rule is wrong for the
MSM8974 HSIC pads: unlike the SDC pads, hsic_data and hsic_strobe are
muxable pin groups (between the gpio and hsic_ctl functions, see
HSIC_PINGROUP in pinctrl-msm8x74.c), and the msm8974 schema already
lists hsic_ctl in its function enum. As a result any valid HSIC
pinctrl state fails validation.

Extend the function-required conditional to cover the HSIC pins and add
the now-required function to the msm8974 example.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml | 1 +
 Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml     | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
index a9aff442824c..d9178b265268 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
@@ -161,5 +161,6 @@ examples:
 
         hsic-state {
             pins = "hsic_data", "hsic_strobe";
+            function = "hsic_ctl";
         };
     };
diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
index aec72e8c0621..e10aff02be89 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
@@ -95,7 +95,7 @@ $defs:
           properties:
             pins:
               items:
-                pattern: "^gpio"
+                pattern: "^(gpio|hsic)"
         then:
           required:
             - function

-- 
2.47.3

