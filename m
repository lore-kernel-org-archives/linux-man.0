Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875466;
	b=ycjA2oZLXzXonigqrva4b4WBbIeS+/kJugyP/obscBSF3vLeeYjWMAFtgRWrE/cIGEyZ
	 JbS53LPzE38KL8AcXkPS5/+xgPVUHWTnDKQbvMz4iDjYSrOFAcxyBPPKMQRPcIkBrYZr4
	 JNct5CJiuyUF2sxtAjnndodqMYGgZXMUE54HVygCn7oUxWgkRkML2KMwxLapaRW5v3l4B
	 CgFPucWB7Rec2MT7nJnS+e+NV6bZWpN+hJ0qpLl+c1Ar39zPp674e5Y4Fg9bNskzpl08R
	 Yy+Cl8fsNIPkTejj3cvjru7iFErXUdzauRIsWcR+HaiI45vGNZcXqSV/i19XoUZRa3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875466;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=m8vCZc0TA7/veaxhwZXByZZ6S4VO0xkWe9L/v5SuGzI=;
	b=eKdiz92YBIwWe1+OaT+IAFxMGQ9AkQFYaxnninEclY307ZANiC7p13xXq2VUH4Icaxs3
	 Xc25NBX8OfhirW7l9KaVHcv/sjVO/Se5rxXglHpE9/gXv252e9BgCaLqSftwW1fBWYH+6
	 M9/Kgh7ogWyZCTzqD9AlnK7ReZbZOt0A+Qw2Kd1FcIAVhAhBXBsFfmmhMcSl1nUNjWmHO
	 tc+pNn3aiErCCk5IWVpWAO/2D6lnIJrPm5AofGRH8aJwaJb6RF7SewXtyXDliO3B32Usp
	 a1kxNWjC3DPkICoK1PIhfe/v+WxgpqWMjGxXDbkotgK58uUAcnVd89DFjNG0ogL91pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=bs4eKca5;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C550A606A333
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C550A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=bs4eKca5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875448;
	bh=m8vCZc0TA7/veaxhwZXByZZ6S4VO0xkWe9L/v5SuGzI=;
	h=Date:From:To:Cc:Subject;
	b=bs4eKca5s9IyZ2sXWpf5hxl7SNMlD49gEMFmeBURKKap2xXCguFycDuTOuSQV1ocz
	 bOnjkln/xWiYs0SwWpzIadLIgi8qcHFbvgpsJkkCMcq8rncfVQUsZR6z4YwFCMLvmK
	 Vvl13w1Llk5zQ/tVQRVEhb92fMpR3yyVnbZNVMw8MwTabmBlj5BLjrup/EpJLrvHgC
	 VfnyhVL5T6Fe8oOtEOrJF6yBPnKrjTPsi0wwRxtAS0NAmJgugbMoTPlCGINLYKGvTE
	 TzB965V6Tacw/hKLvLp2qeMgdVon2RktupYbTysHuGujWZmK+hyp2OYHC+8zNr3rVL
	 l5OX1/Qdj+cYQ==
Original-Subject: Issue in man page unicode.7
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002184A.000000006B0AE278.00232D9F; Sat, 28 Nov 2026 14:17:28 +0000
Date: Sat, 28 Nov 2026 14:17:28 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page unicode.7
Message-ID: <awrieAK4DDZZw_we@meinfjell.helgefjelltest.de>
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

Issue:    www.iso.ch → www.iso.org

"This is the official specification of UCS.  Available from E<.UR http:\\://"
"www.iso.ch/> E<.UE .>"
