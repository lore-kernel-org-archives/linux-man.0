Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875465;
	b=fk03mchpybRsdl/RirURKelUDZuMYwhViJQ6SpaarNmfl8G+yRI7fO3IKuvosCcKJssC
	 X1l4XVy7pvZrFP03S9im71oWiO5eXGAnivqeA7Hv27GaLtMqniW3EQxHyUmhhFYMlWoQU
	 BfG7u/z1+1dc9CIw/43YypHy6jXOG4y4lpkw8LFJXWx5tfD+4TWVwtHghnY7xQsj8mBNT
	 ArbX4mHmMCiVrRv1eSpxvWbhYJ0IJJaF+nAGBQ4Ya8PKOoXv+WGD2sXilrkhgnFzLghLP
	 ijWTJuU1Ucj8qo56fIaOVFob/ROeZq7OPM8ETHyMkq7//F0EOMYhnOYHhbw+WrGSFow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875465;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=QCS/fcaIlHMtT/haLW2RubPDR01Xk03vRonN7E093hY=;
	b=R026uEt1Uf6/TVWD6cwBP2XV8ZVuvqMo2z8ogJOI6LAwypCdeG/NkmfncE2epCSjz/x5
	 e1btP16m/q9r+Jq2/dYy0pQUaIsVW5g6DvPjKeBdi12Tji1faX6V9aPHlUMcOE70x2WbM
	 IwUxj4MdPwMrIIV2Twvs3N7AO+Jiz0GFxorowuDrFEChYY+eamzHTXtulJFaj5ELPDlN4
	 N22gPaY1AE1hKkqem5Nejc8kJREqDA6HzuZcCqe3tB1cgd7xRTlW4LeHXQT1bGW53Ll0X
	 N+rPeCRfyk8HuRGMyDXgv0QUhBnMmauJHK3z5t61whnRHOZiIa1zxSbwoROm1r/+hGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=dQBaznE6;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62E0606A32C
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B62E0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=dQBaznE6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875448;
	bh=QCS/fcaIlHMtT/haLW2RubPDR01Xk03vRonN7E093hY=;
	h=Date:From:To:Cc:Subject;
	b=dQBaznE6K2YA/soi8MI+66N+J885r+3wB/m5tHH2nkdRlekh9dJMNKlEeA1u5EkFN
	 RlSUGXGiTHyvAJ0YwQ04i3jEaJt/++JVYUAl+UX0ne4FAin1un0AP9C0CNMkdK8ayI
	 MHqYSL5yhjgPCZGqdYzCptuY5F2XzNKm9TiA68nSo6fk3MHFSry2WT9z/LOgqdLl5k
	 nSPH1Z7ucf1URdLAp77RJ0kTBGAjhjZlSH6ZiigntaDmOtQOBwNg+SyOZrNFA4mNSx
	 liY9D8H7s+AuSkhGfd2OD6RLUq6tKw9DP2aRiuKx7DkiN3k4Ip7ASyEUei8iZzHLBw
	 6Rg92jSghBjUw==
Original-Subject: Issue in man page strlcpy.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021835.000000006B0AE278.00232D35; Sat, 28 Nov 2026 14:17:28 +0000
Date: Sat, 28 Nov 2026 14:17:28 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page strlcpy.3
Message-ID: <awrieBZoWGkUZ9An@meinfjell.helgefjelltest.de>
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

Issue:    Is section 9 correct here? (I cannot locate this man page in Debian atm)

"B<strscpy>(9)  is a better function for copying with truncation, as it "
"doesn't have that issue.  It's not provided by libc, so users should write "
"their own implementation."
