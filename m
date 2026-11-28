Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875457;
	b=NvIiY515ltDNXgZD3qCYgZLdiF84IOSikeCQ0GQBvPKuLpzhdmB0lESV1h0L1f5mgymN
	 QfLjFc754dlQysywewPQFHeWRBfwt/V5BqNBl0ctB0BR8PkL8TeOd+eyYLwHvuC/FbFaF
	 /e8bMQvQPpkKEQmYOZ2Say3ID2kMHNybJu/T16ErfmoCAegehEV3Po+pmpmelNtn6YvPc
	 rOo6vbjjqgysuGoxZp7YOsOQD40NU0Re/OvEc5pRaKtBzmREuR/4q+lkC9BbuayZDuFLf
	 Uk1yzFk3pbHm44yWlYPLxtJ/q9m18SxmM3tFXRJk54MTjJjTyEv+ZNswLL7kMsD9wiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875457;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=t/PVuBJ2RGbhActQtWuLMllJPu+IhhtJ6/CimfsOqj4=;
	b=ukOYfUlw3Kopcpa6fAqWs9YPMxTHPdVdLktbrVWED5XOKgYQc82B8wdnXpJKXF7Gr0q/
	 UnFQ7da0TiSmJXesz0l+ZutwvBqRXSoji25cOfoV3sv6/dBfkqm81QED+g1IQcdCxm993
	 Ap0oE8U8oy3JXP/Oovvft35JVIluHAtdCSB/xWdgSVrDqOFygqNmj5cxM9/n+kVRv/hrR
	 Sc+c4q9xj31/U12726AKTEkSik5dnP2MunIriN+vKCrA2GtVOlO3P5Bb5uKjgzBGLv+pk
	 083Esfdld74f1jd6tm3Vlf/zSjh/vWhJ3UAqAFTGQD7aCbU6TSiyz6mgCmWt0j94iMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=LXbtW+Ik;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47235606A33F
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47235606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=LXbtW+Ik
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875444;
	bh=t/PVuBJ2RGbhActQtWuLMllJPu+IhhtJ6/CimfsOqj4=;
	h=Date:From:To:Cc:Subject;
	b=LXbtW+IkOXBA3vH/sJm5cc3iIv1v75+NWrlm+l8V6Q2ThyYG2zFEbMC+W2qDAz+h2
	 ht1oCluQDGdGQCwhHCs9raVJnXunsMvlLfDdQUmM2VEG0W7/leHI2iphviJcMzfXRC
	 jwdUxYoxTyPPyMWlBWFTa7zpsQpgpqgv8dd0Ddm1yuWq/Wgb+NCHP9VA/1PADjxP1v
	 EEsZ3si1VN85GjsSCS65uD4lgbhgH+yGp+hdWFNxUhqn5niiNosoMasS4CdqewQCFl
	 cUhCobGjEFFt/HGfViZbsr7+hWLFlwmfA0UX0hCu2CRn51QmBnq4nUC8+tP/ewVKCY
	 pMngxlLXCTJ5A==
Original-Subject: Issue in man page proc_sys_net_ipv4.5
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000215F9.000000006B0AE274.00232A71; Sat, 28 Nov 2026 14:17:24 +0000
Date: Sat, 28 Nov 2026 14:17:24 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page proc_sys_net_ipv4.5
Message-ID: <awridFvBuCIEf5_K@meinfjell.helgefjelltest.de>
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

Issue:    No section BUGS in this page

"Allocation of ephemeral ports starts with the first number in I</proc/sys/"
"net/ipv4/ip_local_port_range> and ends with the second number.  If the range "
"of ephemeral ports is exhausted, then the relevant system call returns an "
"error (but see BUGS)."
