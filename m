Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030182;
	b=RtyBytCuINHJiT2g/mOPGH73he2TYPh8E3LKpnixD0Oco0AVRUDslD5hndcB+o/Sd8OV
	 kpBvl1ECu6gs6Re1J9c5BUtHC88uYInrdADjuI0DCsLs5ipnm2ICGPVErsVyyG78N9C3u
	 121qcEWhZHzB/Covrr1mf/9pnkOCJXNSE2VvCMSH7u3vVlWnHxQJmEUyw80sQRzBruEku
	 p23SVo4TqwxhjvHy47gu5jlwD4cIFM3znVrSTfSNzqZn514VGtJ9vUGJHmBQrd2cEMVx9
	 ddWLa/claKkDzxdiY2KBJko6Rup8o13LlX8p6yz9ZAp/Pdv4M4PsV437MCQbYAU1wNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030182;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=Jt2fOz8S68XKSGhH4yDR8G21PRP/whbjdFo/Qg3RibA=;
	b=HX1PnuvLJqSMV9eG1h52fqZ+NPFo2Zsi66nXRtMADOsLly5afHdMS+A98jdJ3y+mmL/x
	 /LvQ/yaP30OR38n0g3/YTe3UQn2Q1jOMex0WiB9KU5cA0+59zed6ZGhFBnCZ2jhm4pm7J
	 FgWt1yDNQuZgkHfUwtWGmB3SUVhpD+2qy8i+STSTxc94i/JV1yRRZ+dZgSen2Nrd0q+uQ
	 AbTOsoPkMohkZsMcKP7OipfE1V51DCe48ZILmwmHcDButTHIkejxXkeWKXgR5MK4HhY9e
	 v1I/9MlRlV01dzNtpZyZpc/fQQ/g2DFQR2Q6fXG8Q15eIf4QvOW6PfZ1j88F+LLsx0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GJ/sWKyg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E7C606A31A
	for <linux-man@vger.kernel.org>; Wed, 23 Dec 2026 12:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJ/sWKyg
Received: by smtp.kernel.org (Postfix) with ESMTPS id 339BF1F000DB
	for <linux-man@vger.kernel.org>; Wed, 23 Dec 2026 12:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030182;
	bh=Jt2fOz8S68XKSGhH4yDR8G21PRP/whbjdFo/Qg3RibA=;
	h=From:To:Subject:Date;
	b=GJ/sWKygpZ39hvEefrL9F8LHM4o9oHaTd6DNc0OVMnqGbxToqB17Fm455BNsBZYb/
	 rpZu19PjSCgcanTcYNRHFIVWXJE9lvjFETI6ZZ/uzbmSJsUNc9ba55lR2uMMS7Dtk/
	 D2ck5tGz58Tu0+9qDPM5JLGw2fCfaKQashiARxiLWFDopKOCBMYTO2izJOYqDx7wqJ
	 dr12qBR7n61534kWV2wktQ/tZtMpL/Egx8VLS+hyxMswPW6G196YeR08DnWmwLy73r
	 GfoQZ+uu5ZFTsgaSugm8Lz6uFTtkglfHnvBC6YwQ+lbFZv/ZvdLILVJd0XG0KXLKqj
	 DzwTu9odg3dzA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 294B924006A0; Wed, 23 Dec 2026 12:49:42 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-man@vger.kernel.org
Subject: =?UTF-8?B?W0J1ZyAyMjI0NzNdIE5ldzog0JrQvdC+0L/QutCwICfQntGC0Lw=?=
 =?UTF-8?B?0LXQvdCwJyDQt9Cw0LLQtdGA0YjQsNC10YIg0L/RgNC+0YbQtdGB0YEg0LI=?=
 =?UTF-8?B?0LzQtdGB0YLQviDQvtGC0LzQtdC90Ysg0LTQtdC50YHRgtCy0LjRjw==?=
Date: Wed, 23 Dec 2026 12:49:41 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: AssignedTo
 documentation_man-pages@kernel-bugs.osdl.org
X-Bugzilla-Product: Documentation
X-Bugzilla-Component: man-pages
X-Bugzilla-Version: unspecified
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: matre22224444@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: documentation_man-pages@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 cf_regression
Message-ID: <bug-222473-11311@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

https://bugzilla.kernel.org/show_bug.cgi?id=3D222473

            Bug ID: 222473
           Summary: =D0=9A=D0=BD=D0=BE=D0=BF=D0=BA=D0=B0 '=D0=9E=D1=82=D0=
=BC=D0=B5=D0=BD=D0=B0' =D0=B7=D0=B0=D0=B2=D0=B5=D1=80=D1=88=D0=B0=D0=B5=D1=
=82 =D0=BF=D1=80=D0=BE=D1=86=D0=B5=D1=81=D1=81 =D0=B2=D0=BC=D0=B5=D1=81=D1=
=82=D0=BE =D0=BE=D1=82=D0=BC=D0=B5=D0=BD=D1=8B
                    =D0=B4=D0=B5=D0=B9=D1=81=D1=82=D0=B2=D0=B8=D1=8F
           Product: Documentation
           Version: unspecified
          Hardware: All
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: man-pages
          Assignee: documentation_man-pages@kernel-bugs.osdl.org
          Reporter: matre22224444@gmail.com
        Regression: No

