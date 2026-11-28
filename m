Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875459;
	b=DfAD5tph6o19stLdmVZtaMEYQ8FPp+1kfpR6dyMwEceXDwm5qmQd+Af0zuPus7jUShM8
	 Ox1fUfFGXMATrW2JfzLwQQZ5+Yb8SBxdbv3lwDRwLIo15l1/YAFNVENrqaNIlqsbMahAt
	 RVdyH/Cvkk7NEuwDW5Hjkodon+yUrMSJBUiRt9LHB9YVGwZkV4UiR6axggcrx9xkksYeP
	 jAwVP9QFGU5RtYomZkHUt+5iw9nPnEbCVGSiIxIqfLtzqSJ/SA/xhCqw+c558JV7YgG9N
	 5lQJVSxe356UROeHcH/qBVXvO2yKAsFZmQNrDOTlVHSnfWnLbkDPuwdLuK1zS41AO9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875459;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=8H4XLHrdJA/idHG/Vjy3t1Mdf0pei9l12YXXepLMTl8=;
	b=zDnPt68IssNWXaTZuW4MnFAIR7K/B0+90gQbDtL61E3VOPVSsuKzeMf4eudJEGibidw+
	 z0VFPOGjt4AGBlOwstL2zAhVKrTo7+KuLafNz/6T14Cpn4ZgiWJo3XWZZKcgbbs5BFm3e
	 wXk6i6e95kgrtdfOAnik7ARExBzpSQq7vbD4byckqxaJtf0WvGcznsc5CVd+T5aJkezxm
	 cmoeN2B2IMkpE3p5ESTmtA2MtFfuqrm6vVEfMI5nlXT9s6sEFbrXvjWSiDLFmisPdFcJq
	 UN7ARDKxZnqYxLnmJmvRbQj+w/gpyM3nN1xhBxQdGwro9sU37kFARneEbsibWxMDfdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=qBaNu5Ll;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86987606A324
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86987606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=qBaNu5Ll
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875445;
	bh=8H4XLHrdJA/idHG/Vjy3t1Mdf0pei9l12YXXepLMTl8=;
	h=Date:From:To:Cc:Subject;
	b=qBaNu5LlSpwVS3LmamilZ3IiOGbl5VInGFyNFEHdCxmwLtbKU4bIXA6I2BUmKvmfe
	 6tmZlqbbBHsucOnQ8sPihKLbQgN/6b3W9FRy/R7uzR2MO5CFR+eZj1SV1R/pJh5pMd
	 KxwMb9JOknqh2RTSQjdzycb9rfeoHwfqpesatuQvQDUVEadK/ron4jIF5L1N6H3WZp
	 j6UWYU6slQrly1CCVhADDjK4tbYzwmmiVDXDB2uvLAWSuZXFhKap0726mAGSwMt2UB
	 JHXJFGs7pINKoo5QQh/uk4fWyngrMdl/JG3hLrHKNNnC4CpztsEr0DIPeQjYlndbso
	 Uf6fnu8S4Beog==
Original-Subject: Issue in man page PR_SET_DUMPABLE.2const
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021677.000000006B0AE275.00232B20; Sat, 28 Nov 2026 14:17:25 +0000
Date: Sat, 28 Nov 2026 14:17:25 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page PR_SET_DUMPABLE.2const
Message-ID: <awriddiVbtj_o_Dw@meinfjell.helgefjelltest.de>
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

Issue:    In the prototype above, arg2 is not described?

"I<arg2> is neither B<SUID_DUMP_DISABLE> nor B<SUID_DUMP_USER>."
