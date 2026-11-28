Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875454;
	b=rj6a8bEqsJHKCgqnr1nr2cIb3TaCxlAOMyZiF+0BJZOvtPdipjvTKZfK5Xxj9vQ49a3n
	 EaF/V6tXH9cZSc1WD4P+x9Na0bTQf/PnMy7PxXckwR2Oca+0Cs+o7YEYfNZygRmYMUhUo
	 xNx5QWicPgE/UaO+1qy+CQRonoo60wfRHO/67So79Ph7a+Mbgxm/TGI4hVPr8Fx7NvQpv
	 wKkRV82BiLfiO6Vwzhw6L7ebhTW2t0lXIIKcJ4ihUecHhbWSgqCv1B7NpxV5Jom0CmnqD
	 LxtiOf6YFTwRZ54fJgRdxnZQea6BHl9LsFrF8vhb695fGL4zzAIyhvsPZEjt9MX/bXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875454;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=Do38ZFofkSnAClQUg43VQDAfn7n/gkEhPApbzWb2AlE=;
	b=WXKK4bVn97R5eKwWbDxZED2UlcML+9h9/d2RnSHAPhd44HAZEWVtykqJOO8vUpKgETN8
	 AL9j1Nv/1+8HbU6lrAKZUz7dOoT7Ph7L8oI6ntso42tmZJfFcsBK/aWoBapczewqrEf5Z
	 b10ofBc2WsElLWO3yxWg82XpKs4E9bb6KqgQz1a9238mGHcGtseBSv9XPZYVSlbUrhaCd
	 9EwyAyPjlzLwivZJccSDYDihnDx+6VzhgAJQy3sFCjFngV4+TkbEkzxkB2Mo0jPv0KKPJ
	 8KFRD5Zsq6AsZ1rfaPg3Vf8wruDN4Osryjd7Qkk6DDI4+OZTQpM+nyK6G0LpdBpBBLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=sEEjTq6K;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174D6606A33A
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 174D6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=sEEjTq6K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875443;
	bh=Do38ZFofkSnAClQUg43VQDAfn7n/gkEhPApbzWb2AlE=;
	h=Date:From:To:Cc:Subject;
	b=sEEjTq6KRqYZQ26e2vu2NDc2+qtxl+Q9k3R7gDvasIUVNTU9c1x4AENerDgTm42cH
	 YWUHpC8ZhB1frrDnoSALxMakF6uZDhCa5MGTa8bKm56edztjF0K25usKgSn7MER960
	 K/MDn4jKebL7UVZ5frSWCTd8EkWeXgn+8nkbfHVRtatsXMHloymP6wX3dY4k6N0l7R
	 YF2uek7ktuMGqUFSZuhvM/QhDi/lclcvfdfcPpT1tzItPNMzsZvQO8xXZ/YJ+jEma4
	 DzfqEpHAeGBVXqQeUqKfCDcMNuSDTOaLVpwuSs45TWhcrfzS+UgMOoAf3WGmCmGkWp
	 KlMV/5dyEzM7g==
Original-Subject: Issue in man page mount.2
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021498.000000006B0AE273.0023298F; Sat, 28 Nov 2026 14:17:23 +0000
Date: Sat, 28 Nov 2026 14:17:23 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page mount.2
Message-ID: <awriczs9xWnf0hst@meinfjell.helgefjelltest.de>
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

Issue:    that this limit → Note that this limit

"Number of mounts will exceed the limit after this syscall in some mount "
"namespaces.  This limit is controlled by I</proc/sys/fs/mount-max>, see "
"B<proc_sys_fs>(5)  for details of this limit.  that this limit applies both "
"to the mount namespace where the mount operation occurs and to any mount "
"namespaces to which the mount will propagate.  See B<mount_namespaces>(7)  "
"for details of mount namespaces and mount propagation."
