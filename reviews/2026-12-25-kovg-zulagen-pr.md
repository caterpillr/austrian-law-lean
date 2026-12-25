# Zweites Review: KOVG 1957, Leistungsbetrag, Zusatzrente und Zulagen, 25. 12. 2026

Unabhängige semantische Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Keine Rechtsauskunft.

## Umfang und Methode

`KOVG/Leistungsbetrag.lean`, `KOVG/Pflegezulage.lean`, `KOVG/Schwerstbeschaedigt.lean`, `KOVG/Zusatzrente.lean`,
die Änderungen an `KOVG/Rente.lean` und `KOVG/RenteAllaussagen.lean` und `Fragen/Kriegsopfer.lean`.
Zuerst Gesetzestext, Fragen und Signaturen, dann Modell und Prosa, zuletzt das erste Review
(`reviews/2026-12-25-kovg-zulagen.md`). Gelesen ohne Build; die Gegenbeispiele folgen unmittelbar aus den Definitionen.
`tools/zitate.py` über die Module: ohne Fehler. Das Zitat aus ErläutRV 527 BlgNR XXV. GP und der Rechtssatz zu VwGH
99/09/0122 wurden an der Quelle nachgelesen.

Nachgelesen aus den als wirkungslos eingestuften Abschnitten: § 113i, §§ 113c und 113e, §§ 113m bis 113q, dazu § 113a.
Ohne Fund: Sie ändern keines der Ergebnisse für 2025 und 2026 im Erstantrag. Ebenso ohne Fund: die geführten Beträge
2025 und 2026, die Rundung nach § 63 Abs 3, die Grenztage 1. 2. 2017 und 1. 7. 2015, die Staffel des § 11a Abs 4 und
die Alter 18 und 27.

## Funde

Klasse 1 (verdrehte Ungleichung, falsche Rundung): keine.

### Klasse 2: Widerspruch zu Text oder Prosa

**P1. Die Stufen II bis V werden schon bei der notwendigen Voraussetzung bejaht.**
`KOVG.Pflegezulage.stufeGebuehrt`.
§ 18 Abs 2: „Die Gewährung der Pflegezulagen der Stufen II bis V setzt voraus, daß die Dienstbeschädigung
außergewöhnliche Pflege und Wartung erfordert“. Das ist eine notwendige Bedingung; die Höhe richtet sich nach der
Schwere des Leidenszustandes, und Stufe V hat eigene Voraussetzungen (Abs 2 letzter Satz). Das Modell gibt
`stufeGebuehrt ⟨2026,1,1⟩ .V .ja .ja false = some .ja`, ebenso für II, III und IV mit denselben Eingaben. Dass Satz 3
unter ‚Nicht modelliert‘ steht, ändert das Ja nicht.
Vorschlag: für die Stufen über I eine Eingabe `schwereDerStufe : Wertung` (Voreinstellung `.offen`, bei V nach Abs 2
letzter Satz) mit `und` verknüpfen; der Fall „Stufe III bei Krankenlager“ bleibt `hilflos`. Satz `voraussetzungen`
ergänzen.

**P2. `KOVG/RenteAllaussagen.lean` sagt weiter, die Erhöhung gelte und werde bezogen.**
Befunde zu `erhoeht_iff`, `erhoeht_mono_stichtag`, `beginn_mono_geburt`, `beginn_frau_fuenf_frueher` und die
Docstrings (auch bei `beispiele_erhoehung`): „Die Erhöhung nach Abs 2 gilt am Stichtag genau dann, wenn …“, „bekommt
die Erhöhung nie später“, „bekommt die Erhöhung (Mann) vom 1. 12. 2026“. Nach § 113j Abs 1 Z 4 bekommt sie bei
schon zuerkannter Grundrente niemand, dessen Beginn nicht vor dem 1. 2. 2017 liegt. Der Absatz ‚Geltungsbeginn‘ allein
trägt das nicht, weil die Befunde für sich gelesen werden. Außerdem veraltet: § 11 Abs 3 sei „nicht modelliert“
(jetzt `Leistungsbetrag.stufeAbs3`). F15 des ersten Reviews ist damit nur in `KOVG/Rente.lean` erledigt.
Vorschlag: durchgehend „Voraussetzungen des Abs 2 erfüllt“ statt „gilt“ und „bekommt“; Verweis auf `stufeAbs3`.

