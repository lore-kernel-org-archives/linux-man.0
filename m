Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267270;
	b=rz7qkR8BMlXzdUOJ0auvgVtaY4H1tCI7EhEMkFkTDcZv2XYNOyVQPoy+2QuYQA+mByxT
	 8jgUkCk+n3Jo9bL+z1WUpip8S9wFzZICLrSaKu15r9bdA8cWKQaBU9VNwFpkmy/xPv6pI
	 SCwHOmH5nrUVRcfFUW3p3SwUnpb0d3OTn5f6QJjzWW7g0JG9ZosdmONR3kv04C9mbRnTR
	 bQVukrtycaB6obghuiCkJgnmzgbhj/TRMaCRXav9N8s7XKG19I2wuqbzWXv0OxEMGbg40
	 r4QxWBnFiNSu0bWUxbe3c09KzdAWnKy/5JVnLSv42onWa3rwBIAFaf7QaesIYSy0URA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jMKTEo4/g9sER63xssJ9WUowv+dGWR+AWRcTFbSa0G8=;
	b=bXzKqpQPpcg7fr08TR6tXG1sGxn1XUM65olSP5S//B7BMJsHxtq/XHLfwGZ7DuR6TsrV
	 N9NURlXn/MFtBmNxB5CaQUk3FPhtXl3NuT/KKvaSKCnZ6XbHXCL9UTrZbvPsysK4pib7P
	 Aa7kJEH1iL0H5bGjQQZV75kXe9/U6UV4YU7hVObLnwltfIChhScsk09s5/XdICvbNwaCa
	 8riKFMc+cqPT7/hiHj/BbLul7L8INFnAcGc154hVW7ic5DqGDtiLpZSnsfNEEkK7aWUwB
	 Uob5qvA9XHOyiTMS9LnYMyfUfKWUQhW++7mMDK8yfvi46V03NphOJyT9CepBb7hyMQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFNUtM+t;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C24606A31A
	for <linux-man@vger.kernel.org>; Sat, 26 Dec 2026 06:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFNUtM+t
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so15791425ad.1
        for <linux-man@vger.kernel.org>; Fri, 25 Dec 2026 22:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798267270; x=1798872070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jMKTEo4/g9sER63xssJ9WUowv+dGWR+AWRcTFbSa0G8=;
        b=UFNUtM+twTTAYynOrCxukAwb1JeB36DHav6O6whHDhDN8TxH8XlUGYeFmZdfFfct97
         jppJg12HGu7wkrWqueUYk1AESd7sMUVk0eDwdWQ/zSLIdh2GvyuGaHLp/LlHdEYXtG0/
         L70ef3HcerGgADWaNjDf2FbcbsSajdD99EYeHg60a/1jSJ+8bu9kU21rGjGZaqx+82Jd
         dED4X/V70S6f2S1Y2M0prHSQnQtTM/QqMByhgcrLxG4D+gHTaUrWQzWbXRzUD7vPHAXK
         W2BwbCd1IiX5vjv6TH+p8SieTV8j+pMdQ0DMyiLwLmg+TbK9P0lUJOUPWiZpga22xu6w
         7/Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798267270; x=1798872070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jMKTEo4/g9sER63xssJ9WUowv+dGWR+AWRcTFbSa0G8=;
        b=BRWoFq/w9jFuLOxLWSSxFVijFj0xps4nnsR0wwS9Q3LMaKUt998AMYU0AG6m9cuIGE
         pHEBcw3ij3yCUboth2omuWBkxTxMPFL/iLllZN4/21rUPlm6TAQoEVOwYOT6kcFCb6xo
         7N9qi5jp5wjIYRAaQ25htO/DWfg707+d3UuHe9dGxWdR3PDJBCvE5fLCuKcDk8T1l/Iu
         Ot5Ju2FtP1NA1ovLuixdM3AQNmWuhFjkkI5O/fXB8Q7lHqW79nfEKjrc4vakGEyxwIK5
         URZ2dnsrxRpUxDFIdw6qRG9qM6Exfaqz6R1CefJelmZ71gwtO89uxsBl50vATX9BAJF6
         OiGQ==
X-Forwarded-Encrypted: i=1; AL+hErHjIPspqpl7TovjsnGDiNjWWVLVwlvkOfuc50grIBpmquHVJNZLwmK+sezh/Dc/HWuMqvoe+ZIHrCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQSu7T25v+8xjFFx1xuJzw6fFnY12+oDq8QPz6V7OC2RSFjpg8
	5N1RhbkrVvoZmXLiRNNpLU0D0gHSiYU6gSvhYtY3UMI2lOxT2be9WG5Y
X-Gm-Gg: AZFdTZfZp2/9tQwbz6iWW+TwTkIVwU6pU54OeAkN7/DudjYoxuZM/StXhJJyUpujovp
	RgPLnp7KV9oRZe+7e7hDAHs58rDv4FDM6P1q8Ev63N9UjYlSeZaKj/uoO7mM0Fn4ofnBf6lGrr1
	oToREVkiKhkUAefc6gWASIFWKIg1VH5pnp6u/y2/q6uwykx/uZ56YGq/ztEaH7kBuMd9NFoxlYj
	tupes/kUvdqBfezey1xEx9ic/ZXOoR1M5m4qH5SNguN3UA+i+aC5Nqre1L2DXRkAv9hbE0Ipvku
	o7puG35bATvsEofYOM68VnpCh91b4sHTiP9fanXMGhnZ76bsvLsdf1K9pOTVwKF2GBWD5vhRulD
	iDpjFz4tN7siV+XXRUmjstQfEhRGdlgymQJwK/jhUjVdelMKlm8GkwvxH0m5CRtubJJIFNxOyxA
	hB61bSXDwpjPFhBhaVYfeUjxoyLn4j33xep8aICZHhKPCbsSCKl57X7bvlgrI02aRLibcsWJj5L
	52dA+5uU9HRx+yoLHdeyodN4EsgnjhjrkhVDsMtqUaB3nXI8mk7354hxS/VvrchILf5CSF+doD6
	+4NnqJUwOxvHV1CWco15hlj46YyUyTZPAL0xgiMdKYxwVl08WGX7TXQkfKcRT+cEktu1vJmwAlN
	40gGK6H8802r2J09M/1aR
