Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140080;
	b=Mw8nx4FbRFEgREXbbT2K1qnIwmX17OYZN36H2l65Z3udpANj4uK+O07+umXqyJyl0Xhi
	 RRzvfIlrHj7zqqDmU/XSgPMPaosRohlf9AvfTQ82jvpSd0TNfzCjb1IzbXkSPgwYl0dKx
	 Mowxi25N1eodRXiCi/4EHUpmKwDXbCN0C2PUDrPmCFOSEmu6byDEvONx9+p5na7jCK1/S
	 3Gs8D8plteTPtrYVDM8csfn088F/SFQZTNONhIjxfTGoYiXI6ZF1OCDqfdWWNcCmwgece
	 /UzYBY0BuesJuQmMFHwpRs3LZThpGhjTMeQ1z9iERTtJg1Y4E1J9SCsfAe0xYJVvZXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=27u72wzXye0J6kg0s/fWf8s5hLbMsAY83+FoGjN+ues=;
	b=Lpvvusxdi/E13m/V+KPJ7YGbxoYP+XNSBOuoc/CC1+7x90qS1FLM047lbElVD3/4FMuD
	 bRzzXGnsKmA9M04yHz5sJlmuibEYIuSSWpSvHSWA8Nc6G8Q2n3LyKIMKZ5EQuzR+ehOth
	 n77mrIZdp/TM+6WKmOyANJo7UegmKavM/6O4y355jUqziaV0AkDwUhDQnJNmwe485GOoh
	 caMigWGw1ar9zc6FuTzvmR8dkG0EO9e4ncMzgJ7S8HyO2pMtdC3+G5/km4D0CCBG7qd5b
	 OGLjG0uSY7uF7jwsa0xd3ld3/S74moBIRwdWlr/WVX/XQC7fbDLnx7xdQ+O0LQ/esrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6Gyve8b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iyp07DbE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C06606A322
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 15:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C06606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6Gyve8b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iyp07DbE
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7EWW2931590
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 15:47:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=27u72wzXye0J6kg0s/fWf8
	s5hLbMsAY83+FoGjN+ues=; b=K6Gyve8b8DIk3H/SVSAAzj6ajxKs9/92TNvX78
	rszyL/PJcte5QotSZyplZuCbok9soIaD8N2FwkgX4MiTXcP9wzoFHPR64SoyjtBT
	7108faOWhvnnKVheV4fMYTufgn0XQzWS0Y/H32NvPet4SnTx7r/nZSFP/OgJoMAM
	qbjZvDAHVS8iVUZNtAhvk7f07z6UPFrWyqp87Q/iTUQTBZzeLYz3WUfoSk2jJ8rA
	BWmiUXkgj4GcyAPEm63G3qQkHctn/Ie0qgvRwALufLhXZJYT209mhk8H1B+cYnRR
	EJztOQG1hT3kFk27yOuxntde15NC4bYU28uXi4/xKOAxSsbw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb633qa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 15:47:58 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495c71055bso1250892285a.2
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 07:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140077; x=1796744877; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=27u72wzXye0J6kg0s/fWf8s5hLbMsAY83+FoGjN+ues=;
        b=iyp07DbELxRZquNQzFQr+7bryT5nHjrh9+zQgHU7fm4756gcV7dvMMqKMs+8HyQ1rK
         EL9NRlPVQ7tpWil9dHI3pz5wMwzgrYImW4pQZqRAOO05PI8UB/vpVPgDg5aeWA76RrSY
         5AE0cf2kkGtQ8Qn+a5jd699WIaUPdmkvQsIb1MdhU3AExGB5C6cpr6ZAK8sGxGisVhec
         BIUwW7zh5BGyu2+ZWHsZ2ophQA1gPh7MSsDzHq/sCj1aUpHAJHUY4kD1rSszydnOACMi
         NEPm9eRAYxpZVcy0jqh5+LKRBjnsjuk2aybKIrO3bmTXmZry6uu4JhtV9Jiyrt0pucQL
         hDZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140077; x=1796744877;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=27u72wzXye0J6kg0s/fWf8s5hLbMsAY83+FoGjN+ues=;
        b=dind440YkAZZUk0ht4WigqssvgX9A8e5FmY+VJPWZhCx+ysunxK26wlcK0aksMSQUF
         C9pR6fgzglzY6BoUOymPpUCE64eWHXSfXY7ASC2D1wy2wU0F4g6N4/NSURzoKtzGNqVE
         vIVOlGjX1RgGFwW9Z1zzfb8U1vIXG6vDIBH/vplZr2dRg0kgqFHOBLU/c38ZML7RRzfr
         LdTqSXeqLf7QiXEEVERoDPp/vEYxsgn4LT4QKGgNpipB+P/8C5qWsu4k35gIedbvOYRM
         plXuSMK3wfzjSAtewhwOqq/8HuNn+hHQir8uhqs55Js6ZFHUG0EYTl3/8Uar+8Ba5UVN
         WE8Q==
