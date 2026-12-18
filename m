Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797553841;
	b=omjiPkGS6ZkxeK4VPqcdl+8pO8wZYkcd3QZ5WlMXQlvA0ejTd71wy/M+1tjcFZYFFAx1
	 q+eFOza12rEHllBF0fSb5wuGkmDgUf++l4kds/F4M/WZTvFzv02qiClIOm4URHSbenEUn
	 Iu43XqWItpBaOYc8SH0GGEJ43fBNcKs7anJLL8awcUG7ewElPIKN0m2Ur9sDNGFv2w0uW
	 WSYcH9zGB0cIjJ3i8Sdg5HWq6yC4lH1/mvixaQ9YMBDdI25v73Wzf4giScot6TU4174Bs
	 dIUsyzTCafe1z0OuPiow5+hbPLAMnwbCLnIyrZyI2JfT4aYpOE0xea9GJMq65tfKSDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=iJnEPs2TiPA6jY/+0a/NRZs1MuhliqslrKWwjpYf0DA=;
	b=5kYqJQYlthWowd0piTwgjI/FimTz+ktzCsD9S4bqaLvL3zv7+F0FyFV2PrDQcjBBoW33
	 GILUPhIfJwv+hF8xcVGta4YmU7RXm8GpV/ryiTSndDDlZPIZvvUOSQf8R5zjmgqAlxpis
	 7TnsqjOMyfD+JvV8Eia2VCrvXWkqw8x5Jm090/qWg/83eCEbLL40ZMztq/6J79qLbCf5M
	 HVWWkr/W40y7W3xpWfkjMGB+vqaoN9x1sugjLilC1waobjcft6mtV+c+MLhZer9N7qGUi
	 rHBOQw92ckyQZSx7GUT+FnCy1JCPAqtWV/Bz4Z+e9T9n9VAD0kY4YJuajNZWwm3DSyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kunnas.com;
	spf=pass smtp.mailfrom=kunnas.com;
	dkim=pass header.d=kunnas.com header.i=@kunnas.com header.a=rsa-sha256 header.s=google header.b=dC5yttSl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7CC606A31D
	for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 00:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B7CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kunnas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kunnas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kunnas.com header.i=@kunnas.com header.a=rsa-sha256 header.s=google header.b=dC5yttSl
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so914820e87.1
        for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 16:30:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797553839; cv=none;
        d=google.com; s=arc-20260327;
        b=SWIlxHDuEJ1RE4R88MFclRajXLLt3Z9VjY2Pda5g+JaSEiYadzUj4AMoP8rh72fQH0
         2ZjtPnfoiQvtjjLT9CDWUWjfEV1Uz5OWH6G95EvGMpX5M0vSFDLX2Gtk0wyQheo3+MmO
         b/1P9aWrI1jJRWK0uOhlfM/cocjWV/cWAJxT7FcO4qJybF6Uw8ZdOBzoUvNz50Xc3LUA
         hnmXhEZj8GOoP378/pyz2MqyJfB/jKlbelbZy0XBhpHEmA+3k+QyAijpvIz2CeSnFKeY
         CLK55FmTMo0IRS8y6UHoD5Wtzpp+u79oCv3uUCQlP0MDrlrgEWkaqbU7TxHRRwJYHMcm
         rxrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=iJnEPs2TiPA6jY/+0a/NRZs1MuhliqslrKWwjpYf0DA=;
        fh=kQ48aT3RHrGsLkl+l7LrL4W43JzpbOuthkTPrszFUq8=;
        b=Bxu6Vy2LTjZloysOFfwdhJ3R77It4NxTucjSfnfHy0jmISsnmDmD6V1QRBaVMp8VVY
         sc+EQqGi2X1u25b9RTNc0qgu9n2vie8znLhqYOzATEF4G9bX+GZymJ0Ua4f4ahF+VgKT
         1u8YfkLayD7NogBftCMKa+8stosWqcShUEezMfAGIc6799SFVDL1oDpq6VnDW7RnIzxO
         jLvLvL4sPscTTxiO1DKYpafIqso30h8upQyjfypfdyv+ElZ2wvudIJsl9hKqHN1iHgQ+
         h2CyA9/vUWtM+gHVfBv9afIkix0AyFRrERDnExkKkrslv68G47daHZx3EDdzww8LFQQW
         ev6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kunnas.com; s=google; t=1797553839; x=1798158639; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iJnEPs2TiPA6jY/+0a/NRZs1MuhliqslrKWwjpYf0DA=;
        b=dC5yttSlhJ1Cj13j4aSO1r1jAkTWZ28dkATiaZXZJ9gfMS/XIFt4CQxsL0jJvd8hRh
         W73XaznkUkdQZkCpvU7XJMimSzOOcrDIpEEUtT+dqC2lr3yL/snNhmWGtyrQo4+29JTo
         S4Zhte2o1OMEOe5NVXAgG8mTQOs2rpJ/TTulCbAxLTqvH5eYebDGaNLwA1jiuaH1mipJ
         aqWh4x45epMgUE7F4egWt50uBrdhwUidhD46qtURz7WpUDGMOrdyCp4VNgZs5LGgK+Ig
         bKbQNk3CS2UTSdffksAjUt7dVBXLJG2nXgf0h0roqLbmUSSwjVJ0OiLEPLXkSgGCgB8v
         Hc9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553839; x=1798158639;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iJnEPs2TiPA6jY/+0a/NRZs1MuhliqslrKWwjpYf0DA=;
        b=Z6frjUus2KuswN4S2SHaDnTmKZLAFbWKRM9j0iXmeuxYpytrhXFVKGn3TM862Tk2HW
         pNZz+t39Xa5yrrDEm4gZUmATB9eKyNy5tMM689V4k72AeTMTitiXEGfXpOzu9RiMUi8S
         +9N2yQmsbmrV1rwBg5W2yDIjeAA36/o7GIrTWFtNT+HyjNjALTOawuZD4bjNWYBgBPGI
         rgKTiqvET80Q8PSQtNPcOb5Jd8dUVioEIh05ZyhqwbsZfygo0fbfnz6Q/lxc0sbMmFpj
         Gxx8wyUQHoPq0v4tjFZAKDCFzlSPFBSYcwR22nR78TMxx7o/3EzyBYBJ/UvN11T2oULj
         lSjA==
