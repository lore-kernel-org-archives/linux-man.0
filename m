Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875462;
	b=X5fYCPMNZIa12n0+7Zhqs9yIdi+/F+A7SoahRUHoC6bAZjDY4+JwNTis7d3IwJi1SQwB
	 vqAZc9J3dUvSRpjIAs6kiYsL3sI8iWxF0DgeFqXzO+elcGkT2zD5ioL/XwTfSOskbj+Lc
	 ZF97OpxcUSCPWrkIYB8hYiqDo5EE5k5ibx0h9hl2cyC4kER15RhVlRo+16J0yPmnggaWS
	 +BT+LS+ZuUMWCiZc5VFI+dsTYF3ra4vqM09omcZKDH1oMsn3A+sFH85HvvK/86awrdLRW
	 RipkX0LSBZ2YEiJ0MVX160rBOi6FnFtsJVU2ht1DR366wTO3drEWRXG8ag/gfznpefw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875462;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=doCGJW6lU2kPCiLpajU+KKEeZqHYlx2yVhfkSV945p8=;
	b=HkRUplcMdYtL/e83Q6qiLw97tYpUrxUpQf9kn19niOKPZhKd9u/MrWPe4WsdvFofFtzG
	 zMOLyCCEPpNAVZ0+5kQvybStcnrFRi05uv9JgODDBgc4V6c0PyIFXWjASLkfeKW+B6o+f
	 EmPZHy6E0a/S05PTOmvJB/4gsppSv3pXufACFYTWNSPDMqIGY57iTxIwIPMLZBGS7Sv6V
	 TzHtcQUedoR+0KyM7hCmZVQmOVTa9f76nacEqQ3ZLZWlJ8+kNolTN87Mfe9UDrEO8mv/x
	 vnvEC8/VodXNNYj5gXjzn1lzJfAD6nO6COwQAQ+eUZC1b1TYJaShD+HEnL5HQ8Voisw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=Jo5e+Ilw;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2F9606A32E
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2F9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=Jo5e+Ilw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875447;
	bh=doCGJW6lU2kPCiLpajU+KKEeZqHYlx2yVhfkSV945p8=;
	h=Date:From:To:Cc:Subject;
	b=Jo5e+IlwNGe5e/7RXfOVBPuxVnMXhAlnuoZAMzbYGz2QTUfRKJIH7dGhMumwbTirG
	 XtUuQcqiTOcnNUHj1Xs0YZwtTYd19ztFdppkNCpjy0FBzNdE2b6MTuNGnTgsyXvTjO
	 iQvaT7uCZa2q5oBDPtlS3gRG7hq+HoQIYp9wfCa0Xa0YRSx+Iso0vewi2A+9rCzDM9
	 6gTEAq317BW6SwclU9lVVJi/Na9a/KpabSUf1xAnCob28Hdc2i/1CaUnKwmHus5ZhS
	 4EvF/E+6getPf6pfez7IfDlf629orDZnU/mjCZf0b574tI/SELoAFv0oH2QLFNq1SX
	 ZNSv/8G0807xw==
Original-Subject: Issue in man page PR_SVE_SET_VL.2const
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021785.000000006B0AE277.00232C1A; Sat, 28 Nov 2026 14:17:27 +0000
Date: Sat, 28 Nov 2026 14:17:27 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page PR_SVE_SET_VL.2const
Message-ID: <awrid9udZFpe8TTA@meinfjell.helgefjelltest.de>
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

Issue:    kernel source file → kernel documentation file

"For more information, see the kernel source file I<Documentation/arch/arm64/"
"sve.rst>."
