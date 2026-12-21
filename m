Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.58162.1797883816059744773
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 12:10:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@axis.com header.s=selector1 header.b=q/1a9EjO;
 spf=pass (domain: axis.com, ip: 52.101.72.54, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=szV/4HQF90ixU06cDZ8Kd8xv+ORuYagpdiQ7Z8ijakZEt+5MxalkQxMmFLy+MsiFLaRExPsacVgdxHpYuLrWYYsQeIk6kgzp2b9guQCbc/eHm5NWgPxuNwKozY002iLFT2ZpQMNcv5iuItTTbWWtmM8dWRD/WfdST3mnXR/S2C0CqwHowIr5uFA/1B/1ZcJY3p6RDMjKCpe4soDoQGOA8CKMyIXz4i3peE4SXs1sfg6HVJG9v/8heesJ7eV+NdTR1CDdEDk397mMRlQZlyRWvhZnhM9ol716VaC3rPHLrKnTGd8anmenr4c2D9RYS77K59ZdcH0mdFmrTzIdIe+M+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HUvCirYWa0W8ouO5NFrSceTCdM5MK8e/HB7u1Gpv+uA=;
 b=qmzBMZl5/lbOhSZs7GRKKn315O4obJMyM4P2GhbFRUJxg5RYnGO6nVEO9deMILF5Ixl/3Kyp5eswJSTF/MA7MjBqAcJ2kXzS//3mi4ZALj/FLZtIewtuAcJYUJuIOaTMfONP5BcHm2PMfFDWKrr8TltSKekjC+enWnSuP2AvUotYLOIm5Q8AGwRBvTqoxFfhs+sL2uIhaWezBLquSfD5KoOVPEHiHno07VjwDVZ7DsfDl7fpCufCIRy40eYjIjOYkbzn4DtsL9LzxmT1kA+GRMDWKHCSFebpdT+vvXYfebDXTLtnpYldM622XbKDvvuLDxC60nQ9OzzqR89uavH4ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HUvCirYWa0W8ouO5NFrSceTCdM5MK8e/HB7u1Gpv+uA=;
 b=q/1a9EjOaSAW5t2Wg3C39ZzDHXrDXOGe6fIgbxO9tlrSMFf7VoHTA1taWOPqm7xTuyaSSB2Je5X3m/a355mckBxFFCvd/+Nv+OuFOIytkVc5Y4lsAwFwFe7528bLoDa2YEmja4Myo6T/s4NnPOj0eAjyJWF95WOwYE0URa4MgXU=
Received: from DB5PR02MB10213.eurprd02.prod.outlook.com (2603:10a6:10:4a8::17)
 by GVXPR02MB10944.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 20:10:11 +0000
Received: from DB5PR02MB10213.eurprd02.prod.outlook.com
 ([fe80::e5b6:b9a8:2a5d:e0cd]) by DB5PR02MB10213.eurprd02.prod.outlook.com
 ([fe80::e5b6:b9a8:2a5d:e0cd%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 20:10:10 +0000
From: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
To: "antonin.godard@bootlin.com" <antonin.godard@bootlin.com>,
	"bitbake-devel@lists.openembedded.org" <bitbake-devel@lists.openembedded.org>
CC: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: RE: [bitbake-devel] [PATCH] utils: load_plugins: make it possible for
 plugins to return lists
Thread-Topic: [bitbake-devel] [PATCH] utils: load_plugins: make it possible
 for plugins to return lists
Thread-Index: AQHdjizuW+tzBYA/AE6WQNdAmCphS7dn8Cag
Date: Mon, 21 Dec 2026 20:10:10 +0000
Message-ID: <DB5PR02MB102131E00B4401D148E30919AEF59A@DB5PR02MB10213.eurprd02.prod.outlook.com>
References: <20261217-allow-plugin-list-v1-1-4487a62912a1@bootlin.com>
In-Reply-To: <20261217-allow-plugin-list-v1-1-4487a62912a1@bootlin.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
x-ms-traffictypediagnostic: DB5PR02MB10213:EE_|GVXPR02MB10944:EE_
x-ms-publictraffictype: Email
client-request-id: ba84aeef-1ef2-4882-b323-dffcf4dec2fc
request-id: 39dc9a3f-664c-49d4-1234-08df5f9e6aa5
x-ms-office365-filtering-correlation-id: 39dc9a3f-664c-49d4-1234-08df5f9e6aa5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|38070700021|11063799006|56012099006|22082099003|18002099003|6133799003|10067099003|261021121427099003|261009223027099003|261026121527099003|261102123227099003;
x-microsoft-antispam-message-info: eu4PKP+oLM9eG7qZJhfUX9Hn4ikUK5cR/NnO54H8HWnX3wP6j/YDsZWmNpugzEABk7Y8wOVXBh0aVibiKrwVcccmxphjpi1T/Eo3CoXIG2GAz6LbKlkc4WueEdCJ0K0PcdseaCxQXCfyE+eqJiGPfgJkcpN+L7d469P8pu9v4/rdxHviEMd4tjFCg5O4pExFFIeDyROYZjXQFeiGYsz1wNhjfQcF5kW4BddMHBs1vvcRgo9d0RmN73PPrZuey51sM6N5ncDv1Gyz0iwH4dF7Mu0WVFGwqJYcWN5aThLeBfQApSIDVsWyLXBeW8CB8AVN0q7D4Dr0ttVxdLooSLvkCEmmJV/Myo19auc8G2l3aKFCN8R913x61bHrmMnmVlfj4VUoEehLH4dYOs36mrz5htM63LZZqFz4svYOYSYZ3mNqdSZf9EGwa6a72TSYtKIYGXTkGVxOalHf4Qw6xw8tlUhbbjQPxH0XIw8ENFRTiwLeXXuEjffEZIFORXHTmOSk2lEs5yyyZ+gHD3AJxTefB2AJqR5g0fKdC2CdyBZcIsAemByiRW46QACQ7CqdLPP5+o6Rka2WuJlQi226TtgA5X+wTFbobydqCiMXPZvJAX9KziOQeChjaTWRf+w+qgPk0kyvXb/4/R0g+g0IL1GArZpk474w0LePt7FvKVlk67H7gSMGk2rrnIx3COKdQLphQ825P2qfQyuUhCpLF4hlyVEX7MRPSKQq0oYN93ZCfJE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(38070700021)(11063799006)(56012099006)(22082099003)(18002099003)(6133799003)(10067099003)(261021121427099003)(261009223027099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NmhyS3VTNS9EenZVUXZvSm1idlN1YTY5QUlGdnJjRzJNc09JRXJ4YWQ5SjNZ?=
 =?utf-8?B?ZU82QmRxb3Q1WkZMa29DdEFsN1dzMUlVTmtaL2tLb1piVVdKcGVoNHdtTi9i?=
 =?utf-8?B?SnFyZUNzWk1ucjdQK1hDVVZzUHB2TXI3Z2dLeHBid1VnQndqRExobmVtLzBq?=
 =?utf-8?B?akh3TE1wWEIzSkNlTEZKZXdqV09IYW5CWXM0c0toL3pjckc1VHY2TENlQXVC?=
 =?utf-8?B?eXlPQVQ1WDhWTy9mYVRqRTNCL0hoQitaeWpnVDBUQU56b3lMWGdFNy81eThI?=
 =?utf-8?B?eGN3VHpvMEdBbWhPRDNRYjl4VmZBcU5zemdYYmEwRVlDbFV4SFNHMmFUR01n?=
 =?utf-8?B?NHQ1MWFUTFF3M2lnZmZoendtd3IzNFdFUVJXYnpZMkgxRFZZRkNpakRod2Mx?=
 =?utf-8?B?WnlYcjBxa0xabHg4NThxN0srcUpYaHRYL0FBUmR1S3lWT1haS2pOMjN1b0Ri?=
 =?utf-8?B?TlEyQlRLRzlMNVE5cUd6UGVsZyt3VWltWHJNaXNkekhlNGE4NWxKSHVMOGlD?=
 =?utf-8?B?OU8vTEhOTVViamxJREpTTUFla3hncldTa3haYzB6dDRtWGtmS29GL0pQdmFO?=
 =?utf-8?B?ZExzVmxRUytZbnNVbC9yN253T29hSWtSM3lZUk5qUDhrYi9tQVJjRWp4YWda?=
 =?utf-8?B?ckJ4bE1TaTRDRFRSVUdLdnh2bFEwekZYNlFCT3d0aExheHhwNFU2Q2ZCWTJy?=
 =?utf-8?B?RzFXYU9VRStiYzhwaDA0RzIzb0FLbkM2aFVHZkVKNVMrUVNZcjhkQ2F1TnJn?=
 =?utf-8?B?RkQ5V0FMT3pCYTdxNUZXMk1kN3NsU1REZ3V1SVo5b2E2VVFxL1F3Wnd1d1gx?=
 =?utf-8?B?Vi9tRVJOMnhTQjNYc3VxRXlQR3pOL24ybGxGNUxqNDNSODB3TzhOOVhlSE9a?=
 =?utf-8?B?NXFpdzBDcG50dk5va0d2bmNUNmxqcHF2a0tmL2RtdHo3YjRWNTU2SCtGRzhK?=
 =?utf-8?B?M3JTN2dOVTltV3lCV3NSVUVWRE03cTZCWjVoYSt0UXA5dDBGcDZQRzFVZC9j?=
 =?utf-8?B?R3FWeE1XTWlwdGM1TC9tYjhueisxSUZCMm10M2JtTDlBQStuS1VIeDVLeEsw?=
 =?utf-8?B?N0o5cTIrb1lHTER4cjBEb3Z2UmpQY2E0M1FyZURlUzdiY0M1aHpZaUlON2tV?=
 =?utf-8?B?RWtVWTk2SkN2ZGxQZFZBMDFWbW8xM2xZK1M4TjYvOERyMks3ZDRxK3I2SjNl?=
 =?utf-8?B?a1ZXWndoUUNCaFdGdnNaR29HMDRDZjQ5NWFNQURYbEdVa2UxbEUyTGlVQzVI?=
 =?utf-8?B?aUdDak8xZGpqekxtdysyOFJmWGtGcmlUZ3dHa1k2dWlXVHI0M0Z2T1FBY1pw?=
 =?utf-8?B?QlBDUHdNNFdKeEJmYWNBOTNlTnFIZTBYUTRJeDFzRnlVTEwyczVSTzR2M2RM?=
 =?utf-8?B?MEtWSWw2R2ZZSWF4dmF2di91bG5jNk9OcFcyRFlGRXk2N0UzZDNoYkJ1a0hh?=
 =?utf-8?B?YnhrK0lGMm96RjJPMTQybGpMOFRNbkZ2TkhFa3UzbnRPMVhCaHZKdExGWXEw?=
 =?utf-8?B?SVNoVmlhbkhSVW5iUVErVXVCdmF2NlRlbzlHSnEzTTVEZk5MYnBBUHhmUkFV?=
 =?utf-8?B?YjFxOFg3b2tvWDIrVFFTeUo5RVZwRHZJNTRPMlJPV0l2SXFTQUFRUDhsMlRW?=
 =?utf-8?B?ckorUXY2RncxV1ovRmdwb3pJNnByUUE1UHlna1JqS01pWmZxbkZObWwvY0N4?=
 =?utf-8?B?U2hvK1hzR1ZmQjAyVTl1ZlJ2cklJNlRMWXJsbks3aFd3UGRrdXJScU53TE1z?=
 =?utf-8?B?V0FqMU5QRHNpMzRqTFVMTm9hVGQ1T2dhZTNWTk5xMHJWYVBXVzZSWExXdktK?=
 =?utf-8?B?R0pabzBLQnFsTWpvT3hjKzR1VXVaZ2dkMVAyL3hsckxmNjIzT2JjWXhoNjI3?=
 =?utf-8?B?Q1RFOSsyQ0cwa2NhYU01M3ZCcTE0eDM2c3RYQW9yeDdxVkJjSmVtUC9jOVlo?=
 =?utf-8?B?UEM5TEpSVnJkZkhVTHZsR0JvOGhPVmpFdVVma3liOFdaOWxrUHBJWEtQWEh0?=
 =?utf-8?B?WFlzYVJnN0tVVXpsM1h2aWFWZmM1TTMrSlBmUU9kc1AzYlkzOWNaR2FtMjQ2?=
 =?utf-8?B?OExJTFBVS2t4cjJMdjVVRVMyd3ppL2NDN2p5Q0dYK0ZPb0xnWHI0czE5bDd1?=
 =?utf-8?B?ejZKYnFITXAybE9VajlzK1Z1eVBlb2gvOS9hVFdqZGVnZzMzNmw1Y2lvRVhD?=
 =?utf-8?B?UWUzUmtzdjhDdk1oOEZLck1oUlFIUkE3dXhKbGZhNlJxZFRrYWEwTExQNEFF?=
 =?utf-8?Q?aHfBemd+bgpIWsYS74C3GlD5k9pv5gjXXaSGnFKX1o=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB5PR02MB10213.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 39dc9a3f-664c-49d4-1234-08df5f9e6aa5
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 20:10:10.8487
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 34CRNGo10mvqtSHntcCvbI8KVhcAwoTUJrL4LdY0SdvRYaxqEiKW4jwwvIMsS9aC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR02MB10944
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 20:10:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20644

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBBbnRvbmluIEdvZGFyZCB2aWEg
Yml0YmFrZS1kZXZlbCA8YW50b25pbi5nb2RhcmQ9Ym9vdGxpbi5jb21AbGlzdHMub3BlbmVtYmVk
ZGVkLm9yZz4NCj4gU2VudDogZGVuIDE3IGRlY2VtYmVyIDIwMjYgMTQ6NDUNCj4gVG86IGJpdGJh
a2UtZGV2ZWxAbGlzdHMub3BlbmVtYmVkZGVkLm9yZw0KPiBDYzogVGhvbWFzIFBldGF6em9uaSA8
dGhvbWFzLnBldGF6em9uaUBib290bGluLmNvbT47IEFudG9uaW4gR29kYXJkIDxhbnRvbmluLmdv
ZGFyZEBib290bGluLmNvbT4NCj4gU3ViamVjdDogW2JpdGJha2UtZGV2ZWxdIFtQQVRDSF0gdXRp
bHM6IGxvYWRfcGx1Z2luczogbWFrZSBpdCBwb3NzaWJsZSBmb3IgcGx1Z2lucyB0byByZXR1cm4g
bGlzdHMNCj4gDQo+IEFkYXB0IGxvYWRfcGx1Z2lucygpIHNvIHRoYXQgaXQgaXMgcG9zc2libGUg
Zm9yIHBsdWdpbl9pbml0KCkgdG8gcmV0dXJuDQo+IG11bHRpcGxlIHBsdWdpbnMuIFRoaXMgYWxs
b3dzIGZhY3Rvcml6aW5nIGNvZGUgaW4gdGhlIHBsdWdpbiBmaWxlcyB3aGVuDQo+IHR3byBwbHVn
aW5zIGFyZSB2ZXJ5IHNpbWlsYXIuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBBbnRvbmluIEdvZGFy
ZCA8YW50b25pbi5nb2RhcmRAYm9vdGxpbi5jb20+DQo+IC0tLQ0KPiBOb3RlOiByZWxhdGVkIHBh
dGNoICJsaWIvYmJsYXllcnM6IGFkZCBiaXRiYWtlLWxheWVycyBzaG93LWRpc3Ryb3MiIHNlbnQN
Cj4gdG8gT0UtQ29yZSwgZGVwZW5kaW5nIG9uIHRoaXMgb25lLg0KPiAtLS0NCj4gIGxpYi9iYi91
dGlscy5weSB8IDMgKysrDQo+ICAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspDQo+IA0K
PiBkaWZmIC0tZ2l0IGEvbGliL2JiL3V0aWxzLnB5IGIvbGliL2JiL3V0aWxzLnB5DQo+IGluZGV4
IDhmYTRiY2Y5ZC4uMWExZDkyN2Y0IDEwMDY0NA0KPiAtLS0gYS9saWIvYmIvdXRpbHMucHkNCj4g
KysrIGIvbGliL2JiL3V0aWxzLnB5DQo+IEBAIC0yMTIyLDYgKzIxMjIsOSBAQCBkZWYgbG9hZF9w
bHVnaW5zKGxvZ2dlciwgcGx1Z2lucywgcGx1Z2lucGF0aCk6DQo+ICAgICAgICAgICAgICBwbHVn
aW4gPSBsb2FkX3BsdWdpbihuYW1lKQ0KPiAgICAgICAgICAgICAgaWYgaGFzYXR0cihwbHVnaW4s
ICdwbHVnaW5faW5pdCcpOg0KPiAgICAgICAgICAgICAgICAgIG9iaiA9IHBsdWdpbi5wbHVnaW5f
aW5pdChwbHVnaW5zKQ0KPiArICAgICAgICAgICAgICAgIGlmIGlzaW5zdGFuY2Uob2JqLCAobGlz
dCwgdHVwbGUpKToNCj4gKyAgICAgICAgICAgICAgICAgICAgW3BsdWdpbnMuYXBwZW5kKHApIGZv
ciBwIGluIG9ial0NCj4gKyAgICAgICAgICAgICAgICAgICAgY29udGludWUNCj4gICAgICAgICAg
ICAgICAgICBwbHVnaW5zLmFwcGVuZChvYmogb3IgcGx1Z2luKQ0KDQpJIHdvdWxkIHN1Z2dlc3Qg
dG8gdXNlIGV4dGVuZCgpIGluc3RlYWQ6DQoNCiAgICAgICAgICAgICAgICBpZiBpc2luc3RhbmNl
KG9iaiwgKGxpc3QsIHR1cGxlKSk6DQogICAgICAgICAgICAgICAgICAgIHBsdWdpbnMuZXh0ZW5k
KG9iaikNCiAgICAgICAgICAgICAgICBlbHNlOg0KICAgICAgICAgICAgICAgICAgICBwbHVnaW5z
LmFwcGVuZChvYmogb3IgcGx1Z2luKQ0KDQo+ICAgICAgICAgICAgICBlbHNlOg0KPiAgICAgICAg
ICAgICAgICAgIHBsdWdpbnMuYXBwZW5kKHBsdWdpbikNCj4gDQo+IC0tLQ0KPiBiYXNlLWNvbW1p
dDogNDExNWQ4NDQ4NDM3Mzk1Njg4ZWE0ZGMyNjQ5NTQyNTQ2OGJlYTgzZQ0KPiBjaGFuZ2UtaWQ6
IDIwMjYxMjE3LWFsbG93LXBsdWdpbi1saXN0LTBlNmNkZTRjMTI4ZA0KDQovL1BldGVyDQoNCg==
