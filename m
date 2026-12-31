Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730438;
	b=C9eY1+E7T2w1N0yXAwY0zPme3GIYBlPNx0FDybDBYC8qqtmC6IccPoePt3uhHitW3xPQ
	 0w20UXcaUvr/nPZU0CC8lAnlqsgDEfk934htnFqkVRFlV8haaHkR7HyzfgajG7KMGMH9i
	 Fv6lp42sMGxbSER6rmcnvtpzg+sqv8BhutcU1tuoZ1YrgCW+r6MX86YuOenQB3aaXOAKp
	 s5BH0pA8m+02OLYvqKvs/GO9UAAuhL3+ENtkkGwXuqiRO1hX7zShCPQmqKgcTq0/k6luJ
	 l+T0IVy+I2qseoz/Ur3S0E07YY3M/w2fWFVSlCGZim+NzLGIkX17zd/VmijJojSXb4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=;
	b=yaP74GlsHyQkMPhpGoakFcAKtajtfaXH654kkSNMsoHgwICPPWkxgnyeOx2Sz7/Butrp
	 UnV+U55W9EECwX7GXYZV5/znKLsF+2/nBbjb9tEyqOFaQ7xI9hkWWiwb6UrFync5oJOpO
	 d/nz36NO78EL4XZ6oRQcmu8QpRSO1MfBbxij5hY//LHDXfJZFU71XUDnU0dldA++gAtB4
	 LT3lFFIZczFO20pBDLuRfG5Dx/0SkxLD6i/0DsJFRfM4lcgJQkwYsSgg6jWe1QyUbnJDT
	 1WiyTC0tUEfMRo0S0O6yftRsQQL0V5KQxe9hgMZNoaahKCp5Szuz7dxorBrgTFifL7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTUzSIK9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XdXzdSGs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9836A606A31F
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 15:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9836A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTUzSIK9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XdXzdSGs
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfjAL688987
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 15:20:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=; b=NTUzSIK9MfRz813x
	NnO/UDz6dZN+YdFeziXH3ClicrJvvqReEZLuGb8u/FqF7Vao17EWXFe76ful0bB1
	1vACCThpp1b36Uzt5BtvBWOBx4D3hdiQutISME51ngrfEmQrHZzBIN0FGgHEC0x7
	exgyLXIeft5rnUwnjFRkUjbs1NEBkiZfR3azqRxfu1HksFboLTGGWphDgAkcNP6r
	sJeVMgNj/Ly1qg8uiqhRMQNx/mtCjmk+7f8pvmtxsckH6/wabG5pIGrECDDHZtKi
	r1TDwy21iZiRXwU1US7JRdYHKXlQICkpv3xbEYMFvUZsjpVqaDB22ZgC3fGwuhQk
	GD+taA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwp3y0h45-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 15:20:37 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94d50bd21f9so1523232785a.1
        for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 07:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730436; x=1799335236; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=;
        b=XdXzdSGs9c8vqR3iLPSSYa6hFXtlwFoDcblz09ddQ9W9JDwcdxH6fAR1xj9QpsBpeP
         kqRoR3gYHCn/XSpxr+HfRF98QFxco290ZvpXPOBpIeD9uUH8bndRsdeGoAhta4zYi739
         ZfJKNoSBKPyZx7ItxEBhvMk/rHy/Z1+4DSr8DTYh6vVa350SCq73XHRBhRwzDW0L68OU
         5jRmzPAWWSyoFmCr5aO7KHsUQYCymyMJHaNqGQ+5sHyFXwfnz7PSw/pd0eMlvpSrQNVv
         A6mUGZq1N0qYHyqZQDCJHFEEDj90Eo66PQyL3WgW+MP/spKHpswwMUZ7r+D11y3eyp+B
         2kgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730436; x=1799335236;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=;
        b=FRvGnb0/0meHWYcng/9aW6DXxCU5g2qMBFwGg1AqrlJiyWMWWLneGj7T2CVgfNXPtG
         82KYw3OgqvpqrNr4XEsUkkl+Ek8UD5ATB0oKj+Nw1ptho2Nr77dheFKiLXe7wiR7pQmY
         YWyqf1RJf7H+3+ExylqYCBBhs0qIOMYP520WHWvJWMf3dwIhso35oiC4DN+3nCUPL+0r
         QkAYrWi+baOFz7+lay7hDVk749u1+jWQrLvNKTC13ZEyc/vD/0NmxiSIhUbTipye97QU
         fBT8ZyI2j4ybV/YMPq3mWNN5FxUvgKgdvIFEsA//9NmTYSzcfp62nrKSmEUjhYI5cxhD
         FWPw==
X-Forwarded-Encrypted: i=1; AL+hErFfXiVELDZFdOFscSCyHxxFP4jiKzwT5FgGHLlWOijnI0ImtR8LDjccy9HuCUkTBynv06jIioIDNRq4@vger.kernel.org
X-Gm-Message-State: AB4q+uEol7GMk9Y2Cu0XicMbA2PdzKCQjNJaENm/y+vS4eNEOMgbjqKW
	H6lbj2MrfAXnsLsL4w0T8AcfaZbWVaah9oJL+HtLBjeAphtYto0Sub9xr9yCooSFHUKGNFnjL99
	kyljOazCEaYBje682plLtPjbHQ1DSG26vMHT+SEKp/xCaxEXc8AJNQP7dgq64BQSg
