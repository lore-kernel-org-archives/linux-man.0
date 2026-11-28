Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875464;
	b=hHcrBKduWfYel85nSDTp0TqhY4q7SatVPH1CgafyH69oxHjHZqSR2e8/o8LJlhXhLVlK
	 C5wGPZOWYrQjLXkKDGwJA1eCN6he/s6sPoVS9r/nUjhREXe3e8eoWUmvSZ0upAA3/j+Tm
	 vqocXM7Y/mJRovHZDMx4SeRx2oDtaI8gdn1I+je4jhXxsiwCNRrBMb05+y+bfh1ILBACI
	 C9zslpV98AjakbIPz9HKtjB+wscGYt+L9FQmw9EzE0LYn/Gah9sqBfYiDWc+CxLKzs1Ai
	 RYW7/z1jFIpoNCHOxMaRJc7mBAbHmu/JzYSVOG769rPPqeSndrHFEl0ddVk6hCDVhCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875464;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=CW+p8zDNytqUWAgzc8vnmF7MAyjhhDVjXuK0Nb0Sgk4=;
	b=cncwUPotgnmo/Kb+WJuAHJOMshR5ue0+syHhuNSb0QVwmMU/r0AaJxZ6OzbSPOHr9Hw2
	 kUP8y5q1TI5aN1zCI2zMrarPZiI0tWZtHNB2qa0VWcMBA+qy9gKHb6CBIKwujR91OrcOJ
	 5YL9WEWQiTUbXHwl8JRlpOvEtR90X5Ty5N/MNY+XcllzORB0gaOn2J739e1bmLfdkNpYE
	 2TtOUlznX+WqrJ+bQHpX+tJ8fz65Al3IaH8B1wtnF1vOXTYL7umtt52t1o30b1cENMDCG
	 ikfDhdkHsFzldjuIOhInTHJZ1ppCxXMg9nG3gmjGJ4XDYXXhF+0zVDDQqMJulGw7WFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b="n/cxvImR";
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD57606A326
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD57606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=n/cxvImR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875448;
	bh=CW+p8zDNytqUWAgzc8vnmF7MAyjhhDVjXuK0Nb0Sgk4=;
	h=Date:From:To:Cc:Subject;
	b=n/cxvImRdsRvRyjx6zjE9DEDxbTMACRWmGKKwEMJ1piuqSQRIuD+5UogRX/iWrdQJ
	 CDmNBgMZ+sOCDZLMdoj8BBE4DXx1H5TxWa5UwxWZXMalTk5OG3kUxUTZZvYrDOGp5/
	 Hyg+EDkpGc3fUbAtO/jbkyv7KW6s/2Xw4fNze9R4PHyeG2A+c4pPEdLIrlnnlUFxub
	 MHWxeXvxba0DctihWghzx0mUcktUUrDRjyvAwa2t7fCesY5J5QnKZ/WsEVJVivjN2J
	 w//3OvtxhrgEHi+Xd7V3P2uydEsipJf2QVeDvY+dU1k70czhB5s6QkoZUA30ZlmjGz
	 sGDP7hJskqaMQ==
Original-Subject: Issue in man page strcasestr.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002181B.000000006B0AE278.00232CEA; Sat, 28 Nov 2026 14:17:28 +0000
Date: Sat, 28 Nov 2026 14:17:28 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page strcasestr.3
Message-ID: <awrieJdomalDtn_N@meinfjell.helgefjelltest.de>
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

Issue:    B<strstr>() → B<strstr>(3)

"B<strcasestr>()  is like B<strstr>(), but ignores the case of both arguments."