### Klasse 3: überzogen oder fehlende Voraussetzung

**P3. Spätere Schwerbeschädigung ist fest mit „nein“ entschieden.**
`KOVG.Leistungsbetrag.erhoehtAbs2`, `stufeAbs3`, `grenze_2017` (vierter Fall).
Beispiel: geboren 1950, Grundrente seit 2000, erst 2020 auf 50 vH erhöht. § 113j Abs 1 Z 4 verbietet „Erhöhungen der
Zulage zur Grundrente“; Z 5 und Z 8 lassen den Erhöhungsantrag auf Grundrente und ihre Neubemessung zu. Ob die dabei
erstmals entstehende Zulage eine solche „Erhöhung“ ist, sagt der Text nicht; die Materialien sprechen von
altersbedingten Erhöhungen. Das Modell nennt das nicht als Lesart, während es die verwandte Frage (Spalte nach § 11
Abs 3 bei höherem Grad) ausdrücklich offen lässt.
Vorschlag: für „Altersbeginn vor dem 1. 2. 2017, Schwerbeschädigung erst danach“ offen (`Wertung` bzw. eigener
Ausgang). Mindestens als Lesart mit Gegenlesart unter Annahmen führen.

**P4. `satz` wendet Abs 4 auch auf nicht Erwerbsunfähige an.**
`KOVG.Schwerstbeschaedigt.satz`, `satz_offen`.
`satz 280 .ziffer8bis12 = some 80`. Ohne Erwerbsunfähigkeit (§ 11a Abs 1) gibt es aus Abs 4 nichts, es bleibt die Höhe
nach Abs 5 (30 vH). `anspruch` liest `erwerbsunfaehig`, `satz` nicht.
Vorschlag: Parameter `erwerbsunfaehig`; ohne ihn `some (satzNachPflege p)`. Sonst die Voraussetzung im Docstring und
unter Annahmen nennen.

**P5. `frage_summe_125` übergeht § 113j und nennt die entscheidenden Annahmen nicht.**
Wer anerkannte Dienstbeschädigungen hat, hat in der Regel schon Ansprüche geltend gemacht und kann die Zulage seit
1. 2. 2017 nicht mehr beantragen (Z 5; `antragMoeglich .schwerstbeschaedigtenzulage true` ist `false`). Die Antwort
„Offen“ betrifft nur die Summe. Sie setzt außerdem Erwerbsunfähigkeit und keinen Bezug einer Pflege- oder
Blindenzulage voraus (bei Bezug nach Abs 5 „Ja“).
Vorschlag: Frage als Erstantrag stellen („Ich bin erwerbsunfähig, beziehe keine Pflege- oder Blindenzulage und
beantrage erstmals Leistungen nach dem KOVG …“).

**P6. `frage_student_zwanzig` antwortet „Ja“ ohne die Voraussetzungen des § 16.**
Die Familienzulage gebührt nur Schwerbeschädigten auf Antrag zur Zusatzrente; Frage und Antwort setzen beides nicht
voraus („sind gesondert“).
Vorschlag: „Ja, wenn Sie schwerbeschädigt sind und Anspruch auf eine Zusatzrente haben.“

**P7. `frage_pflege_drei` nennt die entscheidende Annahme nicht.**
Kommt ein weiteres Gebrechen dazu, das für sich Hilflosigkeit verursacht, gebührt nach § 18 Abs 2 Stufe V, nicht IV.
Vorschlag: „… wenn der Verlust Folge der Dienstbeschädigung ist und kein weiteres Gebrechen dazukommt, das die Stufe V
begründet“.

### Klasse 4: kleinere Unschärfen

* **P8.** `frage_frau_schalttag`: „(im Modell ab 1. 3. 2023)“ und „gebührt die Erhöhung im Modell (… Lesart)“ sind keine
  Alltagssprache. „ab einem Tag nach dem 1. 3. 2023“ widerspricht dem Code, der den 1. 3. einschließt (F16 des ersten
  Reviews, als erledigt geführt). Es fehlt die Voraussetzung der Z 6, dass vorher nie ein Antrag eingebracht wurde.
  Vorschlag: „Ja, anders wäre es nur, wenn Sie noch nie etwas nach diesem Gesetz beantragt hätten und die Grundrente
  erstmals ab 1. 3. 2023 oder später bekämen“ sinngemäß hinter das „Nein“.
