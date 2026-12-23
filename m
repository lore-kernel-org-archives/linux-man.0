Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027819;
	b=WRkIdFQVRf8yZLhNEuvu8KBVKqOJvDNOnFX+8o2HyKpp34FPwEQmGrenwGBevJ+N6BUm
	 hSyvMMMLjXT0IkUIvdsxWyx5bvWr/vm3OQ8yI4B/qJUUwzxQd6XQ+pqpMdKzgTBl/CnzT
	 mlEkYM8vVtE7dlWTvy3aphcEQ76XYxrfVc56URVXze/9owv8mOHbdABkWJvdx5YHVZvcD
	 9xCSl3Fka3A72nujJ3Q4xlbzTeK/tnb2e1G6Gp/W74DvygL+gIOxM1VFQwb3NvRb7ObIz
	 b0KZziOreobo9dZ1Fqmv7ttw243Wik91Od9BJBjZEC+xSwGhLBJmn2kb3rl13PgGDUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027819;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=HTO/7fZ0F3ITWbSVMPyq/t9OA6D4KGm9fIOQyrpHCiI=;
	b=c+MbHERgYJb6ZvPNcar7x++NRN7khb5hN4dbXgAdi12XNUZh0KCKceHj3t5/HRQojK3h
	 8YNwAW5yEays+zqpSQ7YHFbbjJQVgG3A7GyEY/pUdrkfMyDPDNcb508xgIQUOLa1R2fux
	 5wEziXGuflRiaWiEVGu7C231jEOlPVgTZbFOrcMI2WomlyzAS1jXcBT+tmw2z4KR7pyYO
	 03ymJoexQduuHXnSb5tlWObIFvZ907DXTi18L5w9RKIWknCHf4FnAbkK62SPAxcM0vBLn
	 bGRc10D5bqkcVuyJDig0PwstHBFlpK/oK0IAF1+T7W54c7FL+swqkRK+jo0DGJ5PGWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="euSjCS/A";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3B1606A31A
	for <linux-man@vger.kernel.org>; Wed, 23 Dec 2026 12:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=euSjCS/A
Received: by smtp.kernel.org (Postfix) with ESMTPS id EE2DF1F000D9
	for <linux-man@vger.kernel.org>; Wed, 23 Dec 2026 12:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027819;
	bh=HTO/7fZ0F3ITWbSVMPyq/t9OA6D4KGm9fIOQyrpHCiI=;
	h=From:To:Subject:Date;
	b=euSjCS/Au8qf4qcu/brA6hTATtE4lyke07zHb2wxWj/EJbduBXECL5TxjYw2b+3Mx
	 XED4GfgDCqZhhs0yQLtTJMcLqL+Dm/1pel42SL3LFSsI5GX2GBjZeuxJ8PCrNlZ1oZ
	 q7iHDJDGOBF4n1h3Eto58R1d9jOqwXbo61XkQGVYn1AIddLigFaxz0jSAJjxJUV4F9
	 Y28c4IFFUQX4JIglRd2OFWLcjfh3wmHvryTK+DWqqc530azNj6ENRNW478sRRG1mQ2
	 lVjysqSDnukdOOmYHECJMLm8T/djwHGGSDpb+G8+1feLapB4TWo9WUW2rdVNzgKyS2
	 BusfK9V7IhDvw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id DCD75240069E; Wed, 23 Dec 2026 12:10:18 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-man@vger.kernel.org
Subject: =?UTF-8?B?W0J1ZyAyMjI0NjhdIE5ldzog0KHQuNGB0YLQtdC80LAg0YHQvtGF?=
 =?UTF-8?B?0YDQsNC90Y/QtdGCINC/0YPRgdGC0L7QuSDRhNCw0LnQuyDQv9GA0Lgg0Y0=?=
 =?UTF-8?B?0LrRgdC/0L7RgNGC0LUg0LTQsNC90L3Ri9GF?=
Date: Wed, 23 Dec 2026 12:10:17 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: AssignedTo
 documentation_man-pages@kernel-bugs.osdl.org
X-Bugzilla-Product: Documentation
X-Bugzilla-Component: man-pages
X-Bugzilla-Version: unspecified
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: enhancement
X-Bugzilla-Who: matre22224444@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: documentation_man-pages@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 cf_regression
Message-ID: <bug-222468-11311@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222468

            Bug ID: 222468
           Summary: =D0=A1=D0=B8=D1=81=D1=82=D0=B5=D0=BC=D0=B0 =D1=81=D0=BE=
