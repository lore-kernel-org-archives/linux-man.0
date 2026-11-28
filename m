Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875466;
	b=ZYV7X1vBwbmF4dtsuBEpX6Vr/PsqGqjq+FkOqG0d2LceKRqJPUXXV5H3WvOyCcsC/9tw
	 pnMGrVC1jx/ubQEenN8Lbro0Tp/oJGbdjrF9M71DiNIagLvahCbn/jomY+Wr4F8Ccb+e0
	 BCDz7xCKRAW0hYx0YKLyOphXIDjtAP4Bq9ZUwj16Xg6LflUzDxzCCHhX2NzBGRC+14dOt
	 QJDNGgzh5y4ihdLMhuBj7xxFQDolLKxlA+yBEST6gyungf225zVhlkXpHQB2xwhTOtUUT
	 hYFgxo1k4nrxDEDJL1aIS7XqJb3V2JPIefsiLjFx7P+00Y3NYSGR9swAKautrM2Cg0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875466;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=3KbCX82OR8xz0xgRTtAZF+PKDmLYGJpXYw7jDleSQrc=;
	b=4vtmy3xgAdKv8rSlV09bHaHSge68ogt5tU5uC4NsKkdLqT5XDaP8aboNc3BpDVfosRWI
	 E/pfhdToqCJLxP5dl0uWBjofWRHVAI12oT/1cRM72YIypI6Ua1/w+or/6QeamKrbPN2KT
	 w1B6JU/j4LIR7t2FZEfil46LFTCSdCu6/FO11pwtGd8zMK04JirMWekucrV6DS6x2gP1B
	 RidZ1iF/R+qVZUj+LGZGsVqv/IiSukcG0JYIy1KZN1gfgVtLHKr+vsIAcI5pxsiraob7o
	 /3OspfApXxzPcBVGIik9mDlHZ/AEi23FtcAArv5K/+OPZLAdtuovupg7BEElTc2j3cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=SPqbjcz9;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82E1606A327
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E82E1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=SPqbjcz9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875449;
	bh=3KbCX82OR8xz0xgRTtAZF+PKDmLYGJpXYw7jDleSQrc=;
	h=Date:From:To:Cc:Subject;
	b=SPqbjcz9+WmIlrTEq67/1LDak+0E48QR0Lg+t2oltYNJ+bMoh5Maa0hUHBckaqUHz
	 SZabe0kUC7e3BKWOsp8+AKw79KYP3Y4atrDZryPmt3/w7Fvyu0u5Elv+3EsF35Mtiu
	 DLnlZwVMGEkE3IAczLp37gopAjV08zKD17FElxsqcOSM1z9cz6C+YU2ATDOhkmHKmM
	 4+YkTq4s22G98kD4AN7JWUsXcD9dB5EA3nE97OUb6VQvgrxXZbsJVPJBXyb3pYH/y6
	 Q4NKIiueUtdPEcM9esKxuU+IcLTbQZ9vPoDQo9GfrVu+gN2/87lSDjP3+lApTebBl2
	 WyJtFURVDddYg==
Original-Subject: Issue in man page capget.2
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002185A.000000006B0AE279.00232DEC; Sat, 28 Nov 2026 14:17:29 +0000
Date: Sat, 28 Nov 2026 14:17:29 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page capget.2
Message-ID: <awriebmxsxBqum5R@meinfjell.helgefjelltest.de>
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

Issue:    http → https

"E<.UR http:\\://git.kernel.org/cgit\\:/linux\\:/kernel\\:/git\\:/morgan\\:"
"\\:/libcap.git> E<.UE>"