* **P9.** `site/befunde.md` („seit 2017 keine Alterserhöhung mehr“) und der Titel von `KOVG/Leistungsbetrag.lean` sagen
  mehr als das Modell, das bei erstmaliger Zuerkennung die Erhöhung gibt. Vorschlag: „keine neue Alterserhöhung zu einer
  schon zuerkannten Grundrente“.
* **P10.** `KOVG.Zusatzrente.diaetGruppe`: Docstring „45 bis 69“ für die Gruppe „50/60 vH“; der Code gibt ab 65 die
  Gruppe 3. Vorschlag: „45 bis 64; ab 65 (von 70 mitumfasst) Gruppe 3“, dazu ein Beispiel mit 64 und 65.
* **P11.** `KOVG/Zusatzrente.lean`, ‚Nicht modelliert‘: § 29 Abs 2 (Einstellung von Diätzuschuss und Zusatzrente ab dem
  vierten Monat einer Heilbehandlung mit voller Verpflegung) fehlt (Rest von F10 des ersten Reviews).
* **P12.** `KOVG.Leistungsbetrag.gebuehrt` prüft nicht `zuerkanntAb ≤ stichtag`: Beginn 2010, Grundrente erst ab 2020,
  Stichtag 2015 ergibt `true`. Vorschlag: die Bedingung aufnehmen oder als Voraussetzung im Docstring nennen.
* **P13.** Befunde, die nur eine Definition ausrechnen, als „ausgewiesen“ kennzeichnen: `krankenlager_mindestens_III`,
  `gliedmassen_ohne_hilflosigkeit`, `erhoehte_stufe_V`, `pflege_nie_weniger`, `zusatzrente_faellt`, `kind_alter`.

## Zum ersten Review

Die Korrekturen zu F1 bis F9, F11 bis F14 und F18 sind vorhanden und in der Sache richtig; offen bleiben die Reste P3
(Umkehr zu F3), P4 (zu F2) und P1 (zu F12). F10 (P11), F15 (P2), F16 (P8) und der Befundtitel aus F19 (P9) sind nur
teilweise erledigt, obwohl die Tabelle ‚Erledigung‘ sie als erledigt führt.

## Erledigung

| Fund | Was geändert wurde |
|---|---|
| P1 | `stufeGebuehrt` hat die Wertung `schwereDerStufe` (Voreinstellung offen) für die Stufen II bis V; Beispiele in `voraussetzungen`. |
| P2 | `KOVG/RenteAllaussagen.lean` spricht von erfüllten Voraussetzungen des Abs 2 und verweist auf `stufeAbs3`. |
| P3 | `erhoehtAbs2`: als Lesart mit Gegenlesart benannt. |
| P4 | `Schwerstbeschaedigt.satz` hat die Eingabe `erwerbsunfaehig`; ohne sie zählt nur Abs 5. |
| P5, P6, P7, P8 | Fragen um die entscheidenden Annahmen ergänzt, Alltagssprache. |
| P9 | „keine neue Alterserhöhung zu einer schon zuerkannten Grundrente“ in Befund und Modultitel. |
| P10 | `diaetGruppe`: 45 bis 64; Beispiele für 64 und 65. |
| P11 | § 29 Abs 2 unter „Nicht modelliert“. |
| P12 | Doc-Kommentar `gebuehrt` nennt die Voraussetzung `zuerkanntAb ≤ stichtag`. |
| P13 | Die genannten Sätze sind als ausgewiesen gekennzeichnet. |

## Nachtrag der Schlussprüfung

* `Pflegezulage.blindenStufe` gab für praktisch Blinde mit besonders erhöhtem Pflegeausmaß, aber ohne die Eingabe zu weiteren
  Gebrechen, die Stufe II. § 19 Abs 5 spricht nur vom Blinden; das Ergebnis ist jetzt `none`, mit Beispielen in `blinden_stufen`.
* Doc-Kommentar von `stufeGebuehrt`: gefragt ist, ob die Zulage mindestens in der Höhe der Stufe gebührt.
