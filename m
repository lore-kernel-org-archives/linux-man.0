Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875464;
	b=wAnd1ItXQRXkdGF9fW68Kf21Tft2tQc/1QZUNyk8Y0GdF3YW10hu95VsLlakOTzwW+tQ
	 A2u7rKibJ2Fc77rjFD1wrFOUW2E8AAEkkrmg9qP0XgbmbjHSRvvFMeP0Uxh3aTnWzPVdx
	 eEkIXUudH4ewM/wosJ8LfnV0YpK8O3pyLy7nz9iCPBTJDamklBU1siIv5K+bW7ghLORJ4
	 6XUr9fOoUWNk6mKqMtuuPBPRAu93loq7o4DVZv7aNjxQrzLsbXkIVRf2uYOduggbFFWki
	 HolF7xq2a/h7K8D65aprEeHnCF7700vQXQ6K/DTFCvLZtnQlPFgNk6QUkNqxtkj66dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875464;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=WUr3a2SVuFpRPVqUgm3JADxYarhy5/TCFuMTac0U9go=;
	b=Mnpxj37x/6IHuCUEslr6GZajq8SXamsPXUwhiNby16PCzHszb22tymo9VCCintNttIB/
	 IXgctC2DLdewA2InOa/Z+sC3+3UgP7llJrLmnLyW1YKLVZHKzcNvYc2Q8O63vOTZ42SRJ
	 WVjB66s/TeCM5Z988F5HVtifWuW5g2LstCaiQMxrqh4s+L+sCSw6cp2atKVx0fTt6obKI
	 TVOp/hxmxu78NxdTFgW7oT5gsvahv21OMWr8xCIMCsKONxcXUK8P2Hr1S+rDuBh+16j63
	 72ouWA8LAZGJpbRIYUVp8nl7B3Xh34I2suW5wEQcl1pcydIzKzV4XIEW+In9BhRs63w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=uMcbOtRw;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBDC606A31C
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCBDC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=uMcbOtRw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875448;
	bh=WUr3a2SVuFpRPVqUgm3JADxYarhy5/TCFuMTac0U9go=;
	h=Date:From:To:Cc:Subject;
	b=uMcbOtRw9N6XHTl7WKJ4eioQmP3oTFPhbIPsWy0CqMIBjrZXLzyOSmC/b22P+k4qL
	 y4cmHJluwESEQzAc+15LsKhhcQYmKQ04bsykBk8oxZ8CjU+2YHq0h95rE6ZC5wUkLu
	 uaCx1V3tYPOfw7gYePFIhVjHFeaaoSBEdgtXk5o8E2z2VIPfHB/Ha70gZky2S46ns9
	 Rdg2HlQLpwVT385zbcBPbp92crxAcAPGSza+DeQDb0pechVGZm9B9+JmWaktY0Z0dR
	 Z8PDp9ciTHWXjaRX6q557v0GTxl6aNa73dBbkdbzaAQa5JrVi32sPrPxNkB+nF5xK4
	 BHmz2vv6koJoQ==
Original-Subject: Issue in man page strerror.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021832.000000006B0AE278.00232D1C; Sat, 28 Nov 2026 14:17:28 +0000
Date: Sat, 28 Nov 2026 14:17:28 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page strerror.3
Message-ID: <awrieDbtQ3hOyxVP@meinfjell.helgefjelltest.de>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-Public-Key-URL: http://www.helgefjell.de/data/debian_neu.asc
X-homepage: http://www.helgefjell.de/debian

Without further ado, the following was found:

Issue:    The title is not understandable any more

"strerror, strerrorname_np, strerrordesc_np, strerror_r, strerror_l - string "
"error-string"