X-Forwarded-Encrypted: i=1; AL+hErHaPjZnbe6+H3HgFgpE2jjAXVg/SkR1ClburQFHWW9XJZsScWhRUbP7d3TgBvE7mYdVpfKVTx+kSEBM@vger.kernel.org
X-Gm-Message-State: APuU4Z83iCa5YSSonvdZ3/geyTblEETN4WOUrfPBPXsN6HBhNfML8qKD
	o3YkaekGUnrF6cl+SgpJL2JeLQEd59nE0gQbh++zBIhabSjOuZzTew7p4NUvdO1TvD7Z50O43SA
	VebOsiu2zi5EzV/fBUSMtueASGelgTk0PrkUIfnyHAfiO4gAon32WK5jLcjhwaPXR
X-Gm-Gg: AZFdTZeHIpHg69CMGjcsKgKB/VWzxSDCWGKG6BiKcV0For5PWTW4jATVm6pgfMB3/ZB
	ApDCETSyq6DF4UGJQ1RNO3Re6l39WHPWiFynk88A0uskdoNoMPp/7QtiJQoEWcnLRt7I/kpJdpc
	A41lXRecXGpRHn7Kq35sju4jwgJu3jCkunmsoKXV4jaIM67Rns1fTJT6LVrquawma3CTypMjvZK
	4qpkrTr+HYhYO0Aki1SFFrFhBCplCB65aQqoTgBVtDSN2KbrKkGCwbCYi8+wVgjVBL+rlI1oG87
	Mk0zppW6oLbD9k6XwDZzB6SAe6lx3NqscrErgwFKPIGFDOwnIqipfS1NSnpG+dz1pu38e11CifZ
	JgJFuVbbBasc0pBN4ThdTo5hjwwVugBIGyCm0FjIk5P63CFlKJFJMhsMaY2WQdGIcue30IYrIpz
	QdluUktyE+pTLFHrL52EgL62a5nK14UtmplsmgvdwB721viFsdYqAMf2/KJqyk0hA=
X-Received: by 2002:a05:620a:a99b:20b0:94a:e52:b566 with SMTP id af79cd13be357-94a0e52b840mr2839507785a.28.1796140077172;
        Tue, 01 Dec 2026 07:47:57 -0800 (PST)
X-Received: by 2002:a05:620a:a99b:20b0:94a:e52:b566 with SMTP id af79cd13be357-94a0e52b840mr2839500885a.28.1796140076648;
        Tue, 01 Dec 2026 07:47:56 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70348718f8f.49.2026.12.01.07.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:47:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/7] dt-bindings: pinctrl: qcom: fix issues in pins
 patterns
Date: Tue, 01 Dec 2026 16:47:50 +0100
Message-Id: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACbsDmsC/x3MQQqEMAxA0atI1hOwnSKOV5FZaI0aGGtNigyId
 7e6fHz4BygJk0JTHCC0s/IaMsyrAD93YSLkIRtsaStjS4ORg0/yw82vyw3F2KVEEnDkPyna/v2
 pXO+GsXaQL1HoCXnSfs/zAgxZIFhxAAAA
