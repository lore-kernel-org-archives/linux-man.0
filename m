Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797444915;
	b=nQ8X9QPqf4fj11/q/o79lJtxaq/HNS+ie54VZIipjiwwrY2Dhsbsg2FyfEvrYpwjDmEH
	 xzAH9YMZsoZ5gDJBpXhjSEonzID0MVPDKmrcn3jwJ3dzQ2aIlup2yW97FlsWVJyH5vnoJ
	 eMB6lQIfQ1w0Cxr2tMwp9QEeJ+IKp+/jsn6Kk7bZNlBS/tn1huvFgT+1+2n3f+C/rxhG6
	 s78x16bte3lBO5llK52J7eVa47JVb202boHRHjdW7bH/sBrO2F4Jgqm+Y7Y8eHZZyd8nK
	 v4Z3nX2MkhxpLejoZAryWpO2kLUJCwN1z2GZM5oko+fCe3sf7OqLaHIJRfB0nMkyAVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oTFT2mxvzFYaWKow+DbPyWPMO39LMVrmGDZkNfYd6p4=;
	b=odTAp68sbGMgvVj5LLheHPEKT30UZi0IauQW+pMdI3vyWHtEjLAn1Ietgb96mQcHzn3X
	 ZRqGLob5ZrwmA8I9WJIx+zdXzrZyPs0NK5nDKruqnI7uGUkj53gnBNAL8AKc4qpXVIunK
	 3yY2pFx39xKNaChkAzTbwBy7kurFKb3ZtAW1RfV5fBILAU0A3w4ytJEMeMxglLOkn6oVh
	 XW1iUzzM8QFNPghZMr5cl+qvjUvDwNS2LC40MQdmjHHUvliTEPRXsb/Zfcz4iaLXmo872
	 YroeYCdo+pU8gZqqcuIBIW6654W4YZ9UsZTmUOQn2WNGX+pAcVhtRuhxpH/ipGCaSvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=parentingdisasters.com;
	spf=pass smtp.mailfrom=parentingdisasters.com;
	dkim=pass header.d=parentingdisasters-com.20260707.gappssmtp.com header.i=@parentingdisasters-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ieJamX0Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C26606A32E
	for <linux-man@vger.kernel.org>; Wed, 16 Dec 2026 18:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C26606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=parentingdisasters.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parentingdisasters.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=parentingdisasters-com.20260707.gappssmtp.com header.i=@parentingdisasters-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ieJamX0Z
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so2581854a12.0
        for <linux-man@vger.kernel.org>; Wed, 16 Dec 2026 10:15:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797444914; cv=none;
        d=google.com; s=arc-20260327;
        b=YjLQOB3EX1aZrb3Xow7jzsBG0AlHkOrvFbdE05o4KWy6zWkcQ1MIdIXr5wDYbF92Vr
         izKuFADM0xVDwxQ2GQtCKW9IzTDCnYo8UVzSAKUOW1KFX///R25xAGO+boJ6+4Uy8A9e
         Bxw8FLOQz1pGY3FjFlwVAfl2OzS7hITTk4h9K0bOTiZer+rU42rU7xgrqzncFlUg8Uzq
         hxY266upSrvSkc+/OUCvDEzo2Iko56KI0kvVgxZbiUUbNb1OQsovZI3OCT/U8wl5WOY2
         7hSuyTAkeDvhgY2er/csBzRdCWSAWfS61V/V+NSlH1tCsg6f7LwCAC9CmHWRfJYugSG+
         yZlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=oTFT2mxvzFYaWKow+DbPyWPMO39LMVrmGDZkNfYd6p4=;
        fh=OclAtLKJTQTIvPXBcbgjquIcuF1L0TED2I15vb2Dds8=;
        b=hNxSeavQSB0wlF/cA3WzvBhHVAPZWrDTMRNOtYsnRNZzwc2ckY3s0Fukp/8oN4KIgG
         X5xrcWMBaIwBEUSRzA9b6yKx2Dy6ROnGhENUKz6KcwUxyG0Vyjr3VqWD39NntW7m1PYg
         JOmaIep6jxxiGor7ziznskRHdMvmyUp0RiPcsQg3JKo6cmVTqETar32Pme5xJTdvZBXC
         xUgWXkwB8VzRVTQWlIU3rhSe31EPNo5Uhjf9tbxetRS0xBT51LAJORr8Gujk1YvJ/B8A
         orWQy5JFFAqMsDWSqVS728lcCHLqR3AltuI4SWr4eO0Q9WdoschCIwYjd+VOK2KSQzBt
         SNyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=parentingdisasters-com.20260707.gappssmtp.com; s=20260707; t=1797444914; x=1798049714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTFT2mxvzFYaWKow+DbPyWPMO39LMVrmGDZkNfYd6p4=;
        b=ieJamX0Z0IjdmpH9VtTS0J8VKYHsOuVxPuZJEo3LKuxQQphoX2R2eYbwLndo3x8FCh
         tgPRBscWPYeSW0MSlVb/+Dmv8PlUFOlLXmvKcQUZfAvrlz90lTMlEm25zFvhJwlvOEap
         bZCrR9w4pTAfTZ372pPHQYgzpD9L3g1FPLUcb8M8HhY/27SyvDBZTXmzaO1mFdUvUNld
         ArfIAQhUSyNuux58yV/DSFT6se+QfR4n7OoLji6otmr+y7w070VVxMudQg90XBe619Cu
         wlFHbIcU4N2ZMXw6EZVEWvedaklENO772ElAz7TNvg+q3FT1sjtFT+c0GsfTN1UJofYx
         tRPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444914; x=1798049714;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oTFT2mxvzFYaWKow+DbPyWPMO39LMVrmGDZkNfYd6p4=;
        b=OFIWK65QxSkWu4qJUzsnIfxXqML0eWIWsKIcA9s4aDWx4BUNNPohwny6ea3td83C4f
         C9FgDyOKRhM4oGijkOfBdnNiDCoDWqGxD6cfitI3lQ+q0o7Ai6QnUQNPhaqCFVFggDUm
         n/dme4bP5rBQGr3g9W6VNsdGJYtNZ423YtphvLGRRQvvq3I5IgveLrBxrlHaK3rZ/o1B
         tBKsTzKcaT+5ol559ouS8pJjz4h6vu5um+keSkHs7RJsEGjG8vhP6Ilx6lpsEIRaahr7
         x+xZ/H+ZG0yrS/d57usvgY5lhpTp6YFYLyWtB3VIBu2i2noaKz5bMqtIprb9AV4oeXGN
         dbEA==
