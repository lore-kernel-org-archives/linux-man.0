Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875450;
	b=0u7KJANEJHNscWuiK4XSBbDZYneLPNMEu1Oy9qGFkdieCzeGYDaYqrMb3MnF+FgS5fzG
	 RD0VaPDIR79HjRsgsOulOqadJtak8Q5wOAgVLQPgM8w16Y5S0mXFhWOd7GZadZhXAVaJu
	 AYy1ic2/HcUUS9/JA6FsFXvit7W+9jZ9HsowecJEl4prIfCNw5FjScb6DtBgJOHd1eEqs
	 bO9sfx4VFvwnOrf8Rkrj2CRCagdBxOgJKCCeJ6oKRUpclEhJW8vuN1wKoz4+j6dnCGRZq
	 DelDmgBFk4euYy4OInY0cqnCZ6CDy18MsiJFyjcgFc3EiVTsUpMyoiJ+FPyV/ij0+nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875450;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=vMGgekpW5UG1qUqcWb/kIX4AWvPGoJDcsYB4Xl2eMUk=;
	b=urmy9zvPY2OPzKwXYr3WWcV3dFi3SIQHRFtMema2YfsUlPGjIZo7/GpVs74lh88ghkew
	 KPEi7ltqkVZ607fASCyn45xmH7eI5n8h12sX7JF4rdhc8PBSgT/XPUwVa62qKdDyyS2GV
	 oztZ9PJIdqMC24zL+0MmJubcoDXmXsQPkWiAMfHu2sOovtW0OBFTfXzJxHeamgFWxV6pM
	 0wkG2hlbmkavwilwR0o1zSgIPa/X5FBMM1uav2OF8IBH91fXSc6ewXna2xxpgCzYMPmPg
	 dbF1hUmFW/dy3Us/hWe562z4i8KuoEtdvAISUCPZa3O4HOgrszTMtvSPUOuH/aVfAWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=dnC2MjpC;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383A8606A31C
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 383A8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=dnC2MjpC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875441;
	bh=vMGgekpW5UG1qUqcWb/kIX4AWvPGoJDcsYB4Xl2eMUk=;
	h=Date:From:To:Cc:Subject;
	b=dnC2MjpCQgiQ/bApxRNImNB6++FeIvYqOIt2T6WtbvqSK9Op4IC7Z5VCBIzJhfNeY
	 mytxTgJGwiIIRPzgPDgVRjOD/BMJ3eur9l245URLSuhtCCvA20mmd4in0LsJcN9IwN
	 naylo1IPmJrYCCYCJpvWYjqJJgc+mcpYCz4fZ3TBV02ww6nktfcAIFoaP8cGyvTmBo
	 gKw3MSK5i8TuxJiS8e/sqr9rur72TcMhEYbD7nSp07dwOGVzhSjHe/fAaqf8f/kfDc
	 rHCMMUxfYh3y6tnfgtJfSBUu+nLJl8yADb4Cfs3OodSsfxdPjwCdc00GnSoP4BnkPH
	 iE0KfA44caftg==
Original-Subject: Issue in man page dsp56k.4
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000200D3.000000006B0AE271.0023279B; Sat, 28 Nov 2026 14:17:21 +0000
Date: Sat, 28 Nov 2026 14:17:21 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page dsp56k.4
Message-ID: <awricQxg3UUuzs6q@meinfjell.helgefjelltest.de>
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

Issue:    In italic

"dsp56k"
msgstr "dsp56k"
