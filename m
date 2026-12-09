Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829512;
	b=0k5qNVk18zQhzJ+cLdw456iU9/aSuGFZDIjzx8KLgBm3Gf+0hcRhRrC2t86eb74YzO5L
	 6z07ijjtFHE0YmFXUjd9io4cCysKi40+PKLTb9UA8MhbmvD3n7FdhTKM/gvanrVwytXgM
	 aWOFURBqjJgKGyV/biC0xswHb05TSTJZr2rqhPY5E8D5sQSImLamQUe/24itgr6k+EekM
	 GAVVnDz1mCb3vIIq1hyO6MESxeVTxfaSTGRETPnI+zctrDkeyVfCQ3czLIYgZ20Rkd1LL
	 f2guPlEjsDKmWlV2mJrJDUt8jDlLD2OgRn4IgsqyKGM3oCnibcDKHDEB7mvyv+gstCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gjqFdRGaHzNcgjqJ8dh39KNn29+6S105TKUaWxibOM0=;
	b=Ah2u+c4troid6xlvxn6NbY10PUyKSHsCjeM4UOBQfwzs4ndOmPdXNRfiixra+fvnbwLb
	 sdqyOLMBvTs6tdgkWG0dLUKXYSRsgwL7uD9t7/m81lQRpZlq3nQruRi46qkGZ1X+EQX5l
	 GqtomujtyyLaKzNzMRTm56AJPer8sy/RfPt7X+8GGBFld/HpAspM6IUro3kLr/9D/Jgdd
	 FaAkzMv97tEISeauwEVsw51CgoAXH0j6eCV/ng79mtf0Rzvs+eARXsIfK4WSB+c+E2Ael
	 +LuuwDjqYMYDFGvoaCJAhGKAhZS6R2KDzD1mvs6wlxrOIxfOuWMlBIEboRxZOsKt2cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z3xQt8T7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HD9f9M7S;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270A2606A680
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 270A2606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z3xQt8T7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HD9f9M7S
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASU243665882
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gjqFdRGaHzNcgjqJ8dh39KNn29+6S105TKUaWxibOM0=; b=Z3xQt8T7v+ICsFEp
	CnO0ZIP2jizjm6HFglb5JUn+zpwoNJp3FxrZeEuTbCVMQ16bu+a0I/92KLe+Oed1
	ymzguOL76JOstQYkGc1MizkexuorGOnRbzIgyasYR3koz8DB3swWTYf9zIYS08fv
	2UtP+7hJZdAub1Xkp5phprBi6tmCcIK9C5pUZKapMSt0xXboEt2A2vEKffG93hBL
	XgLMNgxkPXkgCNpbD0YxqW+Sty+QUuMo8f92YB1BXppkNyeoTRJGdlind+WsyJXg
	401+cyo8wY5ur7jHu5mqBJJTjVHuNm3kXErkzZqA4tBzgkn/imliK3ckZMtJMwyR
	wT4Jow==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab9xq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:30 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f045c61671so992226e0c.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829510; x=1797434310; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gjqFdRGaHzNcgjqJ8dh39KNn29+6S105TKUaWxibOM0=;
        b=HD9f9M7SGHzUhcQf0kelIRxJhnilMpj8xDM0dUpjX7Qm9AMedvX9fvhWzoHXep/dfn
         4RxJthdiJ7vlmB0cz6NjiTYQFsP8AZ3GElh9Bzyiwcy/d3QpOEd/4hIP1PCt8XZ6hLlV
         YsWuHt/8TeZIyNrqULZYwx2NkQIBpAv882O8XVTaHmEHK29WAIyIEtgGxefzRqimj4dh
         LU1X0BpnB65mhmNlzJAOrgNvDASMOPrz1Qcvj1OXPvTftFYR+jS6JVyjdgEk01A+uwGV
         sfkD5vO557E9VoJLSpPgXpbznWVQz3pny8dKhOtqnHyiwuNrvDH4wNEch8PePs28sx5c
         YkEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829510; x=1797434310;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gjqFdRGaHzNcgjqJ8dh39KNn29+6S105TKUaWxibOM0=;
        b=QDohgoq3K+IWQdjIx/cVmNro324T2hjexe0GqsBA532bp0TPKnna2RRvBbMkYZ9Goq
         Qx+g332LuZrslx5CqK1LEV8Zh7Nwsn900+XvpWgTUc+rIeE7KPKEiF8rzO1mzbVQ7paC
         Et9vW93tghYrKNAo7+sWYHcMjz4wJqfLB1fI4IupePH/gt+2K6M8/HuWgEKpPoTqt1n3
         hk/IdXFe+9kzMCF4cIdG5PSuVMf5vmrpNeu5Ib6cRnac+4ryqCkSTU8sToIKGSq1CECl
         jUAtRd+6Iqt73cOsBjGY4F/MtbgIfMvDKZ17yCPWgB9KcGaRd8J7EGFc8+ZwEFNS1G6L
         9zyw==
