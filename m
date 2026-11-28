Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875459;
	b=u8+9LWNzv2LvKNt5MuoK9oYSNh8nkX+1PbHNrC6N6yN8oAb+EKUqZAxZ2sKaMvJnAkH0
	 /W+Ffj76AxX90f+XHMLe5t8kciJDfEkU4IsniRJjedecYplQSc5SLwgmgZ+wLTGmETLw2
	 b8GbmDKcVAyAW6w/dRNBLG9/feYz0YaPUpQ4L+K3+QOsIcjg12N+yQvzqei+tSUDfNIkM
	 oSNoeb2c4H1HVm7Ozk0CM7KbkbMycrcwPhrpXwOsNV3NY1/lCUZXCm4beZt2Njvn4w/n3
	 c+TWqwa20D8hB25OugjSxsnp06fCeeLb28blMOkjBFqxa+0JcSrFTAw5LFkfWmAptYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875459;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=a0f/NIHuMK9Z10cyNQX5482b5Hd30I87fB2MqJrPAXc=;
	b=L87FvjKi4Y0wey1Q3v+G7W3jry1oFV+pg+uK4WcHYW6Ay9K8cIolOoD8QP+bUdwJL4NP
	 8u2njDN3f0sxhK6KeYNfMVaZ/31v5Lky2F/mR57CJixTXhz72lcqaEShnrXCsWypkTivv
	 oX4eu1x+dCNrRc0HTGjdJqz9pyTnIoVhoe2NByB/XYlteKl3vfcPH0LR/GTT+2be9YccU
	 g14Bkup/LejIiuI4RUHRGQ2UH/3G3r8wo3Kne17h7AL9IkIqZl3+HFjf/RTfaG64GW7f2
	 MI/JdnI3yKjtvXfDfQw0qVBEmLis/PpRcDmj8Pd1bBl+KBkuw+/yQfdj1ymm8rNaJaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=nxXHrmg3;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F49606A330
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62F49606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=nxXHrmg3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875445;
	bh=a0f/NIHuMK9Z10cyNQX5482b5Hd30I87fB2MqJrPAXc=;
	h=Date:From:To:Cc:Subject;
	b=nxXHrmg3zkymmfzaxmMVviz12sadetDFbWiWRVAEi0+MJHio7LEpAQaZX//jNS7+e
	 AMSaY4+gqFYw7uep7oTx7xXi+G2Pu8xxBk/QA4xKKuAd2Qt/BNJi1i7vW3GWshZwiU
	 A8ccitx/bbcPtoGI9SuErxw5gcdGe7zUiWJAOScLHsTzVNt3TThOuT6XEMGd9ne3hK
	 R+mH6JcSPlCwKekfiD+PwzRta31cvt3KaGa60K4gN8nsnXN8eQPW1RwS/gZ18Iil3r
	 Q3whxCE8a99WQtb+14dYVcYjdLgV9pzPmMy2YtmO6J4F5c7i+n+/2lV1xY1kRBYKCq
	 Q9V5Kr5sJqe5A==
Original-Subject: Issue in man page PR_SET_FP_MODE.2const
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021694.000000006B0AE275.00232B39; Sat, 28 Nov 2026 14:17:25 +0000
Date: Sat, 28 Nov 2026 14:17:25 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page PR_SET_FP_MODE.2const
Message-ID: <awridR4DdvJOykxR@meinfjell.helgefjelltest.de>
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

Issue:    with compatible → which is compatible

"Enable emulation of 32-bit floating-point mode.  When this mode is enabled, "
"it emulates 32-bit floating-point operations by raising a reserved-"
"instruction exception on every instruction that uses 32-bit formats and the "
"kernel then handles the instruction in software.  (The problem lies in the "
"discrepancy of handling odd-numbered registers which are the high 32 bits of "
"64-bit registers with even numbers in B<FR=0> mode and the lower 32-bit "
"parts of odd-numbered 64-bit registers in B<FR=1> mode.)  Enabling this bit "
"is necessary when code with the O32 FP32 ABI should operate with code with "
"compatible the O32 FPXX or O32 FP64A ABIs (which require B<FR=1> FPU mode) "
"or when it is executed on newer hardware (MIPS R6 onwards)  which lacks "
"B<FR=0> mode support when a binary with the FP32 ABI is used."