=D1=85=D1=80=D0=B0=D0=BD=D1=8F=D0=B5=D1=82 =D0=BF=D1=83=D1=81=D1=82=D0=BE=
=D0=B9 =D1=84=D0=B0=D0=B9=D0=BB =D0=BF=D1=80=D0=B8 =D1=8D=D0=BA=D1=81=D0=BF=
=D0=BE=D1=80=D1=82=D0=B5 =D0=B4=D0=B0=D0=BD=D0=BD=D1=8B=D1=85
           Product: Documentation
           Version: unspecified
          Hardware: AMD
                OS: Linux
            Status: NEW
          Severity: enhancement
          Priority: P3
         Component: man-pages
          Assignee: documentation_man-pages@kernel-bugs.osdl.org
          Reporter: matre22224444@gmail.com
        Regression: No

=D0=A8=D0=B0=D0=B3=D0=B8 =D0=B2=D0=BE=D1=81=D0=BF=D1=80=D0=BE=D0=B8=D0=B7=
=D0=B2=D0=B5=D0=B4=D0=B5=D0=BD=D0=B8=D1=8F:
1. =D0=9E=D1=82=D0=BA=D1=80=D1=8B=D1=82=D1=8C =D1=80=D0=B0=D0=B7=D0=B4=D0=
=B5=D0=BB =D1=8D=D0=BA=D1=81=D0=BF=D0=BE=D1=80=D1=82=D0=B0 =D0=B4=D0=B0=D0=
=BD=D0=BD=D1=8B=D1=85.
2. =D0=92=D1=8B=D0=B1=D1=80=D0=B0=D1=82=D1=8C =D1=84=D0=BE=D1=80=D0=BC=D0=
=B0=D1=82 =D1=8D=D0=BA=D1=81=D0=BF=D0=BE=D1=80=D1=82=D0=B0 (CSV/PDF).
3. =D0=9D=D0=B0=D0=B6=D0=B0=D1=82=D1=8C =D0=BA=D0=BD=D0=BE=D0=BF=D0=BA=D1=
=83 =C2=AB=D0=AD=D0=BA=D1=81=D0=BF=D0=BE=D1=80=D1=82=C2=BB.

=D0=9E=D0=B6=D0=B8=D0=B4=D0=B0=D0=B5=D0=BC=D1=8B=D0=B9 =D1=80=D0=B5=D0=B7=
=D1=83=D0=BB=D1=8C=D1=82=D0=B0=D1=82:
=D0=A4=D0=B0=D0=B9=D0=BB =D1=84=D0=BE=D1=80=D0=BC=D0=B8=D1=80=D1=83=D0=B5=
=D1=82=D1=81=D1=8F =D0=B8 =D1=81=D0=BE=D0=B4=D0=B5=D1=80=D0=B6=D0=B8=D1=82 =
=D1=8D=D0=BA=D1=81=D0=BF=D0=BE=D1=80=D1=82=D0=B8=D1=80=D1=83=D0=B5=D0=BC=D1=
=8B=D0=B5 =D0=B4=D0=B0=D0=BD=D0=BD=D1=8B=D0=B5.

=D0=A4=D0=B0=D0=BA=D1=82=D0=B8=D1=87=D0=B5=D1=81=D0=BA=D0=B8=D0=B9 =D1=80=
=D0=B5=D0=B7=D1=83=D0=BB=D1=8C=D1=82=D0=B0=D1=82:
=D0=A1=D0=BE=D0=B7=D0=B4=D0=B0=D1=91=D1=82=D1=81=D1=8F =D1=84=D0=B0=D0=B9=
=D0=BB =D0=BD=D1=83=D0=BB=D0=B5=D0=B2=D0=BE=D0=B3=D0=BE =D1=80=D0=B0=D0=B7=
=D0=BC=D0=B5=D1=80=D0=B0 (=D0=BF=D1=83=D1=81=D1=82=D0=BE=D0=B9), =D0=B4=D0=
=B0=D0=BD=D0=BD=D1=8B=D0=B5 =D0=BE=D1=82=D1=81=D1=83=D1=82=D1=81=D1=82=D0=
=B2=D1=83=D1=8E=D1=82.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
