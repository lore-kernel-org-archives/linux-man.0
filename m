Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875462;
	b=BAk9LkdMiEg6SAIqXC6JPuYeZ8khce4XyJgu/7qBlnS8rGnaqs0MisZGJli6sFbgDz4C
	 fPTndlJF/8uy3ZI5LIzu8kILkSWEKRRnPvutSS9XFQAVnk8/8MsazvC6Gtvj2xiDZFUkO
	 1apcfWDv6GQufZoUX5iGWeEZvvcMu+WoEIjEZHd/Cm0IXGgma2Q0gsnl4lv4IBdBJN2n3
	 x1hDIFGlKfDhrWdto/F1IXjX3hjObF4R/LUMkd47Y3CKmOwUcpU7FOP1/eCF0OKeNMu95
	 PDnjUlfCAC4S2xxVGrkqmigRGPOPdRUE9qapF6KkKnvza3G0H5gSetW5JLsv8vWoqsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875462;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=X8Ik6BDpHz1Dp98ODyi0V5oDc/NbTzrz72tkUilnX6I=;
	b=oOcOwCWdlrtpR65rJZEuj9nUPofRMYjzwGKhoWt2NWTX4y05+HqtRsmAkbmm0ZrmViMM
	 C/a4GfSR5jINnyJy4VPGe6AHEL5BwjIjAYCZifdiJ+wMR/C3+885LssLeMbkQMQBpiFPk
	 Aj9JVrW93xF4pdp4iUqaP2zsc0VrYvKMkgaYgF56LIh4tDFo29Ms10iMT2NivLLeT5um6
	 EuBL05bzx0CVC13a8vTbx1MRX+IchdRPMeSnUKHuksRSMLZZ6gde/nXD34J3kXAZvmP9B
	 0G9oKoPVX42IE90TNZUBxT9SvtNOjuFwVgOB7j3zFSxz3ngnHj50XBwKZXwbcRMGqVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=ElazRFR9;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805F0606A32F
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 805F0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=ElazRFR9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875447;
	bh=X8Ik6BDpHz1Dp98ODyi0V5oDc/NbTzrz72tkUilnX6I=;
	h=Date:From:To:Cc:Subject;
	b=ElazRFR9aukzjYZ/3PkR94lXBTpg9eWRptj2yJgvPSFP/zolkzHiOYgi29Rjn7DZA
	 5KuYuYmFcSS0ANLfbI8walzBf1IMDttnfYlb/MbDiXlro5mJBHvNg8LbqzeyYXw6P+
	 OB3pRf8LxbqR55S7xy1DhGWQ5IPaZLfEG4FweAcgyjPPo5E3+rbCteqQptHQoZzymu
	 1tCwQihijGDK+ZsBOAHpuym6pPGLr5VPoq6IzLVtFP2ApIHsMwYOK7MlSkRQi/oRIf
	 PdFhKa9ZFTu3lnryRC4FRz4iT8u5W7ICKoV81ckYpU+kmmwRXBX4Ln0XS9CQA/xMwB
	 84VzOthD53roA==
Original-Subject: Issue in man page pthread_yield.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000217CA.000000006B0AE277.00232C33; Sat, 28 Nov 2026 14:17:27 +0000
Date: Sat, 28 Nov 2026 14:17:27 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page pthread_yield.3
Message-ID: <awrid6KA4ouMysC1@meinfjell.helgefjelltest.de>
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

Issue:    Missing full stop

"B<pthread_yield>()  causes the calling thread to relinquish the CPU.  The "
"thread is placed at the end of the run queue for its static priority and "
"another thread is scheduled to run.  For further details, see "
"B<sched_yield>(2)"