=D0=A8=D0=B0=D0=B3=D0=B8 =D0=B2=D0=BE=D1=81=D0=BF=D1=80=D0=BE=D0=B8=D0=B7=
=D0=B2=D0=B5=D0=B4=D0=B5=D0=BD=D0=B8=D1=8F:
1. =D0=9D=D0=B0=D1=87=D0=B0=D1=82=D1=8C =D0=BF=D1=80=D0=BE=D1=86=D0=B5=D1=
=81=D1=81 (=D0=BD=D0=B0=D0=BF=D1=80=D0=B8=D0=BC=D0=B5=D1=80, =D0=BE=D1=84=
=D0=BE=D1=80=D0=BC=D0=BB=D0=B5=D0=BD=D0=B8=D0=B5 =D0=B8=D0=BB=D0=B8 =D1=80=
=D0=B5=D0=B4=D0=B0=D0=BA=D1=82=D0=B8=D1=80=D0=BE=D0=B2=D0=B0=D0=BD=D0=B8=D0=
=B5 =D0=B4=D0=B0=D0=BD=D0=BD=D1=8B=D1=85).
2. =D0=9D=D0=B0=D0=B6=D0=B0=D1=82=D1=8C =D0=BA=D0=BD=D0=BE=D0=BF=D0=BA=D1=
=83 =C2=AB=D0=9E=D1=82=D0=BC=D0=B5=D0=BD=D0=B0=C2=BB.

=D0=9E=D0=B6=D0=B8=D0=B4=D0=B0=D0=B5=D0=BC=D1=8B=D0=B9 =D1=80=D0=B5=D0=B7=
=D1=83=D0=BB=D1=8C=D1=82=D0=B0=D1=82:
=D0=94=D0=B5=D0=B9=D1=81=D1=82=D0=B2=D0=B8=D0=B5 =D0=BE=D1=82=D0=BC=D0=B5=
=D0=BD=D1=8F=D0=B5=D1=82=D1=81=D1=8F, =D0=BF=D0=BE=D0=BB=D1=8C=D0=B7=D0=BE=
=D0=B2=D0=B0=D1=82=D0=B5=D0=BB=D1=8C =D0=BE=D1=81=D1=82=D0=B0=D1=91=D1=82=
=D1=81=D1=8F =D0=B2 =D1=82=D0=B5=D0=BA=D1=83=D1=89=D0=B5=D0=BC =D1=80=D0=B0=
=D0=B7=D0=B4=D0=B5=D0=BB=D0=B5, =D0=B2=D0=B2=D0=B5=D0=B4=D1=91=D0=BD=D0=BD=
=D1=8B=D0=B5 =D0=B4=D0=B0=D0=BD=D0=BD=D1=8B=D0=B5
=D0=BD=D0=B5 =D1=82=D0=B5=D1=80=D1=8F=D1=8E=D1=82=D1=81=D1=8F.

=D0=A4=D0=B0=D0=BA=D1=82=D0=B8=D1=87=D0=B5=D1=81=D0=BA=D0=B8=D0=B9 =D1=80=
=D0=B5=D0=B7=D1=83=D0=BB=D1=8C=D1=82=D0=B0=D1=82:
=D0=9F=D1=80=D0=BE=D1=86=D0=B5=D1=81=D1=81 =D0=B7=D0=B0=D0=B2=D0=B5=D1=80=
=D1=88=D0=B0=D0=B5=D1=82=D1=81=D1=8F, =D0=B8=D0=B7=D0=BC=D0=B5=D0=BD=D0=B5=
=D0=BD=D0=B8=D1=8F =D0=BD=D0=B5 =D1=81=D0=BE=D1=85=D1=80=D0=B0=D0=BD=D1=8F=
=D1=8E=D1=82=D1=81=D1=8F, =D0=BF=D0=BE=D0=BB=D1=8C=D0=B7=D0=BE=D0=B2=D0=B0=
=D1=82=D0=B5=D0=BB=D1=8C =D0=B2=D0=BE=D0=B7=D0=B2=D1=80=D0=B0=D1=89=D0=B0=
=D0=B5=D1=82=D1=81=D1=8F =D0=BD=D0=B0
=D0=BF=D1=80=D0=B5=D0=B4=D1=8B=D0=B4=D1=83=D1=89=D0=B8=D0=B9 =D1=8D=D0=BA=
=D1=80=D0=B0=D0=BD (=D0=B8=D0=BB=D0=B8 =D0=BF=D1=80=D0=BE=D1=86=D0=B5=D1=81=
=D1=81 =D0=B7=D0=B0=D0=BA=D1=80=D1=8B=D0=B2=D0=B0=D0=B5=D1=82=D1=81=D1=8F).

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