X-Gm-Message-State: AB4q+uFxi3Pn+Zwvs5U0+ovSIpSOnwVbLfalpsuG3AI/AhiN5uW3lkZM
	3pVjAgIlTHeNmmptgDe2ykDSAUnkTf8K3QN1/jXUxRElz5iYuIqH95KK0foWr1FeBayh4AbO9v3
	Mgz4QmGLxThMsGAhzK7AOSn9Ek7/mLjOhAb2m7Q3hC8RX665uzhfcHbSms9ZzzSe0
X-Gm-Gg: AZFdTZdeHEOn+PR5YJRfbsLy4l9dlaiOHU0jfVxp/1GHjUGTeIOH7n4tt3q+I7WbCOu
	gBy1FUQ5rY9Txlw5CTiS2+w/KPMXp2L8kxIqjSnxqKB/YnBPts0Qz9Cw2QSnxRrAJgdvADtKKxz
	zGEc0ZXj5sr0z5TsAPZP5qN7QrXYVPG16UVK/SOSScUHXxg7uTNcjeIA7HmozRGXgh5DBzI7r4r
	BnpQXuFWyCZtZgG+Hos/pY8yB29YtNFFJMkyh3fnhRml4fMnEW+B30df++CQjri6JQ7DdLiqQ/2
	wPj58ba1cYoMNTclGgpedGzu8cIO3lDTPjh8mzL3eQPWqxxtO/8iy1R37Rf4JexvwCN7w1A4FgG
	NCkEUCAPnPSvZYYlVMqM1fCxZO5UKIFlwHR9GbyNb1I99pSyOf67oI1Cob6J/Y/AzaKNGxJ/x2g
	Og3ed0bnfGZ0vMpPAImQk4h/cRj8FboclWpCovY6++ZLt6Va5ZifH3PmBQdNlbLuc=
X-Received: by 2002:a05:6122:1806:b0:5ee:13ad:6c8e with SMTP id 71dfb90a1353d-5f0532fbfc2mr1048222e0c.17.1796829510156;
        Wed, 09 Dec 2026 07:18:30 -0800 (PST)
X-Received: by 2002:a05:6122:1806:b0:5ee:13ad:6c8e with SMTP id 71dfb90a1353d-5f0532fbfc2mr1048193e0c.17.1796829509684;
        Wed, 09 Dec 2026 07:18:29 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:28 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:12 +0100
