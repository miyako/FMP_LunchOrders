# Form: About

![About](../screenshots/about.png)

| | |
|---|---|
| Title | `このアプリについて` |
| Destination | `detailScreen` |
| Color scheme | `system` |
| Canvas | 500 x 332 |

## Description

About — form method

## Objects

| Object | Type | Position | Data source | Events |
|---|---|---|---|---|
| `appTitle` | text | 0,60 480x40 | text: 弁当とりまとめ |  |
| `versionText` | text | 0,110 480x20 | text: Version 1.0（4D移植版）— 原作：Claris FileMaker  |  |
| `systemTitle` | input | 190,160 280x24 | Form.systemTitle |  |
| `noteText` | text | 0,220 480x20 | text: 弁当の注文・店舗・利用者・集計を管理するサンプルアプリケーションです。 |  |
| `btnClose` | button | 200,280 80x32 | 閉じる | onClick |

## Form variables

- `Form.systemTitle`
