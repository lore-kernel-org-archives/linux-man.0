Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875458;
	b=eS5BszcNFWe7j5kZXSm8KADy1e+SVVhN4GJW+R4ddx9YsdDarm0f2ixEEguj1nfTTDEm
	 u5sgLYsoxXAT0FsyWyi1vGmObNPWzy5QGW8ce076PYuYgQ4GwFtnWswDpFbg5neQIvevU
	 sLMg0t3+ihlY2yCcRUoBzEqcOmxNwYGEmQ8yuFKHQgTzoI8WIuTc5Fr+7gl7UpOJlxq0f
	 s32sesu3Xu7gLQbZMAJenB1IIyYFQEY/RS01TmYQEBNdE9UXgz6318lrLaP20NOjBFQwR
	 QWzXzV526lgxumhBvK6l4Puc0is3rGSfZUzjfNkooEysOTGmQ2KeGSciIQggZP+c7ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875458;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=UD+jV3xcgKLgt7HbOVGeH+PVNlsFVypmSwb3n3bTYZ8=;
	b=0KIjCX6dI3wiZroBm/Sm72AiQTwahmBUZtmxPFJIX7avkwdQox4kxz1npVpHqUcsQCsK
	 8T5t2ib6AjtFPFwAXrs+HC/0to3qcv4AyB4X1jk6+YB8oluUwAaVZ11A/lUBEDS7dkhjQ
	 Faugc/JiULR5GpbRvyhalj1nKeIgFHQeg2CFlNUnsqARcpuh1DPpBugRwUozJeGO/JjYL
	 8+TaA+9XBJE80G8y1l/iJXocMMp2+nhQoIWQ3FI5JMec5SEvV71nr/CmEwxEqxfFhH0EY
	 1+zxvqtee9R0ResOwNF3LmLjFj5O7/aK5KEg+82dLiA8bnMvZrTOuFzS2uCewakrNjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=QcRzBbCV;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54949606A336
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54949606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=QcRzBbCV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875445;
	bh=UD+jV3xcgKLgt7HbOVGeH+PVNlsFVypmSwb3n3bTYZ8=;
	h=Date:From:To:Cc:Subject;
	b=QcRzBbCV0z7vCAM70Tivu+X02S4M0XNpJHwHOgKE0yJp0vb3rWEQvNEfhlRPy6aR2
	 4VndQO5Vwd6IWOu1B0SDexP36lanrrJXuUY5rg0ja3KRgZf2EhlSUosPQT2fKc7v+i
	 Pvm5PXCHdGatlquTHp6PcC6DJkw3nRMqU0yPS1ZSPg/48+IUXxAZQCGBE9A7GOxqGk
	 XzaJJ98RIfqnHOZAwHdErCW5APLhKvY7v+nstpVGNVuYrTFIUmt4bMEBOkrF1e/1nn
	 UMZTq/pSVlqta9Fw0J7HdznGzdtyOIKWIOxDH2cVx32zP4rrtugJ3MlpLv99cHdLl3
	 GPwRRn51HrM2w==
Original-Subject: Issue in man page PR_SET_DUMPABLE.2const
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021675.000000006B0AE275.00232B07; Sat, 28 Nov 2026 14:17:25 +0000
Date: Sat, 28 Nov 2026 14:17:25 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page PR_SET_DUMPABLE.2const
Message-ID: <awridSRZnTnO9lHw@meinfjell.helgefjelltest.de>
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

Issue:    attached → attached to ?

"Processes that are not dumpable can not be attached via B<ptrace>(2)  "
"B<PTRACE_ATTACH>; see B<ptrace>(2)  for further details."
