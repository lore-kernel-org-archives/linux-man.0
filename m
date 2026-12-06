Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569287;
	b=M9opvG7Q1jZLIcmb9JSJjrxXqwEaDA8wnt4KB01sdPvTm0fpoB45x1ZO0/ZJuGpttRIj
	 TUzyJ0j+b+XBTEOk+54Hcd8Ji/6sgvq7vwuMj2honMEkshfIUJRrXmTpsfLiMNaGPPiN2
	 1RbvFyLUs/R7RDVDtGf8LGNseggplCIeyGaw8pXKgfAQ6F4tefu1fr0XvrHr98IgRsat8
	 PNhtaE2QbZiWIdaQ1+pKceo5bbg5aqDZwo7e81ZFys15Vyb0uUG9osDT8MtAjZAiWyr3J
	 N85JXfreyu57boZYpX1X9AEc/38VNiaPV3d2mJsdC7I7sWff72zGf6/JYIxSd4HTgvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H1JVXhBErWO6NyYVZHIPSHxYMqROqy780Df4Guh8ypU=;
	b=Pfg9N3TrgRL6PH9oHB6pSjyFMOMuCzHep4WQMU48hR2AaGqBtTVhncIN/WKgflxbEYWL
	 IiBeNlrgRtgdxtmcvXHYXSi+wZ4s3IpvxwjdXdwE2izjzwqvRKOF1wbFdJIfR1esC/Tms
	 vf8gCOxiGZDcTN5bMGm9W/02HZxqclE00LrWs2Hq5Ti4Xp5gKTbnvxXMttzUjMnKXIsaB
	 /9uOWH/8g3M799kRLpaofRqa6Vwb3PwtDKlJ5qcCAQtSRVxhAtgTllanr+exgmCwm7p0n
	 NoHPquOr7r/RhkX4NQEHPooGAhz1QB3tKbo9jYqjwD2Pzg1AqjpnJwO3UIlECLcaYog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=guKcrgZj;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D01606A31F
	for <linux-man@vger.kernel.org>; Sun,  6 Dec 2026 15:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97D01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=guKcrgZj
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1202358f8f.0
        for <linux-man@vger.kernel.org>; Sun, 06 Dec 2026 07:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569286; x=1797174086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H1JVXhBErWO6NyYVZHIPSHxYMqROqy780Df4Guh8ypU=;
        b=guKcrgZjgtP7QAtydTrcBNkIfIIqo0Zi9IdznmvqSmH5Q/fe0NtCg71enI0lJUh6ln
         CRASYLsgSYuF+4y/xVnDuDdcCV6TVkaw28+yUCO7QMVAM1PCepdETr5KZtOnjrsDgUqN
         USzdZ8hBlTxLLinUPsWTr/ba60VTQglKEehWox41VzamhXGrNvmE7kS2XYnmjq5UK5VP
         xwuIqXxSxSRtkL4myhDES/C99RMoWAz4Qf03dV7Jtuhudxleh/0qRA08qVM6BjWnxegH
         uD5p8GIp3NyEw5oMUWHA7P37pboAX4+zkoioTp2vNA8czShoNexYO+lIB6XZvblBq5DZ
         0+5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569286; x=1797174086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H1JVXhBErWO6NyYVZHIPSHxYMqROqy780Df4Guh8ypU=;
        b=12UDDSR3yEp7xW383rquA/tpibJyaUO6OUcKL5atC8LI/QPUfBrB93S2FOZivKV7Td
         p7/eFR8kUVc7JYQNPZMihmv1cjgUdP0S2FBNoH+L+W2jDvxbbPy1e5PG6OHkUDBix/ve
         xAeDOM31G3qHEad0QnAOoPpyLZASzTTn90v0OcJsbX+KCsKheazjmgTd1jPRYlmPw6sQ
         jbDe5jIVHwAshC4befKfjcuXaEkMeJWMF3N1deyK5+fiyy3YMYcLXcQf8IXsaMb00F9I
         9tQP5FcDI7IGVII2OmN0DwjypNsMxyziIwErsxGBrepYs9uSmajLUaLA/tT50y/6/7IG
         XV3g==