Subject: [PATCH libgpiod 02/38] tools: tests: add a test case for gpioset
 interactive blank lines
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
Message-Id: <20261209-gpio-tools-fixes-v1-2-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1121;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=JATu5zXu75qKJhR3nVK1oLD/Rk5wdjPAOtR879Hr5y8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE7hvHLZQZlS3ymYdrfB38jYmtpbsm5wOq4t
 pYtsB73YK2JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxOwAKCRAFnS7L/zaE
 w1L4D/wL9i+l2YN53aqFH/0zQowqQY4L2P1Gk7FemiV4FkHm2/q0BdmiCBsRTgyF4cbwIaSotMz
 8CFvpRTJltvfGd23JZkEPNueKrL/lLYbt4z/5JzA9bjJ/FPjzpfRJFWy7xLYmAgiAxq9GriohPj
 H7XuDiDPSzJ3NUAJYMo+f6BFiGvP2W/HMgu6NkxqgP2Fc/M2esie+0O4WHRseM8kDddD8b7cPxO
 rFwe/OCAGW9kYfZ52OQoOywsEYO+rHzdNE/JzaHDctA2ZYvTgw1ricV4xzWKmkwv/BEC1RNP3fY
 PPR94EtMglehgb330yBksyvONZXju7c0XAVfDKNobRFEec6cfZnSYLIfubjpqHxhSJcu297ExMj
 hhg/g1TDlEDjPyaLwuDqEtSSiXbiuSiAntuyICRnRFcquQiGj2kk1mJDm/yylhrQufpzlkcnFRc
 zX39fW8jmgq29M+MjyIRtshCOZaMw4R3jDymaqSD2tXUU4BQpx+74LrJd4wOePhwkeoYQ50N4AM
 Y/VM0sUBx9n4OumrQ4Z//t3gV3YmrMB0Hvxd8YGUbH3Li1J4qgnHiVzpSWC7n4jU7Z8Lkb4J2q+
 AMuy329Pyl7SDaWH3BNG+sLsO8mFGOl2V+jtEe+2fk+ywSrd4Sk0PlDcTYugyoN6OzCXTmcKmGN
 a/W4b3Mn73qfQaA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b197146 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=onXvQ_o3RLguWEKmkp4A:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: xs3oQOPWwRVIcmmaO-Bp7oKgUd89fmKD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX2QV8Og/oTeRv
 wI1SrR1/VtzqE7zRWgBvKyzSpCuLclGbWrwnS31g6RiErtdlYCOsyjcoqXMPjZmbwRA8kyF7oCv
 pXQplFKuSWDgLMOpIsFz2P7A7VhUMctPpCtt2Ky23ENd3JbV2PgBnHxHhgJQFNirLdFd9i+AjdR
 M0aMMQq5bfOgXKgDRtZoJVy5JKQYg7uYNj6qLU8chrAbnLBZ6ko22/YR9IPlGjSngDSv9f5w8uS
 ksol2ZI7mEpkh6ZmswMGDzrEaAIDMfJhapx3HvZXbaQDIQgXJZYbcVbRyWid0i4WFJgbrQ/8I2Z
 rcSW0DqnmdhM1rdu+LisIP+X1Y8ITlNkn9Yeas+w2stQyrdFZ0C5pfFxKxA+H1LEkMimISTOZuV
 oMNcCyUDUzaHoo5OvzS2qooQJQ7ZlxvOdtXh/xJuiT/b7ghxL2h4HrkowE+3wBGLEtLVO+dB5mB
 bKv3pU6Tzh6ZVMIe51w==
X-Proofpoint-GUID: xs3oQOPWwRVIcmmaO-Bp7oKgUd89fmKD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX+RmrroyJjjPU
 eBAo2c4sZ42SB9kNIi7VMNqbueSPlx3VnwLjzZdEAjFTLkm/1QTYy5ne4ajnxVDhBhx9gjBJO9s
 JaRaYgmQzfI+85WtJwk7/30nAeHJQqo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

Check that gpioset ignores lines consisting only of whitespace in
interactive mode instead of crashing.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index 8a413bf6e66a25dbccbffa9eb683da0902c525b2..0391f543de72fa62987e98ad234c08deecac0e63 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -1189,6 +1189,26 @@ test_gpioset_interactive_exit() {
 	status_is 0
 }
 
+test_gpioset_interactive_blank_line() {
+	gpiosim_chip sim0 num_lines=8 line_name=1:foo
+
+	dut_run gpioset --interactive foo=1
+
+	# clear the initial prompt
+	dut_flush
+
+	dut_write "   "
+	dut_write "get"
+	dut_read
+	output_regex_match "\"foo\"=active"
+	assertNotContains "unknown command" "$output"
+
+	dut_write "exit"
+	dut_wait
+
+	status_is 0
+}
+
 test_gpioset_interactive_help() {
 	gpiosim_chip sim0 num_lines=8 line_name=1:foo line_name=4:bar \
 				      line_name=7:baz

-- 
2.47.3

