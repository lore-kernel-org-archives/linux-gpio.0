Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829563;
	b=UGkJYp+/ucORqKDlRGvRr5v8KhkPxbBCxDCE6VlI+Unb7tMoXEiubGCYEpqebbkBlZlg
	 4qTa+NbTchPsUAxo5JpO0to+sp0WwZ8qiwNkfqLvc1EweyI5hovle9OZWaiH0wla2mxwM
	 Z747jPc6Xb+vULKX9on9QYKy4PdtXNGLWnxNRi2CIl8J/B22hZpawm79pbqUqpQMehvir
	 UZyqDgUGbidYLtx3Wtq+XjiQRmQOxiU8dd0IfOC1gEvqAWkth9b+H0zZ9Di8zFrQ7pByd
	 L/jvG0GDeJCEIaLFbKidHmbuaFkkLiRR499skTsnvi/+Mgsi+lhPEyaTp+han60eUlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829563;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RXQe4IBofYWBna17WWN+2GFcbZB87hNUIie4UmCXCjo=;
	b=ffso4H+MpVrCUAtK8IFV6XY98jLpJfSAs02wEQboZam9sA+JLh670SeuOBgFFhICUWQG
	 WxJrhymLv2/Jum2mqwbSZpaC4tQbElbDUdpQlvhIVuBPyeoI7ro+CWrOnJBZIFnKNOQvr
	 /jBRqJYFP095D9Dn9pczAZOe4EzTjzuAhWg21BpKjmpZCV5qi3gJU8FiKpzWzonXHG5vy
	 OFKrxWPYRMjzx84p4ZXnpMOFJNQGNjEpePR6zspmmlZUWF+V9szeD8mcD4wL/M9cnSbff
	 4+06urGBwTaIJxCHXWWFnuZsFofbUng0sT5LXmzT1HXIxWbyp6KViSb5eBdwDiEvkDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZZEaZvhH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="P/xZG5Cb";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76ED6606A334
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76ED6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZZEaZvhH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P/xZG5Cb
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASRnh3665738
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RXQe4IBofYWBna17WWN+2GFcbZB87hNUIie4UmCXCjo=; b=ZZEaZvhH64os5GxC
	leqfqBcx5BSBcTLtS8xqMgj2BDIuPjLHnhDt3pVyPCBgjwHEKhBzm2aUqaADGtWn
	lbmpmNeARBjU4LbC3Uux9VgqqUwZkgkRhHwFbFUrl3cvSSW3A/h2QLhltnVtsUMF
	B/3dGJJU82cW2n8TWWVoIbHhIWIn2vTU1A+qRCWoEBbh2HWP0r7a5xZ6TFyh9EbP
	zIB69HajVq4bcsXrlY3xOsHUVYDuA+RM5gKM7pbegXCtIBMmHW/wq1tgaz5luN22
	janAuhe0kB7upgI+04zaKlxmB4k3yH3FVDMVS2s0XPCQCfp//1V0EOd9pzVsPFbu
	TZsROg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aba20-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:21 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0185f6df8so958783e0c.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829541; x=1797434341; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RXQe4IBofYWBna17WWN+2GFcbZB87hNUIie4UmCXCjo=;
        b=P/xZG5Cb9AMndFz7J+/GVEAhVxszWLiCAiewi3tAOJBelZ0DymhRrcb9XBtRE7HF7O
         y/Q7DBeWHRO/mJAHOHMlsZHXEieh3cXOjeFrAqGTVQEsXTnKTrbjvVFi6p7FSrtAUJjO
         hhm3CKfWiZUNOIQJ0sqavTV4NKrpYlKQfL8uTf2nS08v4vgOWBXQ6gNFfIORG0Fu9LJO
         gaNPVpFs9GvSc1x3bn1j+kE2mbRWU1jq8pw2kfAHmA0MI5fkqshUjGGPufF9UKlu7Pny
         EOUQdXuAa4dsi+UwDvOMp3XCb/Eq9MvilYCqGH33yyYK2xGBSuBBE5YPid6ugM391l6B
         fYAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829541; x=1797434341;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RXQe4IBofYWBna17WWN+2GFcbZB87hNUIie4UmCXCjo=;
        b=UeGzURIEWUc1yP6AQ/w1+8d0ZvxmqenbrBwD9kIfPETnRnguvxKmiszUfZ+eeIhI3s
         /30pH1hKFtjthCYMJsQ2lbK5PPGtVqMgELNHr75OflZWVc4H0+1vP1px6Fk5i8QOmmJ5
         HiZT+HotL1gA2o9I68FXjZrK0oVu0pZPuMFfo7hdVU0/RBe4H2NzsvG6zGVOdEKS7Vc4
         +FOBbSW5mOFhBfRdZK5xYWj1/SqSPXP1ZhojvSDuzTwhFBf3rBkX8h9TQ1NibwAfEBk6
         ip97eEJc5Wm+HGBaDL6etYSHluT0j9d+gw+RaI1vVhIao69jlUSvFCYyQLtoRlJ0L4mU
         kQ/g==