X-Change-ID: 20261201-pinctrl-qcom-pins-pattern-fixes-2b3964b4df84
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1555;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=zrzbC1jhNibC0Ui1eLlKvGB2AwoWl0B9URGBJ5osIb8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDuwpho1MwAD+n240W27D3NzVFpUw9EYWsBgRZ
 zF8uQg1urSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7sKQAKCRAFnS7L/zaE
 w+oJD/0Tc3JSabs48MYpcZqullqtsXPEmD0RdwNMjEenYMZvhYisHl8iljvrApyRCn0sGoh2e6a
 1NYcB0KidoemztDr/dS2y2Fc9zrzbLLFpIYrniEHRM40ECUlSJ2whG17ns4p72Ys3ONM9jZ9Ypd
 JyZypZ0ApDvcrY3QiaoaKqAb0DiEm07vCSjVPsavfMcfn6KVYR7OoE2zIDC9DsQl1LZW5p+js0F
 2ry3fXWRSooHGwPgHePIlf8ffAoaibPCPZ0abM6WksXmZXEo4P29xlINdVyzV41yJA5+7c10Hc4
 +4Xy+n04UQ5UUB/oHpg1vWkWmRfymPQYfsj6+Ngc8q9dU6ksShiDj844SQtBMCduYbHYbWVzlqo
 7MgrC4KpQ2SBAKmB4xu9rzPcDPThjMGjpUaKOBLJhDaP42+vHEVp0RlxAU6JNs3AKnQOtJXsGw/
 6jRkyuOxghxorrfdAEBCmQCQIrHi1LG50gHU80eCwkPSE6vchal1245gstsNtGbHzXI5Mg5lkwt
 0vrEAoW/EoADXUKb2eiByhxDcgmJot7++WqJ2EoPh6tnjhJKTwjfsY5qME7zQHD7jyCnx/uQtZc
 dCFIcOVwbVPspM3SPWSQgm8Bgog55BSWWr3GpYWYEO1sI/5GOPrFgsJoDMz9fj7PIKFHMpSILfX
 Kvw1VfwvJZ39ydg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX769Um6JF18RZ
 mRaBC2Xb6QQO+yV7U1IcskLfcYPiERqlaNE5ykQh0L+Ho5C0O0jKXZIhtIwoKhASENyhDJRh/de
 fXuAiQ62pCzpWTv/jytRW/mFYXwToIk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX9b6YE47iojpp
 gtVv9CSQhdmQwdJZW6y97Riza0+mtIShIlfSYkXHzYf4WuU2usSjwFGHlnIaw77KArimEfh8KLt
 s9YiRSG9ZRGbtoMyRx1oNRURqtWm9aldNLxMx0IIFILzwI7TQfdkdwozUNvj/mJhsm76KVGKwwq
 pG3vrcaH6PQRJ+2dtRSFArgYD+zJtMDvx+Xw1xpciWuoMTnmGy7zJ0LqGLbKS0JVoJk0zbJcDQt
 vsRFRBzY4bUTNMe9o4JiQEu1f4xTXzkI0sLvGYpkX/WNzuVUMwYyQvJx1CPNkSiclHbs5UinW0L
 d9LVIBZKmObewoKWnTpYylrXGucJxmb4xhEO0N18Gpie419JJpl0M/F4DGMCw/s6xbmmz1h0tZ3
 syzT5InBJ7JQn0XzK/j98XQt7KAFD0eYmpXH/s6bXfqz3xEXy2yhVkngPopkFmMBpLVRV1tMG5y
 Y4Tn/EszjGhf2N9FXXA==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0eec2e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=VmZFZMPQselt3JyViF8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: sh91HtQq051g585Qob3aFf8uMMif0iEj
X-Proofpoint-GUID: sh91HtQq051g585Qob3aFf8uMMif0iEj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062

Fix several issues in the pins property patterns across DT bindings for
Qualcomm pin controllers.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (7):
      dt-bindings: pinctrl: qcom,milos-tlmm: drop nonexistent gpio167 from pins
      dt-bindings: pinctrl: qcom,ipq8074: drop nonexistent gpio70 from pins
      dt-bindings: pinctrl: qcom,ipq6018: fix the pins pattern range
      dt-bindings: pinctrl: qcom,mdm9607-tlmm: fix the pins pattern range
      dt-bindings: pinctrl: qcom,sm6125-tlmm: add missing parentheses to pins pattern
      dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: fix the pins pattern range
      dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an off-by-one bug in GPIO count

 .../devicetree/bindings/pinctrl/qcom,ipq6018-pinctrl.yaml         | 2 +-
 .../devicetree/bindings/pinctrl/qcom,ipq8074-pinctrl.yaml         | 2 +-
 Documentation/devicetree/bindings/pinctrl/qcom,mdm9607-tlmm.yaml  | 2 +-
 Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml    | 2 +-
 Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml  | 8 ++++----
 Documentation/devicetree/bindings/pinctrl/qcom,sm6125-tlmm.yaml   | 2 +-
 .../bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml           | 2 +-
 7 files changed, 10 insertions(+), 10 deletions(-)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-pinctrl-qcom-pins-pattern-fixes-2b3964b4df84

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

