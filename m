Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.70.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596720;
	b=YHnZ0IDlVjGwwHZCg00ospiokF1LwlubW4CKidgzxfM4kmdcHq8Uamh1ghBZeJfgSP7M
	 X0B6FTy2GMXqVn9zs2umaS1YEa6LIISxxBB6F7DTR5Cc5mKrJN+6Zedh1+aXw0u7roZRR
	 U6eybdpSS7gUzta0rwaWnj/zFwYv8i1uSsx5n4ScUDMfBQLbZiIuR/RdsY7o/97HkNyRy
	 pNXKqgEV47axuhVlwLDiXKx53twHncHz93Mb1jQOcq8Xf+Gfxpak8C7iXi3xdPhwM6JZ9
	 MBZBuGgvWtV+OI9greOQ6dHBMmPIoGnU/ccpIbe74P2cYSSfyav6IBdyvHX6VsOYAIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596720;
	h=DMARC-Filter:Received:Received:X-ICL-RepId:X-Suspected-Spam:
	 Dkim-Signature:Received:Content-Type:Content-Transfer-Encoding:From:
	 Mime-Version:Date:Subject:Message-Id:Cc:To:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=utTgfnYZ4PiP/oSu6t1HOCM4agxy+RU+CaBbPhDnVbc=;
	b=FkLVrbsEIwiRvq4WMDpArKChBVOnebjMqGR24zrbuR6Grzt7b1vZzzDAfp+oE4Vz39NF
	 DsQpN4sU0D2v6RubYPIyMtquK9a1POx5oUthTEv0wZmb7Fz8Spdx89viPtPrbjNjtfCAM
	 zZyv15wWf0m/ffYAxP7pOv8DVarmUgPv/N8ap2yJOyil/UnyVUlOC63MNlyHffcJPPBpy
	 xz0l7RWKNtD0z1MvLdCW/mB2sTynT/7kkujS/d2AvhDSNcIYuqQOsqkI6lHiLqpOQY8P9
	 9R4u2p7/LuA9JH+IazkXlBoYkzHFqAgK9ajSSypmTii//5yJem7dznu2zO7Xu7UAD2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=zzitjX1y;
	arc=none smtp.remote-ip=57.103.70.143