X-Gm-Message-State: AB4q+uERVObbFf44UmNsd9Ms+3TTqFPTJkpm7l3cw+q6kQ1uXbxs5MjY
	6ERYL+891rJfkKz6ZL6ZvbP5a7ZM+/xGypV8Siu5cnH5UCm9m5+9jvFMEPsrHCkSef397nh4opu
	LPXlHk2z5VVKI/v7z5Mejm4Vqu1avVH4SYe2buIkMOzq46PsO9+m6SaA=
X-Gm-Gg: AZFdTZc9PjjZXI4b8YcO9BT9puA7wJgjFSLEXSFX/6uVL6l15PDk5PHHkHOjMdkWC17
	gxYVlR7iAlpU4mB5F0rSjmbC7suRVEfyAfHyuWPsUwswT4yDxoszPC7yXq7KdTqdgowDVMxSP2G
	rwnpxuaSb83HljRu0+7ZR+CDlEIZF49lTH9F1W2HjV423dOKYVKP2B2ilF82CzVDSpQrHTqE3UR
	mXjQtULADBac2ZEyLjduWOM6KGqTkDOh1U8jOX/sPb2dMUwG+tMWvP24TZppudrTb4zu688ve6j
	CJs3JoCk0pRcgOxH9+bE7VsgNploIfOEPe2omPftjKFJn5hFxfysUzXIfCOSoG4Tjs25zePulou
	vojNuMB+m+amx1dlJ9SW/fWKEB+bGvUy8Q9DdTbgO2jdTneZ1A5lDto4NC2CrqiLJbDJGES2Qex
	A6dJsTVQTvV9TWb0eewCeZuOEJt0U2bNxP+bvIqQnFk8/iyE/pTyhQt5sD8gx9dN7fuMXlUbldD
	yj/oA==
X-Received: by 2002:a05:6512:3b11:b0:5c5:4dd7:9433 with SMTP id
 2adb3069b0e04-5c56cdebd05mr83068e87.59.1797553839015; Thu, 17 Dec 2026
 16:30:39 -0800 (PST)
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Elias Kunnas <elias@kunnas.com>
Date: Fri, 18 Dec 2026 02:30:27 +0200
X-Gm-Features: Aa3M54q3wk78n6V_Vkte3Y5bB0sSciwaMzcL6bwQqMtMarRW9BcwPG8cw1-LcNE
Message-ID: <CACakonea8NrvasBxOX6J-ABt8YjdL6qG_tbHti02YygfpYXzpg@mail.gmail.com>
Subject: termios(3type), TIOCPKT(2const): three descriptions differ from Linux
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: linux-man@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alejandro,

FYI, my project found three places where the pages describe terminal
behaviour differently from Linux (n_tty.c and pty.c at v7.4-rc7):

- termios(3type): the VLNEXT entry says it is recognized when IEXTEN
  is set, but Linux honours it only with ICANON too, as the IEXTEN
  entry already says.
- termios(3type): noncanonical mode is said to do no input processing,
  but Linux still applies ISIG, IXON, ICRNL/INLCR/IGNCR and ISTRIP.
- TIOCPKT(2const): TIOCPKT_IOCTL, set when the termios settings change
  while EXTPROC is set or being cleared, is not documented.

Details, with kernel and man-pages source links:
https://github.com/eliask/integrity/blob/de8832cbc698913b19057438ce713a616fe3fcf4/paste/reports/linux-man-pages.md

I used AI tools during the investigation and checked these myself, so
I'm reporting them rather than sending patches.  A small script on the
page checks all three on a running kernel.

Elias