X-Gm-Message-State: AB4q+uGIq3jcBQS7OlBmTDPIdL1DM1w7yf26wGjM8RIKrxc4A+HgqI3S
	vvtJUvByL+HhikwcGU96/B8vHUhREXZ+YybRRyWxD7n92gfvI4jyzKTwx7OkYVoMjZmbobG2D51
	EiKBL68rzHB8PA6OX+Ne5M0k7M+7Qhe4/L+frEW2BKetgicInLUL4zndf8ohYjteeAgPxj8Z3
X-Gm-Gg: AZFdTZe3NgE6OcA2d4hjoWzrdzOffN6dmqK7vay8BVrHXM6YHLSy85v97Rr4WhjI7ZS
	OPVaUN1gRLWk9h7pMjeZvOGJ8ELb3smeflSMipDfkB52bRCPJaCR+FHn8dzwm79baWcMLNaxd7r
	MVzPRMoDPhyvwvD48gXZ3HHgPdXylJDPRZ3r5P7TJFVxIuBOlCpZf2haVolfscmzGtKrAEgvEDb
	E84yCVeulbia8soiNgupCYSJGG/bMeL2K7SlakbZNAvwun3ma3lnpLH0FMEvmdCcN+/3EOq4wOM
	IRiqmj3oJVR4p1gNnfIhFvhqGW2aYHDGwqEYHu07+8G306K56Qm2dL7Hf/LFAeiE4POUddUvcVj
	8eYwaZ04F6uXbFiX+EzwUsljIagsnpGds4FLFWmBoQ7C02YfuplRUml0tstxp/PPvmog2HeR+oq
	mgQwNw9rbV9XSrl76E58iE21TA7+Pn9VPbdoWh38yMf6qHhB4YbOodhahHbzlovP8=
X-Received: by 2002:a05:6122:2892:b0:5f0:386b:8c38 with SMTP id 71dfb90a1353d-5f053331070mr1265164e0c.17.1796829540778;
        Wed, 09 Dec 2026 07:19:00 -0800 (PST)
X-Received: by 2002:a05:6122:2892:b0:5f0:386b:8c38 with SMTP id 71dfb90a1353d-5f053331070mr1265112e0c.17.1796829540190;
        Wed, 09 Dec 2026 07:19:00 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:59 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:30 +0100
