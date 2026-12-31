# Review: Wiener und Burgenländisches Landeslehrer-Diensthoheitsgesetz (WrLDHG, BgldLDHG, Fragen)

Gegenprüfung durch einen frischen Unteragenten (Sonnet), in zwei Schritten: zuerst nur aus dem Gesetzestext (Wien 20000106, Burgenland 10000393,
Stand 30. 12. 2026) und den Fragen, dann der Vergleich mit dem Modell. 19 Befunde.

## Befunde

- B1 · Fragen (Wien, Frage 2) · Kl. 1 · § 18a Abs 1: die Periode der am 31. 12. 2018 bestehenden Kommissionen endet am 31. 8. 2019; die Frage
  unterstellte eine 2018/19 begonnene Periode.
- B2 · WrLDHG `nominierungRechtzeitig` · Kl. 1 · Der 31. 8. als letzter Tag des Schuljahres.
- B3 · WrLDHG `stellvertreterVerhindertFestgestellt` · Kl. 1 · § 17 Abs 3 verweist auf Z 1, 2 **und 4**; der Dokstring nannte nur Z 1 und 2.
- B4 · BgldLDHG `bindungAnVorschlag` · Kl. 1 · Ein verspäteter Vorschlag nach Fristende.
- B5 · BgldLDHG `einberufungRechtzeitig` · Kl. 1 · Unter acht Tagen ist die Einberufung nicht rechtzeitig, das ist geregelt (`nein`).
- B6 · BgldLDHG `einberufungRechtzeitig` · Kl. 1 · „unter Bekanntgabe der Beratungsgegenstände“ fehlte als Eingabe.
- B7 · BgldLDHG `schulleiterZustaendigFestgestellt` · Kl. 1 · Die Zuständigkeit gilt nur für Lehrpersonen an der Stammschule.
- B8 · beide · Kl. 1/2 · Überschrift „Frist ohne Folge“ war zu weit; die Zweimonatsfrist nennt die Folge ausdrücklich.
- B9 · Befund-Zeile „Wer entscheidet …“ · Kl. 2 · Behauptete ein Schweigen, das der Text bei Ferien und Vorlauf nicht hat.
- B10 · WrLDHG Befund „Gleichstand …“ · Kl. 2 · Für die Leistungsfeststellung gilt die einfache Mehrheit (§ 8 Abs 4).
- B11 · BgldLDHG `beschlussfaehigWertung` · Kl. 2 · § 16 Abs 8 sagt nichts zum Fehlen anderer Mitglieder.
- B12 · WrLDHG Zitat · Kl. 2 · § 18a Abs 1: die Nachbesetzung ist Satz 4, die Mitgliederregel Satz 3.
- B13 · WrLDHG · Kl. 2 · § 10 war als modelliert zitiert, aber keine Definition setzt ihn um.
- B14 · WrLDHG · Kl. 2 · § 18a Abs 1 Satz 2 und 4 fehlten in „Nicht modelliert“.
- B15 · beide · Kl. 3 · Fristende auf Samstag, Sonntag oder Feiertag: das Gesetz regelt die Verschiebung nicht.
- B16 · WrLDHG `nominierungRechtzeitig` · Kl. 3 · Schriftform und Einlangen (§ 14 Abs 1) sind nicht als Eingabe benannt.
- B17 · WrLDHG · Kl. 3 · Stellvertreter, der nach § 17 Abs 1 Satz 2 Vertreter wird: ungeklärt.
- B18 · WrLDHG Dokstring · Kl. 4 · „LGBl. Nr. 2019“ ist keine Fundstelle.
- B19 · BgldLDHG `schulleiterZustaendig…`-Dokstring · Kl. 4 · § 16 Abs 8: die Mehrheit ist Satz 2, der Vorsitz Satz 3, der Gleichstand Satz 4.

Ohne Befund: die Gleichstandsregel des Disziplinarsenats (§ 12 Abs 4), § 17 Abs 4 (42 Tage, danach `offen`), § 16 Abs 5 und 6, das Quorum 4 zu 2,
§ 17 Abs 7 Burgenland.

## Erledigung

| Befund | Was geschah |
| --- | --- |
| B1 | Frage auf die Periode ab 1. 9. 2019 umgestellt (`nominierungRechtzeitig 2019`, Nominierung am 1. 9. 2024 `nein`); Lesart Schuljahr ergänzt. |
| B2 | Nicht übernommen: der 31. 8. ist der letzte Tag des Schuljahres; ob er noch „vor Ablauf“ liegt, sagt das Gesetz nicht. Bleibt `offen`, begründet im Dateikopf. |
| B3 | Dokstring korrigiert (Z 1, 2 und 4; Z 4 nicht modelliert). Frage nennt Z 4 als nicht geprüft. |
| B4 | Teilweise: ein Vorschlag nach dem Ende bindet nicht, aber erst nach einer Woche Puffer (`.nein`); davor `offen`. Grund: die Verschiebung auf Wochenende oder Feiertag ist nicht geregelt (B15). |
| B5 | Umgesetzt: unter acht Tagen `nein`; Satz `einberufung_nie_nein` gestrichen. |
| B6 | Umgesetzt: Eingabe `mitBeratungsgegenstaenden`; ohne sie `offen`. |
| B7 | Umgesetzt: Eingabe `anDerStammschule`. |
| B8 | Umgesetzt: Überschrift und Befund neu gefasst. |
| B9 | Umgesetzt: Befund-Zeile in `site/beitraege/befunde/APneu.md` neu gefasst. |
| B10 | Umgesetzt: Gleichstand-Befund unterscheidet Leistungsfeststellung (einfache Mehrheit) und Disziplinarkommission. |
| B11 | Umgesetzt: als Lesart gekennzeichnet. |
| B12 | Umgesetzt: Satznummern korrigiert. |
| B13 | Umgesetzt: § 10 aus den modellierten Bestimmungen genommen, unter „Nicht modelliert“ geführt; Eintrag in `stand/` entfernt. |
| B14 | Umgesetzt: unter „Nicht modelliert“ ergänzt. |
| B15 | Teilweise: Puffer von einer Woche als vorsichtige Grenze, ausdrücklich als Lesart; Feiertage nicht modelliert. |
| B16 | Umgesetzt: Lesart Einlangen im Dateikopf. |
| B17 | Umgesetzt: Vorbehalt im Dateikopf. |
| B18 | Umgesetzt: Fundstelle ohne Index. |
| B19 | Umgesetzt: Satznummern § 16 Abs 8. |

Offen bleiben: B4/B15 (Verschiebung eines Fristendes ist eine offene Frage des Gesetzgebers, nicht des Modells); die Gruppenbedingung § 17 Abs 2 Z 4
(Verweis auf § 13 Abs 1 Z 2 und 5, § 13 Abs 1 hat keine Ziffern; mutmaßlich Abs 2, nicht entschieden); Fassungen vor 2019 (Wien) und vor 2026 (Burgenland).
