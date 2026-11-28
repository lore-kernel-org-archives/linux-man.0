Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875454;
	b=BV3vmaK2F5RGECDdeeNIF7TxWQLJzhaZaVNaWuN2/XzGulWcT3APct2VkfR+9AnRWTvV
	 iq5lHjvwU98PM7aSqg4ivOsSjrLMh7anWcADH1bZLBZvDFUvUMmCNa4MPZOnLrXFzxbI4
	 r2u7WLneTD9yB7W/6jIIXXUmSr59I8qfIeYl7hnuAwiLnqFF6zKUjXijIjVW24F0UKa/B
	 J9Zz9Amb7GpxcnCFxOV6J9gX202m9BVphYHhlM+iZ/1ohQudVFtHiRzfNk7tP6+q6GWct
	 Pc6c3UF92OGfEcYAp2x+Nuv7nSRbQ1yiELMJ8T1EpqfFjjPLYpUBmmiT5LE+OZzc3nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875454;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=kwSHVrxjUuV6mgp6dvR+xBhn8z3lcJfgkhKf8+vv/Mg=;
	b=O61SNEIqWmhh2R8QTlM4vnMBQqOXYYu4DV44ZLDNnLFoPfSHGpqBQk1booaMU470hcQV
	 HhFjITzY+8DfvuZOaeoPZ1NrMYKY0BJ67kcvbvAWQ9+5gZDniW0ZkeHUZbmuOFnJi8FNO
	 eLmXKdQ/ok5l4v52oq9t4WVyTs4orVDUSn/SuDUiNVlaH57e/NbcHnZsVXwNSJVKMMq77
	 13OXE1mlk4uFa59NEW3FQLtBysn4SEUlFAyJNPsXtde8FLUf7q/muTrin1ye0nU6SpfXz
	 hszBTx/2IY4IggPZOStbOPEmWCuhbzdJpXLv4JEojn/+81uPVv9egoNteaR9b+wsj1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=iHzYpwZn;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A72606A335
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A72606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=iHzYpwZn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875443;
	bh=kwSHVrxjUuV6mgp6dvR+xBhn8z3lcJfgkhKf8+vv/Mg=;
	h=Date:From:To:Cc:Subject;
	b=iHzYpwZnd5SijMc3/0UvNv2+WvAY6oBUnethB1A5ffacezu0xUntFoMcJJjzVyq/Q
	 JaFdycxbIiQkHQFPFj8mWoNYuhQNriNXcUjXKRlBBsE/rt5lnuyx+qSdf+pP6rt/2L
	 eF97uid94K/8YlqqXN2z/i8/aiG5AT4Hyhj7spYxsiMRmOmDtCVonw28N3yHDkL4wW
	 +896AgkEt80+FB6F3x1/3sJFswPFsat8kCjoN0UeJWlwJXRbs0YwUVlGjXEi32H/di
	 MdOIoHzGaMYDH/6oDSgKqOxO4rgkQEGfa+1IyOOUrIqLjZ3o8sWYITDucOrYZLHArd
	 7sAv4MtVIBh8g==
Original-Subject: Issue in man page libc.7
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021321.000000006B0AE273.00232944; Sat, 28 Nov 2026 14:17:23 +0000
Date: Sat, 28 Nov 2026 14:17:23 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page libc.7
Message-ID: <awric-Jq6r5WLdkK@meinfjell.helgefjelltest.de>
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

Issue 1:  http://www\\:.uclibc\\:.org/ no longer exists.
Issue 2:  http:\\://www\\:.fefe\\:.de/\\:dietlibc/ times out
Issue 3:  www\\:.musl-libc\\:.org/ → musl.libc.org

"There are various other less widely used C libraries for Linux.  These "
"libraries are generally smaller than glibc, both in terms of features and "
"memory footprint, and often intended for building small binaries, perhaps "
"targeted at development for embedded Linux systems.  Among such libraries "
"are E<.UR http:\\://www\\:.uclibc\\:.org/> I<uClibc> E<.UE ,> E<.UR http:"
"\\://www\\:.fefe\\:.de/\\:dietlibc/> I<dietlibc> E<.UE ,> and E<.UR http:"
"\\://www\\:.musl-libc\\:.org/> I<musl libc> E<.UE .> Details of these "
"libraries are covered by the I<man-pages> project, where they are known."
