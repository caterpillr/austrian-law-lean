# Review vlbg-personalvertretung-wahl (p0101-6)

**Urteil:** Rechenkern (Stufen beider § 22, Höchstzahlverfahren mit Los, § 28 Abs 2, Hälfte in § 37, sieben Tage) stimmt mit dem Text überein; kein K1. Vor der Einreichung fünf K2 zu Geltungsbereich und Fragen beheben. Nicht gebaut, kein Gate, nur Lesereview.

K1: 0, K2: 5, K3: 3, K4: 3.

## Befunde

1. **K2** `VlbgLPVG/Wahl.lean` (Kopf, `zuWaehlen`), `Fragen` `frage_lpvg_120`: § 1 Abs 3 LPVG: das Gesetz gilt nicht für Landesbedienstete in Betrieben, Lehrer an öffentlichen Pflichtschulen und an land- und forstwirtschaftlichen Berufs- und Fachschulen. Das fehlt überall, auch unter „Nicht modelliert“. Fix: Ausnahme in Kopf, Docstring und Frage („nicht in einem Betrieb, keine solche Lehrperson“).
2. **K2** `VlbgGPVG/Wahl.lean` (`zuWaehlen`), `frage_gpvg_15`: § 1 Abs 1 GPVG: PV nur in Gemeinden, in denen dauernd mindestens fünf Dienstnehmer beschäftigt sind. Nicht genannt; bei kleineren Gemeinden gibt `.zuweisung` eine Zuweisung an, wo es keine PV gibt. Die Begründung der Antwort stützt sich auf die Dienststelle. Fix: Voraussetzung in Kopf/Docstring (oder Eingabe) und in die Antwort („Ja, wenn die Bediensteten dauernd beschäftigt sind, § 1 Abs 1“).
3. **K2** `Fragen` `frage_nachwahl`: § 37 Abs 1 zählt die von *einem* Wahlkörper Gewählten und nur Verluste durch Erlöschen. Die Frage sagt „zwei Wahlkörper ... zwei von vier gewählten“ ohne Wahlkörper; verteilen sich die vier auf beide (je 1+1) und scheiden beide eines Wahlkörpers aus, ist nachzuwählen, das „Nein“ ist dann falsch. Fix: „Ein Wahlkörper hat vier Gewählte; zwei davon verlieren die Mitgliedschaft durch Erlöschen“. Im Kopf GPVG klarstellen, dass § 4 Abs 2 lit c (ganze PV) auch bei mehreren Wahlkörpern gilt.
4. **K2** `Fragen` `frage_vlbg_schulung`: Anspruch nur für Schulungen, die der Funktion dienen (§ 17 Abs 2), und nur für die erforderliche Zeit (Abs 1). Die Antwort sagt ohne Bedingung vier Tage zu. Fix: Bedingung in Frage oder Antwort.
5. **K2** `Fragen` `frage_lpvg_120`: § 22 Abs 1 zählt zum Wahlkörper auch die nach Abs 2 zugewiesenen Bediensteten; mit 81 Zugewiesenen wären es vier statt drei. Fix: „Wahlkörper mit 120 Dienstnehmern“ oder „ohne Zugewiesene“.
6. **K3** `frage_vlbg_schulung`: „Vier weitere Tage, wenn es Diensttage sind“ ist schief: die Rechnung 7 − 3 gilt in jeder Einheit, solange beide Zahlen gleich gezählt sind. Fix: „vier Tage, in derselben Zählweise wie die drei verbrauchten; ob Kalender- oder Diensttage, ist offen“.
7. **K3** `VlbgPV/Gemeinsam.lean` `wahlvorschlagWirksam`: `.ja` heißt nur „§ 28 Abs 2 erfüllt“; die Einbringungsfrist (Abs 1, vier Wochen vor dem Wahltag) bleibt ungeprüft. Fix: Docstring „`.ja` = Abs 2 erfüllt, nicht: wirksam“ oder umbenennen.
8. **K3** `VlbgGPVG/Wahl.lean`: § 43 (sinngemäße Anwendung auf Gemeindeverbände) wird nirgends erwähnt. Fix: eine Zeile unter „Nicht modelliert“.
9. **K4** `VlbgPV/Gemeinsam.lean`, Zitate: „mit ‚Abs. 2‘ statt ‚Abs. 3‘ in den Verweisen“: § 33 Abs 3 LPVG und Abs 2 GPVG enthalten keinen Absatzverweis, sie sind wortgleich. Fix: Zusatz streichen.
10. **K4** `beispiel_mandate_zwei`: „bei 40 Bediensteten (zwei zu wählende)“ gilt nur im LPVG (GPVG: drei). Fix: „LPVG“ ergänzen.
11. **K4** `nachwahlNoetig` Docstring: „Ersatzmitglieder vollzählig“ und „das Doppelte nach § 22 Abs 3“ widerspricht dem Gesetzeswort „gewählten“. `gewaehlt` ist die tatsächliche Zahl der Gewählten; die Annahme ist unnötig. Fix: so beschreiben, auch in PR.md (Notiz).

## Geprüft ohne Befund

Alle Zitate in „…“ gegen die Volltexte (Auslassungen gekennzeichnet); Stufen an allen Grenzen (LPVG 201 bis 300: vier; GPVG: sechs); Gleichstand vor und am letzten Mandat; § 28 Abs 2 der Fassungen vor dem 1.7.2022 wortgleich; §§ 17, 22, 33, 37 ohne frühere Fassung; Inkrafttretensbestimmungen. Rechtsprechung nicht neu abgefragt.

## Erledigung

| Befund | Was geschah |
|---|---|
| 1, 2 | Behoben: § 1 LPVG und § 1 Abs 1 GPVG als Voraussetzung im Kopf, im Docstring und in den Fragen. |
| 3 | Behoben: Die Frage nennt den Wahlkörper und das Erlöschen. |
| 4, 6 | Behoben: Frage nennt Funktionsbezug und Erforderlichkeit; Zählweise neu formuliert. |
| 5 | Behoben: „Wahlkörper mit 120 Dienstnehmern“. |
| 7, 8, 9, 10, 11 | Behoben in Docstrings, Kopf und Zitaten. |