X-Gm-Gg: AZFdTZeifN3F3GvBBP+V0q7oLrpg6XaVSrMAU7hBvlt9JiwXVDluGXaaL9GwDQWMpTt
	Qg5nDYz4tEaOR+KKbzl6D3eYgR/oj+BKobsW0Boh0tBy4NmZPQvPIfyN2ODIJ/ERKURtgsxXuzD
	hdaIR7KN3Y1nXBngS/NG9TTysgmWuL3oVv6nF90YCY2CsEIjeRE9LBiCmz/Lm+eUVQQiYTxw8F4
	hUaGumVOn4qeO6VI8yvPPVwGhRM0ojmjKkkSlEaIXaoxVMfrJmyrOOjkjC7tfEmTFOb4yv8+Tk/
	63ABrbx2mkP9nsiKvjHX2cd6Ci6C86lX3CIFHQacDRzVTaiTPDA9is3S797urgaB9VkcIQsmJd9
	nBvVyBpE38d8eVwcFIH/34Yus6d3BX9/9w8b/Nx9tfc7UMqJ4Vg+7VP31H35oCgO3QE/GzWeWMz
	5xv8/5LQzT6yS5leGwJ46k/OELHGo7VduI/AbskvZwlQAE2C+ruuTAXtr10LFexE5P/TMyf18t
X-Received: by 2002:a05:620a:8085:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-9562d74bfecmr5221257785a.81.1798730435848;
        Thu, 31 Dec 2026 07:20:35 -0800 (PST)
X-Received: by 2002:a05:620a:8085:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-9562d74bfecmr5221251485a.81.1798730435298;
        Thu, 31 Dec 2026 07:20:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:14 +0200
Subject: [PATCH v3 1/7] dt-bindings: pinctrl: qcom,tlmm-common: allow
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
Message-Id: <20261231-msm8974-usb-hsic-v3-1-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2102;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IYOdbg4J5H7BKpMVjr3PGrqi2fv/YItvv1x4YVNBeos=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK4d1cwifO/rl82lYr7z84ncBbBNmtLDbOwB
 1WaiFkJeACJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyuAAKCRCLPIo+Aiko
 1XA0B/44fAq+W4csvVEILwUS46CgxajBOIPwp6zS4BrpxsjoGAylb03Y6xZ72G4t81Qqvpzkom6
 DFohz2+Z2c0QhkAYXqsENF93u6xpe9CO5bejQ+VqnjygbvAKzCg6xSf2NvNuY0lyxfX5SBviNmn
 MNVXPrj9DlFZaL066HcGfFQdzBWzz9nEqjxEaW5YNakpEFeQJNlTL9LaGOiI1ChVSwjM+Vah7gN
 bP3PbLXaIuUb5GjWJWR2R4TqVFbOX19mkD//8F08eLhq0AQYcEKmY8j4tOs5cHATKyBrF6mQL/y
 oZovK5f8lzpCo7hBotVh6iz0/U1jEha0cuOLlXb+Zryzzc0n
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: lD-iNuRVqSQj_xa66Rnloi6J173HPPp-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX+544ptM90HiD
 990+iwEOEAFKr1mTsT1TM4M6y2mLOtGhJzuqNiRA5obSMNkQEH7bsbeNdmWE5/iGI3BWhogfp4h
 jKDb9wsHGtEz7GmPdNtSB2mZBv2p8aw=
X-Proofpoint-ORIG-GUID: lD-iNuRVqSQj_xa66Rnloi6J173HPPp-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX+uFtyhFbC8UA
 uQhsc52PyUeDdLshVz3kREiNhxoI60Grxl9t84oYVe87VbPQcRUJsMZdZPmarwQUPP4rDJ7aoTD
 gKpN0JMkuMEKETBh53FPhmYmuoFRqdF3jUnsaICR+S7/itGso3rQUsVNFglwjcGyofUF6uTU0cr
 Bo91QRxwZf9YpBJVYlsh3sobYLjghJG+a7oLz3+cUK/vWY+BlyW2oW+k9++doUXqzFLbs4z+FbH
 uemyStz2i0Eqtgc/EQF6SvGQe2C0KJ10k3nJnyp1pgVkkAkqys4DPrbMFnhEbfHZZaGDbwFowAa
 OL20F6+RkV3WRU1WdEytjnhhu4vXDc1ik3i867ZLcm+eCe+lA9hidF4qJfP856k0OCq6kjfOdCW
 YZARaoR2JqF9ZoOKoflVgvltuguijTUPolL5ZMYY1isBch7UT6ylgwGUxFth7T50FqI0RbfKDDb
 09GQjqdIWIxnztASUYQ==
X-Authority-Analysis: v=2.4 cv=IZISymqa c=1 sm=1 tr=0 ts=6b3672c5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=lXUui4PtgMoNHtkLDXMA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310061

The common TLMM state schema requires the function property for GPIO
pins and forbids it for all special pins. That rule is wrong for the
MSM8974 HSIC pads: unlike the SDC pads, hsic_data and hsic_strobe are
muxable pin groups (between the gpio and hsic_ctl functions, see
HSIC_PINGROUP in pinctrl-msm8x74.c), and the msm8974 schema already
lists hsic_ctl in its function enum. As a result any valid HSIC
pinctrl state fails validation.

Extend the function-required conditional to cover the HSIC pins and add
the now-required function to the msm8974 example.

Fixes: 1b88672e7fd9 ("dt-bindings: pinctrl: qcom,tlmm-common: add common check for function")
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