X-Gm-Message-State: AB4q+uGn0R34hLjN0GI4oNw0TTw5qJi/8kzxI/LgaZST/CjC9zQAIAxH
	9pyWz3ok57As2vxyMFG0ldYNeVACQy7fuJdXfBViiqnN6LCBUs0gbn6JVRyUrg==
X-Gm-Gg: AZFdTZe7JkqWFSpWk7RcMvNFjTWSUBKsu2EITNjS3baWFRNdNPVPAF13+KBZ0559np8
	N0dondTo4+VHrn2xvrB4XpqeUEZheWr3cQKUJqdfH5Z68jFSc7O7Kclyq2DaeJXno7u7Ms4WLXJ
	hjSGzoXywfI7q3OdpkvjpyqCU4S4uP317IWfYe5QJU48GeYPVPKO96UbOpcqxk72m5VG7mCRLk1
	rhfm+rVVs3leBcqB/JOh9M04khKOi0qnUps3Oh+hwmUmaE/yp+U95oB1gxqQ65geKNJ9sWvGCyW
	islzrATPlLnEiQDsy2LV25zyjFcW1qD8ukqofGSVL/xktHQ4ndTR3xVRjuwbnw74plkMb9P50pf
	RpIrIszVLG5PfjPv5iUY+M8cfXW9Cv9DmpMkwcPo9Nh50BVafPJqOAdS6zcMD/DligjRC6d1DTc
	NN5lnNQt5y6zcjE9NqxkrbEQYhcQBir+28X/xyW7KTQsr6KHqpDMgXDbR4zahdS61/wnsZu/bwg
	nQ4kS//DG+uxXz8q0IKBwb54XUbmPAW7R8oJYUMWBfkK/qrQpAKLZLx/MRsi4tLsXHMU8htbaXJ
	R9OVWD5pozBKR7rSxUJywNlCf4H5JBjdxufEvxMBdbdZcIpJgTytJqBmng==
X-Received: by 2002:a05:6000:470e:b0:4a7:69c3:94d5 with SMTP id ffacd0b85a97d-4d1e9b1f91dmr16138720f8f.28.1796569285914;
        Sun, 06 Dec 2026 07:01:25 -0800 (PST)
Received: from PWS-DIONISIO-SW.powersoft.it ([151.40.37.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm17725041f8f.22.2026.12.06.07.01.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:01:25 -0800 (PST)
From: Michele Dionisio <michele.dionisio@gmail.com>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: linux-man@vger.kernel.org
Subject: [PATCH v1 2/2] man/man7/tcp.7: Fix the maximum of tcp_syn_retries
Date: Sun,  6 Dec 2026 16:01:11 +0100
Message-ID: <906d15de02968d24b04510e53d4a2576c53f0382.1796568595.git.michele.dionisio@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796568595.git.michele.dionisio@gmail.com>
References: <cover.1796568595.git.michele.dionisio@gmail.com>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The sysctl is bounded by MAX_TCP_SYNCNT (127) in
net/ipv4/sysctl_net_ipv4.c, and the kernel documentation
(Documentation/networking/ip-sysctl.rst) already says "Should not be
higher than 127".

Signed-off-by: Michele Dionisio <michele.dionisio@gmail.com>
---
 man/man7/tcp.7 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/man/man7/tcp.7 b/man/man7/tcp.7
index 00cf226402c6..b324d2a7caf2 100644
--- a/man/man7/tcp.7
+++ b/man/man7/tcp.7
@@ -839,7 +839,7 @@ .SS /proc interfaces
 .\" Since Linux 2.1.38
 The maximum number of times initial SYNs for an active TCP
 connection attempt will be retransmitted.
-This value should not be higher than 255.
+This value should not be higher than 127.
 The default value is 6, which corresponds to retrying for up to
 approximately 127 seconds.
 Before Linux 3.7,
-- 
2.43.0