Subject: [PATCH libgpiod 20/38] tools: tests: add a test case for periods
 without digits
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
Message-Id: <20261209-gpio-tools-fixes-v1-20-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1077;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=lY6uqKeqfYWdMgK43w2GhHUxj6zaQCkPeXHbeXJtca0=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE9Mory6fWSQA2Z1AHCCTpM0u6SDne0aPmfZ
 xYzQ+mLE5SJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPQAKCRAFnS7L/zaE
 w3gFEACccACFklqEXKRbcrAkwNI0ttaC25ijys3MW0TngD1ISVCm97UMSKOXUAsE7sIw778JrKd
 AG1oQIN7WQ9otb7zm4AE5rS2AeQohW+VubmSpEhMC0niJ0AwR4DMstC9/h4rTIWHeR3QtI29BVP
 oOlkcVV/9B2e6VBzrgx34ZCCsFltCZClIUTnf2lZNVypKDwFELEwnoAnlW+pQQqBkrswDz3P1Xg
 zojuKUUM50NI81ToV5r+W8kHe9dXCkI+WJLqPUI+vUzHRj7W2qTuZMokvp1EuSnF2y9asNwkg8A
 5iALrjbEUCxs9Vj0nGPnNtQdDOKExFnGZ6aQmsbjvP3w3FmH1qPxUtr7U03KSfKsiqNHulSk/O7
 OJC3EKC6VWA4m8w7DTa/eEDVIR/gqxGaWPrFrglBRPAcicUqG/VXTlSAYTQKQSvdzLIGbUf5RAv
 H9Z/V0/3XYqY8wYemmIy3/TveZl3ci/B6WKrXwoU53nuIyldma5oNCiMyXOwN0DwbFtrZH2rrcg
 SZw14CIAX30Qxae8CcsJh6pCLXutRJ/ZYYVsuPWgAYlZCkbXPf01BneQp7xfC7qQv3gjy31+Cih
 thtae0Qww+VIFW75wxDsiHPqVCFjiJhBkGWFSUlrwZMA2AFZ/8zAjaD3QwxSD8EanKHLakT7nwU
 +z7ugVa6nsBT2Lg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b197179 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=4hOUsFGGd59HvERCTcYA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: FF5rblSzK0A0r3Hi92bGpvr7cOIr7Bl8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX49d9cM6rKms8
 Z6p8LehF04qmgwBAK6YaQo/aXpkkNyuykUuPZJprpnw39UCU7J4AFA6CW9qE5pwmEUOujMxtkvU
 L6G0IjZJlkUYDlEhhsErBlW6M00SCfmCuQNH1MElubEQfovhXjdHrNsINiUlZnlwy+o9Ig2UJXi
 xmV8u588nFP7vZ2AcpGVmeKAFoVwXaA28qgUluuWbHOoJy7FrFPemdW14NtcxMSCW77Nr15J81h
 1rPTPmkorQaRAOF9jFIndg7fz264AgXHqnpjg/yaYi+Ut9G9Hmx6tD5w82JDo10Dpi2eCV9wZhe
 FxRr27pOWKYHNOKE0PDcLmG8ZCXAlN7zZxJnQNWgKnWBISp1SoF3zKj/zhVJ546NFeyl1EK0iwp
 oRkHVvYKeuL5KcWIEVLU5OASUxwUqAUZ769kqvKBlV3s47NLZFqwWY5p+nW8W24CHMGSaaIt6+c
 emo4FU9IGTvqdUArULg==
X-Proofpoint-GUID: FF5rblSzK0A0r3Hi92bGpvr7cOIr7Bl8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX9u7OlnJjXce/
 tuZbo5wgeM69xNl5mmk7ex8RXATptBavDbMwHjRijaBJSDIUUf0VYGWRYtT5bdpyDYsmy/3sKjy
 IhGaX+d106YhFhFs0K4izSpQJ6da77g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

Check that an empty period or a bare unit is rejected as an argument
to --hold-period.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index a6175d9d03218051efad0613e88660a82a87fe2e..7e1ce2b780309f57bd651d497fd9c1c13a333e59 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -912,6 +912,21 @@ test_gpioget_with_trailing_garbage_in_period() {
 	status_is 1
 }
 
+test_gpioget_with_period_without_digits() {
+	gpiosim_chip sim0 num_lines=8
+
+	local sim0=${GPIOSIM_CHIP_NAME[sim0]}
+
+	# none of these must be taken for a period of 0
+	for period in "" "ms" "us" "s" "m" " 5" "+5"
+	do
+		run_prog gpioget --hold-period "$period" --chip "$sim0" 0
+
+		assertContains "$output" "invalid period: $period"
+		status_is 1
+	done
+}
+
 test_gpioget_with_malformed_offsets() {
 	gpiosim_chip sim0 num_lines=8 line_name=2:foo
 

-- 
2.47.3

