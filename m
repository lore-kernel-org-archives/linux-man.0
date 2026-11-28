Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875467;
	b=Rhua8pq+I7nEDq9kcQCzYXMN4ubYTuW912ts/jfwoS69HeGPjFwYy01tll2ozHHoVRZi
	 O7f41y1WqRUSaqF5CCdDZtFwwICYQzQRWnaePHEEIlKEtbHh+MxC6a9Gi8W7R88z1h3Ib
	 Gv6uOURoUINNCAdlREyWSELvkMm84w/UvSurRBBj/07PeY5NMLCGhFoAsPmpwl8hZYhK0
	 UHftaYvTGdpBFIdESe+XsL9rsK3jhw0gvuuBm3c3oPjwy8+irarNChIHNjMfEjSWhpqf/
	 UOs8ozZsnqqwy9kCpu0ZM153VzVGYbM4T3xp5Fn+aYc2YEs+1LryQ5nfkSrRYaFowUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875467;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=9Yk/ptLLNWzEkqEtQ9xS7/7+0XkNAFEoL/6JdGHwhR0=;
	b=KVxnB759r+jc+WVjUIp2o6WtA/eTR5SIjVVJrOfTQH1isGcZRmJj06V0CQOBo6ajsw7h
	 XiHVy5vIXhBe6xxKJzmlFDBA10BU6n2YAzd6v69Rt3pSeSWHlgUbTb6hBE6W301REJdRr
	 QTM+q10Mk/Pz0aVyAJFKe8Wx9Qjn/uX+RPH7ldKT7eHc5Xfw7YP4qO7aMzUXt6OFyN/We
	 mqZ6sxAFzzCrp3CeBGDDD4RI+5v1UZ/EfbPQYmvk2VLaoIYF9tTg2pH+ME7AQC/hs3mYG
	 UbomewJkSX7ns0R+Cx++8vR0zc0VQZax0ZMetLPU+B4mpsLarHc/j9OSc0JeZducTOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=MP4msPvZ;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53FA606A333
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D53FA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=MP4msPvZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875449;
	bh=9Yk/ptLLNWzEkqEtQ9xS7/7+0XkNAFEoL/6JdGHwhR0=;
	h=Date:From:To:Cc:Subject;
	b=MP4msPvZtTMf20vTNcw688RNrKXjXnpbrSFdDqKXd2VBwBNTfATNuVw2nA1IRm6Px
	 wxrJZQYMrLHGNuWgMg04YOrFElPlYhAca0r4W8+2hNBuWBRky0f9X92e4JCMrkl5RV
	 /UAcaY1ZkgXjH73zD9emoLMWPWTC2/HTWDLFmTGXNTu3X/Euy4xinNox7uCpK1dJj8
	 stTEm7X+VyE/tvISwMPRCRU2yjCBuCRQQXoCeM9+sKwzyZ8DesdIw5PVjAbrqrroNr
	 9MT+orrzX3admVS90eKcdFbuu6nW02lXHDol9rWlWzEejCxO/vap9jkZazpOv06Wk3
	 b232Ku0v91g8g==
Original-Subject: Issue in man page ctime.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021863.000000006B0AE279.00232E37; Sat, 28 Nov 2026 14:17:29 +0000
Date: Sat, 28 Nov 2026 14:17:29 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page ctime.3
Message-ID: <awrieVlYr4V4Mhsq@meinfjell.helgefjelltest.de>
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

Issue:    I<asctime(localtime(t))> → B<asctime(localtime(>I<t>B<))>

"The call B<ctime(>I<t>B<)> is equivalent to I<asctime(localtime(t))>.  It "
"converts the calendar time I<t> into a null-terminated string of the form"