X-Received: by 2002:a17:903:32c3:b0:2f5:a1c5:bdf5 with SMTP id d9443c01a7336-2f76549dc4fmr102820555ad.2.1798267269255;
        Fri, 25 Dec 2026 22:41:09 -0800 (PST)
Received: from zhenzhongw-System-Product-Name.tail07b66e.ts.net ([188.253.121.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b3cb9493sm40953315ad.27.2026.12.25.22.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:41:08 -0800 (PST)
From: Zhenzhong Wu <jt26wzz@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Quentin Monnet <qmo@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-api@vger.kernel.org,
	Alejandro Colomar <alx@kernel.org>,
	linux-man@vger.kernel.org
Subject: [PATCH bpf-next 2/2] bpftool: Show the expected attach type in prog show
Date: Sat, 26 Dec 2026 14:38:47 +0800
Message-ID: <20261226063847.400359-3-jt26wzz@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226063847.400359-1-jt26wzz@gmail.com>
References: <20261226063847.400359-1-jt26wzz@gmail.com>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Include expected_attach_type in both plain and JSON output. Omit the
field when the attach type is unspecified or the field holds a
struct_ops member index.

Signed-off-by: Zhenzhong Wu <jt26wzz@gmail.com>
---
 tools/bpf/bpftool/prog.c | 43 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 39 insertions(+), 4 deletions(-)

diff --git a/tools/bpf/bpftool/prog.c b/tools/bpf/bpftool/prog.c
index 1d048f194ba0..eae005fc864f 100644
--- a/tools/bpf/bpftool/prog.c
+++ b/tools/bpf/bpftool/prog.c
@@ -443,7 +443,32 @@ static void print_prog_header_json(struct bpf_prog_info *info, int fd)
 		jsonw_uint_field(json_wtr, "recursion_misses", info->recursion_misses);
 }
 
-static void print_prog_json(struct bpf_prog_info *info, int fd, bool orphaned)
+static void show_expected_attach_type(const struct bpf_prog_info *info)
+{
+	__u32 type = info->expected_attach_type;
+	const char *name;
+
+	/* struct_ops stores a member index in expected_attach_type. */
+	if (info->type == BPF_PROG_TYPE_STRUCT_OPS)
+		return;
+	if (!type && info->type != BPF_PROG_TYPE_CGROUP_SKB)
+		return;
+
+	name = libbpf_bpf_attach_type_str(type);
+	if (json_output) {
+		if (name)
+			jsonw_string_field(json_wtr, "expected_attach_type", name);
+		else
+			jsonw_uint_field(json_wtr, "expected_attach_type", type);
+	} else if (name) {
+		printf("\n\texpected_attach_type %s", name);
+	} else {
+		printf("\n\texpected_attach_type %u", type);
+	}
+}
+
+static void print_prog_json(struct bpf_prog_info *info, int fd, bool orphaned,
+			    bool has_attach_type)
 {
 	char *memlock;
 
@@ -483,6 +508,9 @@ static void print_prog_json(struct bpf_prog_info *info, int fd, bool orphaned)
 	if (info->btf_id)
 		jsonw_int_field(json_wtr, "btf_id", info->btf_id);
 
+	if (has_attach_type)
+		show_expected_attach_type(info);
+
 	if (info->owner_prog_id)
 		jsonw_uint_field(json_wtr, "owner_prog_id", info->owner_prog_id);
 
@@ -532,7 +560,8 @@ static void print_prog_header_plain(struct bpf_prog_info *info, int fd)
 	printf("\n");
 }
 
-static void print_prog_plain(struct bpf_prog_info *info, int fd, bool orphaned)
+static void print_prog_plain(struct bpf_prog_info *info, int fd, bool orphaned,
+			     bool has_attach_type)
 {
 	char *memlock;
 
@@ -575,6 +604,9 @@ static void print_prog_plain(struct bpf_prog_info *info, int fd, bool orphaned)
 	if (info->btf_id)
 		printf("\n\tbtf_id %u", info->btf_id);
 
+	if (has_attach_type)
+		show_expected_attach_type(info);
+
 	if (info->owner_prog_id)
 		printf("\n\towner_prog_id %u", info->owner_prog_id);
 
@@ -589,6 +621,7 @@ static int show_prog(int fd)
 {
 	struct bpf_prog_info info = {};
 	__u32 len = sizeof(info);
+	bool has_attach_type;
 	int err;
 
 	err = bpf_prog_get_info_by_fd(fd, &info, &len);
@@ -597,10 +630,12 @@ static int show_prog(int fd)
 		return -1;
 	}
 
+	has_attach_type = !err &&
+		len >= offsetofend(struct bpf_prog_info, expected_attach_type);
 	if (json_output)
-		print_prog_json(&info, fd, err == -ENODEV);
+		print_prog_json(&info, fd, err == -ENODEV, has_attach_type);
 	else
-		print_prog_plain(&info, fd, err == -ENODEV);
+		print_prog_plain(&info, fd, err == -ENODEV, has_attach_type);
 
 	return 0;
 }
-- 
2.43.0

