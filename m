Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875461;
	b=OyGKO17Y9x1G6Hv3M6KfaHJN/ADd/sJ7Z5C8n28Z5lQQ0XhXTdK2WvDLdihNZQjGmzDh
	 v+Q7c5oT2a0eu4sRUJnSoBlanESKwpp+ZPKGrPysuLXquV579mVFagkecuIEHm+WxSuYX
	 5qjj94cCaCqLm8u6rDdOVflcnrDxatvGd1nyXSDSJykO1gKW1YoJb0/HVFUZS1rp33U7v
	 iVXrPFiPH96LxmKpWFH7kvSzv2enp8svgUSOT293j/IxmSt1vtf9YVmVTFtd/Y0HMKrzZ
	 qo7D/VZK5cVWcH3fBISGDu1Iiwkit6h5CJxRKU8CkpxNSKWbSGVaidLJm6K70O+pQWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875461;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=TFrN9ujxl+gMpJNFdh7cWHePKBOEvdOSCEvMe3aphrw=;
	b=mB/tX5Ff/G7vg626AgTjsxagUWRSGvhUnO6MaaGBYg9RHx2ZZN3Th1tSba63P1GBQqOp
	 MYYn0jjEaDr1zGq0KBGJskJnPGBVSUvkETgNw++rPt879J1+wEfVvtQtVq1cPerM+1I8q
	 DkhzvOcoHfNz6wKk/egC13A2ZjD1y4aot0gLd2Hvttaw5a7uqcPWsCs8Co0G/2c7PvyAT
	 fG/yHWypw2/7kkcCPFRcaPMKPSY61T+nqkKstVL5Ri4jUyIEWSU33YXeUh8WRii8LdZ64
	 ZyTNKBQf3vQ3aNClW9h5oQFkWYiUITs55im4DpCa4v3rK6MmpUZkBhB12V+cza3VPRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=MD8QdTfW;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A109B606A326
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A109B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=MD8QdTfW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875446;
	bh=TFrN9ujxl+gMpJNFdh7cWHePKBOEvdOSCEvMe3aphrw=;
	h=Date:From:To:Cc:Subject;
	b=MD8QdTfW2GpFpwvbSPtrzh7BO1VD3Iqyx7sY64ueXaYSfWRUfBAsFz/Mq6CdPOQ1L
	 o8hMWHRqs6uKeiFt3rPgr+2pU71KEKYhpO7WI3LJlsfMwr/I9PjFZf8mhKX0cRzHs8
	 NEPj6jZ2eZ8i+ahNXxmU/kSTVLGahTf+WwQZ0a9V/Y9/gXzisv9IMS3zYx3XD23hPd
	 ubCp59hKGD+8iGQ114HRfUYisgHsCaS42Yr5uCaVu/7NSBcWzVSFMbFPHESuOzk0lZ
	 Lu80ow4GI6he49a/LI4yTl8hdjuCtKbD0GLmxjGvS3Kl4LdjesLFseNb31uNO3KrKP
	 SaXxbVokLP47Q==
Original-Subject: Issue in man page alloca.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021746.000000006B0AE276.00232BE8; Sat, 28 Nov 2026 14:17:26 +0000
Date: Sat, 28 Nov 2026 14:17:26 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page alloca.3
Message-ID: <awridua1r_vJyDHQ@meinfjell.helgefjelltest.de>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Public-Key-URL: http://www.helgefjell.de/data/debian_neu.asc
X-homepage: http://www.helgefjell.de/debian

Without further ado, the following was found:

Issue:    built-in → built-in function

"The fact that B<alloca>()  is a built-in means it is impossible to take its "
"address or to change its behavior by linking with a different library."
