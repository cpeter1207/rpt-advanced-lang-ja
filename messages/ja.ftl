no-links =
    .text = リンクなし
    .tts = リンクはありません
    .morse = RINKU NASHI

incoming-text =
    .text = { $source }から: { $body }
    .tts = { $kind ->
        [node] ノード { $source }からのメッセージ: { $body }
       *[callsign] { $source }から: { $body }
        }
    .morse = { $source } KARA { $body }

peer-connected-local =
    .text = { $peer }に接続しました
    .tts = { $peer }に接続しました
    .morse = { $peer } SETSUZOKU

peer-disconnected-local =
    .text = { $peer }との接続を切断しました
    .tts = { $peer }との接続を切断しました
    .morse = { $peer } SETSUDAN

link-status =
    .text = { $count ->
        [1] リンク { $peer } { $mode ->
            [transceive] 送受信
            [monitor] 受信のみ
           *[local] ローカル
        }
       *[other] リンク { $count }件。{ $peer } { $mode ->
            [transceive] 送受信
            [monitor] 受信のみ
           *[local] ローカル
        }
    }
    .tts = { $count ->
        [1] { $peer }に接続中。{ $mode ->
            [transceive] 送受信
            [monitor] 受信のみ
           *[local] ローカル
        }
       *[other] リンク { $count }件。{ $peer } { $mode ->
            [transceive] 送受信
            [monitor] 受信のみ
           *[local] ローカル
        }
    }
    .morse = { $count ->
        [1] RINKU { $peer } { $mode ->
            [transceive] SOJUSHIN
            [monitor] JUSHIN NOMI
           *[local] ROKARU
        }
       *[other] RINKU { $count } { $peer } { $mode ->
            [transceive] SOJUSHIN
            [monitor] JUSHIN NOMI
           *[local] ROKARU
        }
    }

last-keyed-none =
    .text = 直前の送信なし
    .tts = 直前に送信した局はありません
    .morse = SAISHU SOSHIN NASHI

last-keyed =
    .text = 直前の送信: { $peer }
    .tts = 直前に送信したノードは { $peer }です
    .morse = SAISHU SOSHIN { $peer }

peer-connected-third-party =
    .text = { $first }から { $second }へ接続
    .tts = { $first }から { $second }へ接続しました
    .morse = { $first } KARA { $second } SETSUZOKU

peer-disconnected-third-party =
    .text = { $first }から { $second }への接続を切断
    .tts = { $first }から { $second }への接続を切断しました
    .morse = { $first } KARA { $second } SETSUDAN

day-of-week =
    .text = { $day ->
        [sunday] 日曜日
        [monday] 月曜日
        [tuesday] 火曜日
        [wednesday] 水曜日
        [thursday] 木曜日
        [friday] 金曜日
        *[saturday] 土曜日
    }
    .tts = { $day ->
        [sunday] 日曜日
        [monday] 月曜日
        [tuesday] 火曜日
        [wednesday] 水曜日
        [thursday] 木曜日
        [friday] 金曜日
        *[saturday] 土曜日
    }
    .morse = { $day ->
        [sunday] NICHIYO
        [monday] GETSUYO
        [tuesday] KAYO
        [wednesday] SUIYO
        [thursday] MOKUYO
        [friday] KINYO
        *[saturday] DOYO
    }

greeting-morning =
    .text = おはようございます
    .tts = おはようございます
    .morse = OHAYO

greeting-afternoon =
    .text = こんにちは
    .tts = こんにちは
    .morse = KONNICHIWA

greeting-evening =
    .text = こんばんは
    .tts = こんばんは
    .morse = KONBANWA