X-Gm-Message-State: AB4q+uHubBqpXoTca69yD4T25rvJzx8lSFl2NtFqBkQi+iMU8PJrByVO
	a1/k/GQAGAc+WyIVQtiFL3VxSQlArPK9O8mwc6LhAuE3REgEubHUWglB6X+ZjVL/DcXSlt4Ejy+
	rqomX/5Yrma+fg53oymax894p6ci11VtYbpq+jRdrMpC4UaRbouGT
X-Gm-Gg: AZFdTZfDj1wuNQr/zSq89vH/WWnj/pogRBBDUsmJUxHXvKgIAXJnwzToPPrkahVy6+f
	3oVhrT/jxWoWzPvj0E46oKhcLS3g8KRXnr1PI0ZIeNcWpS1GE5ieBKV+QHxydwRJ6hJKorr5Vnq
	1mWQBaTK9cvJTSNlbPc0xr0iw/jxuyUgbG9HdVTJmbNkMGM173U6aHrjHAnkWzSgnnM0CMFtI5M
	Gnr0KTZphQggOKJn5OR0P4U6OLOmgUTSufjInkc2ZN9zATYeUMF3Y2zYB6jmlj8hnrtlGyg2sp9
	OsDKr6OyySOQGRqYFj+D/I2eIEtg6YHFyLzi7X8j/t2ujcejKkdaiwWvBzwhhfu9nTAiCJh9DhY
	9/vf8RVxDjGoHAJABSYF/LVMy17nyA2J40FLSQ6dt3s9DF1TZGBgKuNnGzgNfrQ3zHh12OqT+kF
	rEqX40o6+V50O7nDx5trOjEmmMOVl53RHVC/SATUp9t9XNFkGRMuTQlsuVg9xh6ppe+Kq3
X-Received: by 2002:a05:6402:e0f:b0:6ba:7be9:ad85 with SMTP id
 4fb4d7f45d1cf-6c96265a8bfmr2215679a12.29.1797444913546; Wed, 16 Dec 2026
 10:15:13 -0800 (PST)
Received: from 861070791610 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 10:15:13 -0800
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Janice Russell <janice.russell@parentingdisasters.com>
Date: Wed, 16 Dec 2026 10:15:13 -0800
X-Gm-Features: Aa3M54pGRDTZl3GJyRgG398Er1fHn6lDqEXzB3C-vk2gEZKNCjrdvrad6sZGAXE
Message-ID: <CAKgg-SQoqDaLNJ-+1-Qu4XJFJVD_ga_wpBpJZTHGErcU5zm7Bw@mail.gmail.com>
Subject: An Exciting Guest Post Concept
To: linux-man@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello there,

Isn=E2=80=99t it funny how a rainy day can turn into the perfect chance for
creativity? When the weather keeps kids indoors, it=E2=80=99s the ideal tim=
e
to pull out art supplies and let their imaginations shine, especially
when their projects can become heartfelt gifts for the family.

From hand-painted mugs and homemade candles to personalized photo
frames and keepsake cards, these rainy-day crafts aren=E2=80=99t just fun -
they help kids express love and thoughtfulness in the most meaningful
way.

I=E2=80=99m currently drafting up an article that shares simple,
family-friendly projects that brighten dreary days and make treasured
gifts. I=E2=80=99d love to see it featured on your site - it=E2=80=99s a jo=
yful
reminder that a little rain can spark creativity, connection, and a
lot of smiles.

Thank you,
Janice Russell | Parentingdisasters.com


=EF=BD=9EEvery piece I write balances human appeal with strong discoverabil=
ity
across digital tools and platforms. If you=E2=80=99re interested in an arti=
cle
but on a different topic, just respond to let me know and we can come
up with something else.
