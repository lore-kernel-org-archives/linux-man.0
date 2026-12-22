Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.223.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962029;
	b=rIhoPPCgguNA12FoB9ynrmP7sjxIC16o9KzSkbmffcVWJaXvrNHbD52TSn1kq9i9ljbY
	 FlhB2j77PgxE/rm0yu98vnQBVN+plL0r0XrdbiJQrEnZvJW/Pz4/PUwEg5aGVQ6bL/pm8
	 2yxt4m+gWd5BMI/jlNd3cpP0MsaZ3e45AzfIRveDekhxas0nwiKCxFAHgJbsS5GxQdEtj
	 UiPEbGJ6q+uv2O5E3H31jI9Pn+jflh82aHUx+IHGAc9SEvhyZO4hU/S03cjqm0FvbSYAi
	 rpXNAGS1tjB4zhMbAHhEMA0UEBSZ8R9CYxqw/Smir+MIe6DnwWkqKt45D1OW/LNvmzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962029;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Cold-Callous:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-AuthUser:X-CM-Analysis:
	 X-CM-Envelope:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Cc;
	bh=IgyNsu1tT4R+LG67qNwNhnLHtHEFtBaOHFZpm44/mJA=;
	b=HdClw1hpyufgwOrtflRFRsYPyDhbvzgh8UcqEgKI5ovqf88FtZ5xqTpMY07H5odR2osI
	 xnzufXXsAfboKC7y9wvCiZVTaUa23nwhDcaqoEcsRqPimgslIbtqRqhKcseuP63Q0rZET
	 Dc57juArkfs86NsS9CAzDF8/qZL8452dF+kUaDymVVzn5xZcN2nzDxT7f+8dDl74HH4Et
	 ooSxl5UYyaVamIAc8MQzTIcHhDZm2YmhXQHJyc2GWHTIXbtqt4qEkfpOmEcabd8hm4sYW
	 aFMigbPsQKUMjEQ++IiAB42QoN31KU2qqhmUXW0FsRqldbmmJLljyXedSBVw0HObxqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=editorialinks.org;
	spf=pass smtp.mailfrom=editorialinks.org;
	dkim=pass header.d=editorialinks.org header.i=@editorialinks.org header.a=rsa-sha256 header.s=hostingermail-a header.b=roEkpOMM;
	arc=none smtp.remote-ip=23.83.223.165
Received: from sienna.cherry.relay.mailchannels.net (sienna.cherry.relay.mailchannels.net [23.83.223.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5E7606A31A
	for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 17:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F5E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=editorialinks.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=editorialinks.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=editorialinks.org header.i=@editorialinks.org header.a=rsa-sha256 header.s=hostingermail-a header.b=roEkpOMM
X-Sender-Id: hostingeremail|x-authuser|penelope@editorialinks.org
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 5B49A3E1F2D
	for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 17:53:42 +0000 (UTC)
Received: from fir5.relay.mail.hostinger.com (trex-green-0.trex.outbound.svc.cluster.local [100.100.223.41])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id AC2443E1DAD
	for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 17:53:41 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|penelope@editorialinks.org
X-MC-Relay: Neutral
X-MailChannels-SenderId: hostingeremail|x-authuser|penelope@editorialinks.org
X-MailChannels-Auth-Id: hostingeremail
X-Cold-Callous: 06abec8c0289fb03_1797962022270_2278857678
X-MC-Loop-Signature: 1797962022270:1523353395
X-MC-Ingress-Time: 1797962022270
Received: from fir5.relay.mail.hostinger.com (fir5.relay.mail.hostinger.com
 [148.222.54.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.100.223.41 (trex/8.0.2);
	Tue, 22 Dec 2026 17:53:42 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50IjoibGludXgtbWFuQHZnZXIua2VybmVsLm9yZyIsInR
	lbmFudCI6InBlbmVsb3BlPWVkaXRvcmlhbGlua3Mub3JnIiwieF9jdXN0b21lciI6InBlbmVsb3
	BlQGVkaXRvcmlhbGlua3Mub3JnIn0=
X-Hostinger-Mail-Id: 9e236bb5fe3011f194dbbc2411568007
Received: from smtp.hostinger.com (46.202.197.66)
  by smtp.hostinger.com (KumoMTA 172.65.255.143) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id 9e236bb5fe3011f194dbbc2411568007 for <linux-man@vger.kernel.org>;
  Tue, 22 Dec 2026 17:53:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=editorialinks.org;
	s=hostingermail-a; t=1797962018;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=IgyNsu1tT4R+LG67qNwNhnLHtHEFtBaOHFZpm44/mJA=;
	b=roEkpOMMbC3PST6p2oxnTAgGTccpIYp8dys1pDJtv4MDERNILhcIik7EbKYoTk2ifqEapH
	lFiVgOXNCBmPRNq/qKcrGHaXbcD1pwP4bttYsytgU7JH8h+j6TjeX3RwY9brp/6k33vW6F
	0kFlU1/5m5vFjFhGaWMbMLQQ46GyfOvNTd5SjRk88umj8Bl+zBB5b8u+IkKWtHHNvTHeR3
	lGeX/fTCmwAx/caiwGKcSRFKibnhaW0lJIaHMx0eJhjdg1Fll8Q+1y9oa14YP6Jp/KlTMu
	rNtW77JSXUp3/bRiirUXhbjY3gvkAmnwOmCLKi+jI0FDJcUzX9eQf1V5ZWtltw==
X-AuthUser: penelope@editorialinks.org
X-CM-Analysis: v=2.4 cv=fOFr3oae c=1 sm=1 tr=0 ts=6b2ab922 a=Um5+JYu69DgARmnbYJSeOw==:117 a=Um5+JYu69DgARmnbYJSeOw==:17 a=GcyzOjIWAAAA:8 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=5rpJ9LIhf3wJkNS_AxgA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10 a=hQL3dl6oAZ8NdCsdz28n:22
X-CM-Envelope: MS4xfKV/r6xGM9lA0RGDURBaIQp+qSiRCAKDxvMQU143SCSeCPAxb93L74+quiRDDsmzPeqF+0MmXkSHXuIpp/WOeGGaeaNICzs+kDJSSpWO5FOu6ncO3v0o YVmQu29ytZareEyVesooxQTSMclTOLx6QSTkH1UuG2vs/01v5NNa0GJEcqWISUYtLMwDNqPuPrgSbdmx3kpsDcaqgeltxhwjyTVEDJ8BGvKsSEfISzskX7Rd t4kCucaVKggFAZ8RUZ+sWQ==
Received: from editorialinks.org ([46.202.197.66])
	by smtp.hostinger.com with ESMTPSA
	id GH05JyG5KmuD1BYA1mL8IA
	(envelope-from <penelope@editorialinks.org>); Tue, 22 Dec 2026 17:53:37 +0000
Date: Tue, 22 Dec 2026 22:53:36 +0500
From: "Penelope" <penelope@editorialinks.org>
To: <mtk@man7.org>
Subject: man7.org: Publishing opportunities inquiry
Message-ID: <357f80190f82274c09c297e5@editorialinks.org>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Cc: alx@kernel.org, linux-man@vger.kernel.org

Hello,

How are things on your side? I am Penelope. I'm reaching out regarding possible content publishing opportunities on man7.org.

Could you provide information about your rates for hosting guest posts? Specifically, I'm interested in pricing for both a standard niche article and an iGaming-related piece, including permanent and 12-month link options, along with your article length requirements. We would need two dofollow links included, with payment made upon publication.

Looking forward to your reply,
Penelope