Received: from outbound.ms.icloud.com (npq-west2-cluster1-host2-snip4-2.eps.apple.com [57.103.70.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2427606A322
	for <linux-man@vger.kernel.org>; Sun,  6 Dec 2026 22:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2427606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=zzitjX1y
Received: from outbound.ms.icloud.com (unknown [100.84.204.149])
	by p00-icloudmta-junk-forwarder-us-west-3d-3 (Postfix) with ESMTPS id 1111E1800099;
	Sun, 06 Dec 2026 22:38:39 +0000 (UTC)
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-5 (Postfix) with ESMTPS id 7CD5E18000A4;
	Sun, 06 Dec 2026 22:38:37 +0000 (UTC)
X-ICL-RepId: 01a24d82-5769-71ca-95e8-c49095ceb183
X-Suspected-Spam: true
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1796596719; x=1828132719; bh=utTgfnYZ4PiP/oSu6t1HOCM4agxy+RU+CaBbPhDnVbc=; h=Content-Type:From:Mime-Version:Date:Subject:Message-Id:To:x-icloud-hme; b=zzitjX1yDpO68W5znAcVoPlegOsA431BfSV+x/Qh3hqA0eUZ8Zm2MshfFIXxjQNoy2U/6QajMs/AquyGTAX25ZYtneOajfIw7TFtjLhK6YqTMvRK7QJ38wcpw5+w0nHHV8V9Ztb/Pp73MDRGHDXNy3sVbLkvbupXHKgm4lYt0gNVdJy/XG1OOmviKgVejCPmSp9CY5SgAAWJKrLo7u+Opcvp0VwKVSncTn8fVCkSKSgzgUrkRFUCLsfCiQ8LdJ4+b+oHirgMIT6SYlST0WPU5UzxZvjirAbCy3Si85SaaR6TVRf+ArsATVuIkc8LrAP8h/eRHo++9FGVfEPKUzbOng==
Received: from smtpclient.apple (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-5 (Postfix) with ESMTPSA id 92FE018000E8;
	Sun, 06 Dec 2026 22:38:36 +0000 (UTC)
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
From: fiizemanperez02@icloud.com
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Date: Sun, 6 Dec 2026 16:38:24 -0600
Subject: Re: [PATCH] man/man3/strncpy.3: Document lack of terminating null byte
Message-Id: <F5A6F16A-1B5B-4D92-AD5A-5FC7A874DF30@icloud.com>
Cc: alx+linux-man@kernel.org, linux-man@vger.kernel.org
To: chanlee031012@gmail.com
X-Mailer: iPhone Mail (24B156)
X-Proofpoint-ORIG-GUID: tYnAxfNN_zVVNWxJQ_BLdgpzpDdnmZjz
X-Proofpoint-GUID: tYnAxfNN_zVVNWxJQ_BLdgpzpDdnmZjz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA2NSBTYWx0ZWRfX+xRhvtcZ5xyp
 717aQg5LI1SwcnUyPQAsAiAtorkeW+Ni+1Phhf/gAn9e54dHH9z3R3tRHAWnRkgzcRG4hn1NkoG
 D9A2rdJNPKFv5sZM9IabQkGZpOUZFpY=
X-Authority-Info-Out: v=2.4 cv=T+gZ3PKQ c=1 sm=1 tr=0 ts=6b15e3ed
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=USEUNg7xlNMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kibvr5HLtuNvmma_iept:22 a=th0q2FIQvm5gKUiVmdG8:22 a=kKlvwlVzaYcXsGB711wA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA2NSBTYWx0ZWRfX7SIK7D4vMg2J
 Q8PEwvczMsMIZY2k+Trs60ArSHEC+L8uoWaNWi0jtYSxxtver3AvU1b7DrBx8stasW15r5l0FRj
 yfLEckhywQJaTNpnZFUFAzoCaxxM0rPnwQIGsL5ehl5MIAiz6xxxrPwYSF60G8wNpwvYRZjpB7L
 zDi7eDW4zv3v2TIBzyzEHhf1/ugrZsRyaWiIIpTYRdV802xDlocBxSdO8lpjIuYmBND3ejDKtfL
 mrsCjriDVi+cTsTvc9rDtQWJINHwebzDbiF6PFnYONB0LyYC9V11hPEhj7GcTwDnQwgd4yMXqZ3
 yOhOLJlPxgVUtWhk0GfX24q+RNuOnS0SiRzmAsmiL3oYxkVE7bo3VlKgsot/hc=
X-JNJ: AAAAAAABuywSWUWqVijuBacRPD2oEw/v2X5fu6o0x43ED3q5ML2PinSarjbsjrH5CB3EW1
 HeihxDchRNN0XeoE6If5X4am5Je2YMQqsQ4YPVujyAbLk3F0lR8qajGy5anGFRrQJrK5c0
 65sgMrGJ3xeNO/IcBPNP+SfPah0cLUFXrb9nrgepWo3Ly6BOdWTHq8fOVWVXlEhV98CgeR
 Orky0rR1bu+NLdjXyliu3qFTg9R8SZqvXDrxzk+mC6VG5QbjdUSsoTpDr71sTPBi2YNpUq
 cQoM0xvmbMsCH9xd5YOLBE4UciVIRgjsWhYbgw5bRZFjS/B/NFMMoQM75eXv/a9OUaFhoq
 t/Qzwi4Peo0N40JrD1JXt/wj7+KL8+ofUlJ7yEtqbiDk2pTXOWsFJbGqwAZoe2wFH+YFsV
 YCYVk48hOek7cWAJTlpsnYtXDaJNuu+rSWfcvinF0i9tcrG5STBEBFtJWtMXMw67499u4N
 akA246QRWLrLALiFg9ecS70iAf/pqPO9XGT5wY4yXyqC61i8Jv/YJDBBTkfCaewR0c9Qpd
 52vxZuB2uqbSK1amzpGoo3+cehjyJOOAyBg4LnI9UCYmkGRxeIls4ZOd8XaOXOBn+jGjz3
 9UMPg5jU4wNLex82f5BFH5B3g8CvFUL5DBOGX/rZpm1T7U59jlQaRgUGbMNr6rzJ7dxPp1
 R8u841DXt0rKtF5gncIT+wvUZ0eLFaLDhhmCO+o1oKylqNw8uq+ofuXnXH3ctmBTFzEVp/
 0jlpdfOdthVmUuR/wjCqq+uhzXrtPfILtcybkDJM0jamieByx+uHwvfUHnR2TNT40wObkc
 L7yVWroDorELYFEGvM1ElLb0YyX87KoJbIUjJbJ+11uwg6Z1Fkd1oZtzyjWYQI1Ipvdq29
 AQqv+Ylnf3l23TR8uG3shx/mwLo801K3qo+ok2cscBWo8HPhk7Fnqj4eqAJjAfuBkZAVnL
 /wvWgR97tAFah4uYp2VCXcoXBkcWdHiUzFB1oUPAqOFE7xsBMKGBG+LomUpcug1xcHt744
 xFX9qxeK/x9F8hAfGuHXnWarH6Dhqq2Ch3QNs9Ag0RueGuOmyqZjh/tuKZGJ5K8niFm4+E
 NRSX3is9dn3FT4e+j4En0UwYH6Em+hgkQQLAWypr+SWm1u01e5ZypVh921k3zVPCxZXI0t
 MC3VYIbFtiAnXOkOG2fqQ6Ys97e5wzF4OjpPyv6kMFKxGaW/jaPEBtI2nlmR7Nnjg9MZUH
 OpUMJVexCv9ZW4Ecarq4lh4cU1bavj4gjBrcF1sGHQPb2IR5OrBIO3W3XiTJVNWZ

AULA
Enviado desde mi iPhone