time-announcement =
    .text = { $greeting_text }。ただいま { $time }です。
    .tts = { $greeting_tts }。ただいま { $time }です。
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $period ->
        [am] 午前
       *[pm] 午後
    }{ $join }{ $hour }時{ $join }{ $exact_hour ->
        [yes] ちょうど
       *[no] { $minute }分{ $include_seconds ->
            [yes] { $join }{ $second }{ $second_number ->
                [1] 秒
               *[other] 秒
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = { $hour }時{ $join }{ $exact_hour ->
        [yes] ちょうど
       *[no] { $minute }分{ $include_seconds ->
            [yes] { $join }{ $second }{ $second_number ->
                [1] 秒
               *[other] 秒
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = { $join }{ $number ->
        [0] 零
       *[other] { clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] 零
        [1] 一
        [2] 二
        [3] 三
        [4] 四
        [5] 五
        [6] 六
        [7] 七
        [8] 八
        [9] 九
        [10] 十
        [11] 十一
        [12] 十二
        [13] 十三
        [14] 十四
        [15] 十五
        [16] 十六
        [17] 十七
        [18] 十八
        [19] 十九
        [20] 二十
        [21] 二十一
        [22] 二十二
        [23] 二十三
        [24] 二十四
        [25] 二十五
        [26] 二十六
        [27] 二十七
        [28] 二十八
        [29] 二十九
        [30] 三十
        [31] 三十一
        [32] 三十二
        [33] 三十三
        [34] 三十四
        [35] 三十五
        [36] 三十六
        [37] 三十七
        [38] 三十八
        [39] 三十九
        [40] 四十
        [41] 四十一
        [42] 四十二
        [43] 四十三
        [44] 四十四
        [45] 四十五
        [46] 四十六
        [47] 四十七
        [48] 四十八
        [49] 四十九
        [50] 五十
        [51] 五十一
        [52] 五十二
        [53] 五十三
        [54] 五十四
        [55] 五十五
        [56] 五十六
        [57] 五十七
        [58] 五十八
        [59] 五十九
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = ノード、{ $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = ただいま { $time }です。
    .morse = { $time }

site-temperature =
    .text = 温度: { $temperature }
    .tts = 温度は { $temperature }です。
    .morse = ONDO { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label }: 取得不可
    .tts = { $label }は取得できません。
    .morse = { $label } SHUTOKU FUKA

site-query-unavailable =
    .text = 指定の測定値は取得不可
    .tts = 指定の測定値は取得できません。
    .morse = SOKUTEICHI SHUTOKU FUKA

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label }は { $value }{ $unit }です。
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label } 作動中
    .tts = { $label }は作動中です。
    .morse = { $label } YUKO

site-input-inactive =
    .text = { $label } 停止中
    .tts = { $label }は停止中です。
    .morse = { $label } MUKO

site-unit-volts =
    .text = ボルト
    .tts = ボルト
    .morse = V

site-unit-amps =
    .text = アンペア
    .tts = アンペア
    .morse = A

site-unit-celsius =
    .text = 摂氏度
    .tts = 摂氏度
    .morse = C

site-unit-watts =
    .text = ワット
    .tts = ワット
    .morse = W

site-unit-joules =
    .text = ジュール
    .tts = ジュール
    .morse = J

site-unit-rpm =
    .text = 毎分回転数
    .tts = 毎分回転
    .morse = RPM

site-unit-percent =
    .text = パーセント
    .tts = パーセント
    .morse = PASENTO

loop-rejected =
    .text = ノード { $node }へのリンクを拒否: ループ防止
    .tts = ループになるため { $node }に接続しませんでした
    .morse = NODO { $node } KYOHI RUPU

remote-command-unsupported =
    .text = ノード { $node }は遠隔コマンド非対応
    .tts = { $node }は遠隔コマンドをサポートしていません
    .morse = NODO { $node } ENKAKU SOSA FUKA

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] ノード { $node } { $callsign }
       *[node] ノード { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] ノード { $node } { $callsign }
       *[node] ノード { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] NODO { $node } { $callsign }
       *[node] NODO { $node }
    }

priority-group-selected =
    .text = { $group }: ノード { $peer }に接続
    .tts = { $group }。{ $peer }に接続しました
    .morse = { $group } NODO { $peer } SETSUZOKU

priority-group-unavailable =
    .text = { $group } 利用不可
    .tts = { $group }は利用できません
    .morse = { $group } RIYO FUKA

scheduled-link-change =
    .text = { $direction ->
        [connect] { $time_remaining }後に { $target }へ接続
       *[disconnect] { $time_remaining }後に { $target }との接続を切断
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] { $time_remaining } GO { $target } E SETSUZOKU
       *[disconnect] { $time_remaining } GO { $target } TO SETSUDAN
        }

repeater-timed-out =
    .text = { $duration }経過し、レピーターの送信時間を超過しました。
    .tts = { $duration }経過し、レピーターの送信時間を超過しました。
    .morse = { $duration } DE REPETA SOSHIN TEISHI

repeater-timeout-cleared =
    .text = レピーターのタイムアウトを解除しました。
    .tts = レピーターのタイムアウトを解除しました。
    .morse = REPETA JIKAN SEIGEN KAIJO

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count }か月
           *[other] { $count }か月
            }
        [week] { $count ->
            [one] { $count }週間
           *[other] { $count }週間
            }
        [day] { $count ->
            [one] { $count }日
           *[other] { $count }日
            }
        [hour] { $count ->
            [one] { $count }時間
           *[other] { $count }時間
            }
        [minute] { $count ->
            [one] { $count }分
           *[other] { $count }分
            }
       *[second] { $count ->
            [one] { $count }秒
           *[other] { $count }秒
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] M
        [week] W
        [day] D
        [hour] H
        [minute] M
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head }、{ $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = ピーク { $peak_dbfs }デシベル。実効値 { $rms_dbfs }デシベル。基準はフルスケール。
    .tts = ピーク { $peak_dbfs }デシベル。実効値 { $rms_dbfs }デシベル。基準はフルスケール。
    .morse = PIKU { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = 入力なし
    .tts = 入力なし
    .morse = SUJI NASHI
pad-test-overflow =
    .text = 入力桁数が多すぎます
    .tts = 入力桁数が多すぎます
    .morse = SUJI OOSUGI
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] アスタリスク
        [pound] シャープ
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] ASUTARISUKU
        [pound] SHAPU
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = 遠隔無線機の操作が完了しました。
    .morse = ENKAKU SOSA KANRYO
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] 遠隔無線機は使用中です。再度お試しください。
        [stopped] 遠隔無線機は利用できません。
        [stale_source] 遠隔無線機の操作を取り消しました。
       *[rejected] 遠隔操作に失敗しました。エラー { $code }。
        }
    .morse = ENKAKU { $reason ->
        [busy] SHIYO CHU
        [stopped] RIYO FUKA
        [stale_source] TORIKESHI
       *[rejected] SHIPPAI { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] ヘルツ
        [2] ミリワット
        [3] ディーシーエス
        [4] デシベル
        [5] 毎分語数
        [6] 比率
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] WPM
        [6] HI
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] 受信周波数
        [2] 送信周波数
        [3] モード
        [4] 通過帯域幅
        [5] 受信ブイエフオー
        [6] 送信ブイエフオー
        [7] スプリット
        [8] レピーターのオフセット
        [9] 受信微調整
        [10] 送信微調整
        [11] 送信出力
        [12] 送信シーティーシーエスエス
        [13] 受信シーティーシーエスエス
        [14] 送信ディーシーエス
        [15] 受信ディーシーエス
        [16] シーティーシーエスエス符号化
        [17] シーティーシーエスエス復号
        [20] 送信キー
        [21] キャリア検出
        [100] オーディオ利得
        [101] 高周波利得
        [102] マイク利得
        [103] スケルチ
        [104] 圧縮
        [105] 自動利得制御
        [106] 中間周波数シフト
        [107] プリアンプ
        [108] アッテネーター
        [109] ノイズ低減
        [110] ノッチ
        [111] キーヤー速度
        [200] アンテナ
        [300] ノイズブランカー
        [301] ノイズ低減有効
        [302] 自動ノッチ
        [303] 手動ノッチ
        [304] コンプレッサー有効
        [305] アンテナチューナー有効
        [306] モニター
        [307] 受信微調整有効
        [308] 送信微調整有効
        [400] 符号化ソース
        [401] 復号信号ソース
        [402] 復号設定ソース
        [403] 送信ディーシーエス反転
        [404] 受信ディーシーエス反転
       *[other] 設定 { $selector }
        }
    .morse = SET { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts }は { $value } { remote-unit.tts }です。
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] 要求した設定。
        [applied] 適用した設定。
        [observed] 読み取った設定。
       *[memory] メモリーの設定。
        } { $available ->
        [0] 取得不可。
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] REQ
        [applied] APPL
        [observed] OBS
       *[memory] MEM
        } { $available ->
        [0] N A
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] 受信周波数、ヘルツ
        [tx_hz] 送信周波数、ヘルツ
        [mode] モード
        [bandwidth_hz] 通過帯域幅、ヘルツ
        [rx_vfo] 受信ブイエフオー
        [tx_vfo] 送信ブイエフオー
        [split] スプリット有効
        [offset_hz] オフセット、ヘルツ
        [rit_hz] 受信微調整、ヘルツ
        [rit_enabled] 受信微調整有効
        [xit_hz] 送信微調整、ヘルツ
        [xit_enabled] 送信微調整有効
        [power_mw] 出力、ミリワット
        [channel] チャンネル
        [encode_source] エンコーダーのソース
        [encode_control_source] エンコーダー制御ソース
        [encode_enabled] エンコーダー有効
        [encode_ctcss_tenths_hz] 符号化シーティーシーエスエス、ヘルツ
        [encode_dcs_bits] 符号化ディーシーエスコード
        [encode_inverted] 符号化反転
        [decode_source] デコーダーのソース
        [decode_control_source] デコーダー制御ソース
        [decode_enabled] デコーダー有効
        [decode_ctcss_tenths_hz] 復号シーティーシーエスエス、ヘルツ
        [decode_dcs_bits] 復号ディーシーエスコード
        [decode_inverted] 復号反転
        [tx_inhibited] 送信禁止
        [receive_permitted] 受信許可
        [serviced_ptt] 送信キー反映状態
        [running] スキャン中
        [paused] スキャン一時停止
        [list] スキャンリスト
        [activity_hold] 信号検出によるスキャン待機
        [direction] スキャン方向
        [priority] 優先メモリー
        [failed_memory] エラーのあったメモリー
        [last_error] 直近のスキャンエラー
        [deadline_ms] 次の動作時刻、ミリ秒
        [skipped] スキップした項目
        [dwell_ms] 滞留時間、ミリ秒
        [resume_delay_ms] 再開遅延、ミリ秒
       *[memory] 現在のメモリー
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODE
        [bandwidth_hz] BW HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SPLIT
        [offset_hz] OFFSET HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] PWR MW
        [channel] CH
        [encode_source] ENC SRC
        [encode_control_source] ENC CTRL
        [encode_enabled] ENC
        [encode_ctcss_tenths_hz] ENC HZ
        [encode_dcs_bits] ENC DCS
        [encode_inverted] ENC INV
        [decode_source] DEC SRC
        [decode_control_source] DEC CTRL
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX INH
        [receive_permitted] RX OK
        [serviced_ptt] PTT SET
        [running] SCAN
        [paused] PAUSE
        [list] LIST
        [activity_hold] HOLD
        [direction] DIR
        [priority] PRI
        [failed_memory] FAIL MEM
        [last_error] SCAN ERR
        [deadline_ms] NEXT MS
        [skipped] SKIP
        [dwell_ms] DWELL MS
        [resume_delay_ms] RESUME MS
       *[memory] MEM
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] エフエム
            [2] エーエム
            [3] 上側波帯
            [4] 下側波帯
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] コントローラーのディーエスピー
            [2] 外部
            [3] 無線機
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] コントローラーのディーエスピー
            [2] 外部
            [3] 無線機
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] AM
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] 利用不可
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N A
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] メモリー
       *[scans] スキャンリスト
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] MEM
       *[scans] SCAN
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }、番号{ $selector }。読取{ $read }、書込{ $write }。{ $minimum }〜{ $maximum } { remote-unit.tts }、小数 { $places }桁。
    .morse = SET { $selector } R { $read } W { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DP { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = 選択番号 { $selector }、選択値 { $value }。
    .morse = SET { $selector } VAL { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = 次の項目はありません。{ $catalog ->
        [capabilities] 設定
        [memories] メモリー
       *[scans] スキャンリスト
        }.
    .morse = OWARI { $catalog ->
        [capabilities] SET
        [memories] MEM
       *[scans] SCAN
        }

dtmf-macro-stopped =
    .text = コマンドマクロを停止しました
    .tts = コマンドマクロを停止しました
    .morse = MAKURO TEISHI

phone-authentication =
    .text = { $state ->
        [login] メールボックス番号の後にシャープを押してください
        [password] パスワードの後にシャープを押してください
        [authenticated] メールボックスの認証に成功しました
        [unavailable] 指定の操作は利用できません
        [failed] 操作に失敗しました
       *[retry] 認証失敗。メールボックス番号の後にシャープを押してください
        }
    .tts = { $state ->
        [login] メールボックス番号の後にシャープを押してください
        [password] 暗証番号の後にシャープを押してください
        [authenticated] メールボックスの認証に成功しました
        [unavailable] 指定の操作は利用できません
        [failed] 操作に失敗しました
       *[retry] 認証失敗。メールボックス番号の後にシャープを押してください
        }
    .morse = { $state ->
        [login] BOKKUSU BANGO SHAPU
        [password] PASUWADO SHAPU
        [authenticated] NINSHO SEIKO
        [unavailable] SOSA FUKA
        [failed] SOSA SHIPPAI
       *[retry] NINSHO SHIPPAI BOKKUSU BANGO SHAPU
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] 指定の操作は利用できません
        [muted] ミュートしました
        [unmuted] ミュートを解除しました
        [failed] 操作に失敗しました
       *[completed] 操作が完了しました
        }
    .morse = { $result ->
        [unavailable] SOSA FUKA
        [muted] MYUTO
        [unmuted] MYUTO KAIJO
        [failed] SOSA SHIPPAI
       *[completed] SOSA KANRYO
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] 話し中です。
        [unanswered] 相手が電話に出ませんでした。
        [declined] 相手が着信を拒否しました。
       *[failed] 電話をつなげませんでした。
        }
    .morse = TSUWA SHIPPAI

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] メールボックス番号の後に { $terminator }を押してください。
        [pin] 暗証番号の後に { $terminator }を押してください。{ voice-menu-back.tts }
        [retry] 認証失敗。メールボックス番号の後に { $terminator }。
        [menu] { $voice ->
                [shown] 受信は 1、伝言を残すには 2。
               *[hidden] { "" }
            } { $phone ->
                [shown] 電話から無線は 3。
               *[hidden] { "" }
            } { $announcement ->
                [shown] アナウンスは 4。
               *[hidden] { "" }
            } 選択後に { $terminator }。
        [folders] 受信箱は 1、保存済みは 2。{ voice-menu-back.tts }
        [inbox] 再生は 1、スキップは 2、保存は 3、削除は 4。{ voice-menu-back.tts }
        [empty] 次のメッセージはありません。{ voice-menu-back.tts }
        [destination] 宛先のメールボックス番号の後に { $terminator }。{ voice-menu-back.tts }
        [record-rf] 送信キーを押して録音し、離すと終了します。{ voice-menu-back.tts }
        [record-phone] 合図音の後に録音。終了は { $terminator }。{ voice-menu-back.tts }
        [review] 録音済み。再生は 1、録り直しは 2、{ $review_action ->
                [send] 送信は 3
               *[save] 保存は 3
            }. { voice-menu-back.tts }
        [saved] 保存しました。
        [full] メッセージの保存領域がいっぱいです。
        [interval] 間隔を分で入力し、{ $terminator }。{ voice-menu-back.tts }
        [announcement] 新規アナウンスは 0、登録済みは 1。{ voice-menu-back.tts }
       *[unavailable] 指定の操作は利用できません。
        }
    .morse = { $state ->
        [mailbox] BOKKUSU BANGO { $terminator }
        [pin] ANSHO BANGO { $terminator } { voice-menu-back.morse }
        [retry] NINSHO SHIPPAI BOKKUSU BANGO { $terminator }
        [menu] { $voice ->
                [shown] JUSHIN 1 DENGON 2
               *[hidden] { "" }
            } { $phone ->
                [shown] DENWA KARA MUSEN 3
               *[hidden] { "" }
            } { $announcement ->
                [shown] ANNAI 4
               *[hidden] { "" }
            } KAKUTEI { $terminator }
        [folders] JUSHIN 1 HOZON 2 { voice-menu-back.morse }
        [inbox] SAISEI 1 TSUGI 2 HOZON 3 SAKUJO 4 { voice-menu-back.morse }
        [empty] MESSEJI OWARI { voice-menu-back.morse }
        [destination] ATESAKI BOKKUSU BANGO { $terminator } { voice-menu-back.morse }
        [record-rf] PTT OSHITE ROKUON HANASHITE SHURYO { voice-menu-back.morse }
        [record-phone] AIZU NO ATO ROKUON SHURYO { $terminator } { voice-menu-back.morse }
        [review] ROKUON ZUMI SAISEI 1 TORINAOSHI 2 { $review_action ->
                [send] SOSHIN 3
               *[save] HOZON 3
            }. { voice-menu-back.morse }
        [saved] HOZON ZUMI
        [full] HOZON YORYO IPPAI
        [interval] KANKAKU FUN { $terminator } { voice-menu-back.morse }
        [announcement] SHINKI ANNAI 0 KISON 1 { voice-menu-back.morse }
       *[unavailable] SOSA FUKA
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = 戻るには { $back }、ゼロ、{ $terminator }。
    .morse = MODORU { $back } 0 { $terminator }

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [one] { $callsign }に新着メッセージが 1件あります。
       *[other] { $callsign }に新着メッセージが { $count }件あります。
        }
    .morse = { $count ->
        [one] { $callsign } SHINCHAKU 1 KEN
       *[other] { $callsign } SHINCHAKU { $count } KEN
        }


voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }。次は 1、間隔は 2、録り直しは 3。{ voice-menu-back.tts }
    .morse = { $name } TSUGI 1 KANKAKU 2 TORINAOSHI 3 { voice-menu-back.morse }
