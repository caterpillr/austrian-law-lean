# Review: KOVG 1957, Leistungsbetrag, Zusatzrente und Zulagen, 25. 12. 2026

Unabhängige semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Keine Rechtsauskunft.

## Umfang

`KOVG/Leistungsbetrag.lean`, `KOVG/Schwerstbeschaedigt.lean`, `KOVG/Pflegezulage.lean`, `KOVG/Zusatzrente.lean`,
die Änderungen an `KOVG/Rente.lean` und `KOVG/RenteAllaussagen.lean` und `Fragen/Kriegsopfer.lean`.

## Methode

Zuerst nur Gesetzestext (geltende Gesamtfassung mit den Anmerkungen des RIS), Fragen und Signaturen; eigene Antworten
und Grenzwerte. Danach Vergleich mit Code und Prosa, ErläutRV 527 BlgNR XXV. GP zu § 113j und zwei Abfragen der
VwGH-Rechtssätze (`KOVG §11a`, Wiederholung: 36 Treffer; `KOVG §18 Abs3`: 26 Treffer). Gelesen ohne Build; die
Gegenbeispiele ergeben sich unmittelbar aus den Definitionen. Von den als wirkungslos oder nicht modelliert
eingestuften Abschnitten wurden § 64a, §§ 113a und 113i sowie §§ 113c, e und m bis q nachgelesen (Ergebnis in F10; die
übrigen ohne Fund).

Ohne Fund: die Grenztage 31. 1./1. 2. 2017 und 30. 6./1. 7. 2015, Geburten am Monatsersten und am 29. 2., die Alter 17,
18, 26 und 27, die Staffel 130 bis 280, die Grenze der Zusatzrente, die Rundung nach § 63 Abs 3 und alle geführten
Beträge 2025 und 2026 gegen die Anmerkungen.

## Funde

Klasse 1 (verdrehte Ungleichung, falsche Rundung): keine.

### Klasse 2: Widerspruch zu Text, Rechtsprechung oder Prosa

**F1. Gliedmaßenverluste nach § 18 Abs 3 verlangen im Modell Hilflosigkeit und außergewöhnliche Pflege.**
`KOVG.Pflegezulage.stufeGebuehrt` (Zeile 111), Kopf `## Rechtsprechung`.
VwGH 95/09/0120 (ECLI:AT:VWGH:1997:1995090120.X01): »Bei Vorliegen der dort genannten Gesundheitsschädigungen ist damit auch ohne Rücksicht auf die tatsächlichen Auswirkungen in bezug auf eine Hilflosigkeit nach § 18 Abs 1 KOVG eine Pflegezulage zuzuerkennen«.
Ebenso 81/09/0133. Das Modell gibt für beide Oberarme exartikuliert (Stufe IV) `stufeGebuehrt .IV .ja .nein false = .nein`
und ohne Hilflosigkeit immer `.nein` (`voraussetzungen`). Der Kopf nennt nur Rechtssätze zum Einzelfall und zu den
Beträgen; dieser fehlt. Auch die Antwort bei `frage_pflege_drei` nennt Hilflosigkeit und außergewöhnliche Pflege als
allgemeine Voraussetzung. Vorschlag: Eingabe „Verlust nach Abs 3“ (dann `.ja` für die Stufe der Ziffer), Satz dazu,
Rechtssatz in den Kopf.

**F2. `anspruch` verneint die Schwerstbeschädigtenzulage, die § 11a Abs 5 gibt.**
`KOVG.Schwerstbeschaedigt.anspruch` (Zeile 83), `satz` (Zeile 120).
Abs 5 gibt Empfängern einer Pflege- oder Blindenzulage die Zulage, „falls sich nicht aus Abs. 1 bis 4 ein höherer
Betrag ergibt“, also auch ohne Summe 130. `anspruch true [] 0 = .nein`, während `satz 0 .stufe3 = 50`.
VwGH 99/09/0122 (ECLI:AT:VWGH:2002:1999090122.X03): »Ein Anspruch auf Pflegezulage gemäß § 18 Abs. 3 Z. 8 KOVG 1957 vermittelt (anders als eine Pflegezulage nach § 18 Abs. 1 KOVG 1957) ohne weiteres die Leistung einer Schwerstbeschädigtenzulage nach § 11a Abs. 5 KOVG 1957.«
`anspruch` liest den Pflegebezug nicht. Der Docstring von `satz` setzt außerdem Erwerbsunfähigkeit voraus, die Abs 5
nicht nennt. Vorschlag: `Pflegebezug` in `anspruch` aufnehmen; die Frage zur Summe 125 um „ohne Pflege- oder
Blindenzulage“ ergänzen.

**F3. Nach dem 31. 1. 2017 entstehen im Modell neue Alterserhöhungen.**
`KOVG.Leistungsbetrag.gebuehrt` (Zeile 97), `erhoehtAbs2`, `stufeAbs3`.
Liegt der Altersbeginn vor dem 1. 2. 2017, genügt `schwer` am Stichtag. Wer 1950 geboren ist, seit 2000 eine Grundrente
mit 40 vH hat und erst 2020 schwerbeschädigt wird, bekommt nach dem Modell die Erhöhung
(`erhoehtAbs2 ⟨1950,5,5⟩ ⟨2000,1,1⟩ ⟨2026,1,1⟩ true true = true`) und die Stufe 65 oder höher. Er hatte sie am
1. 2. 2017 nicht; § 113j Abs 1 Z 4 sagt „erfolgen nicht mehr“. Auch Annahme 3 („bereits hatte“) deckt das nicht.
Zweitens steht `zuerkanntAb` ab 2017 ohne weiteres für Z 6. Z 6 verlangt aber, dass noch nie ein Antrag eingebracht
wurde; wer vor 2017 erfolglos beantragt hat und die Grundrente erst später bekommt (Z 5), ist kein Fall der Z 6.
Vorschlag: Eingaben „schwerbeschädigt am 31. 1. 2017“ und „erster Antrag“, oder diese Fälle als offen bzw. nein.

**F4. Befund „offen fünf unter einer Grenze“ ist nicht umgesetzt.**
`KOVG/Schwerstbeschaedigt.lean`, `## Befunde` (Zeile 42): „Für Summen ab fünf unter einer Grenze gibt das Modell
`.offen`.“ Nur `anspruch` kennt `.offen`, und nur für 125 bis 129. Für 155, 185, 215, 245 und 275 liefern
`satzNachSumme` und `satz` die untere Stufe als feste Zahl. Entweder die Prosa auf die 130 beschränken oder die Stufen
mitführen.

**F5. „Ja“ für den studierenden Sohn ohne die Voraussetzungen des § 41 Abs 1 Z 1.**
`Fragen.Kriegsopfer.frage_student_zwanzig`, `KOVG.Zusatzrente.familienzulageKind`.
§ 41 Abs 1 Z 1 verlangt, dass sich das Kind wegen der Ausbildung noch nicht selbst erhalten kann, und bei Einrichtungen
nach § 3 StudFG: Die Rente gebührt „nur dann, wenn“ ein ordentliches Studium ernsthaft und zielstrebig betrieben wird.
Die Frage sagt nur „studiert“, die Antwort sagt „Ja“. Die Studienvoraussetzung steht weder beim Parameter `ausbildung`
noch unter Annahmen oder „Nicht modelliert“.

### Klasse 3: überzogen, fehlende Fälle, übersehene Vorschriften

**F6. § 113j bei der Schwerstbeschädigtenzulage.** `gebuehrtNeu` (Zeile 161) benutzt `antragMoeglich`.
* § 11a nennt keinen Antrag, Z 4 verbietet Erhöhungen und Z 5 Anträge. Ob einem Bestandsbezieher die Zulage nach 2017
  erstmals von Amts wegen zuerkannt werden kann (neu erwerbsunfähig nach Verschlimmerungsantrag), sagt der Text nicht;
  das Modell gibt `false`.
* Für Erstantragsteller gibt die Funktion `true` für „neu zuerkannt oder erhöht“; nach Z 6 Satz 2 gilt nach der
  Zuerkennung Z 4.
* `satz` hebt ohne Hinweis bei neu zuerkannter Pflegezulage an; bei Bestandsbeziehern wäre das eine Erhöhung nach Z 4.

**F7. § 12 Abs 3 bleibt neben § 113j unerwähnt.** `KOVG/Zusatzrente.lean` Kopf (Zeile 15: „die Bestimmungen gelten daher
für Erstanträge … und für den Diätzuschuss“). Z 5 betrifft Anträge. Grundrenten-Erhöhungsanträge bleiben möglich, und bei
Erhöhung auf wenigstens 50 vH ist nach § 12 Abs 3 von Amts wegen über Zusatzrente und Familienzulagen zu entscheiden.
Ob das nach 2017 gilt, ist offen. Die Antwort „Nein“ zu `frage_zusatzrente_nachtraeglich` trifft das Beantragen, sollte
den Amtsweg aber nennen.

**F8. Verheiratetes Kind unter 18.** `familienzulageKind 17 false false true = .ja`. § 41 Abs 2 kennt keine Altersgrenze,
und Annahme 5 nennt die Übertragung offen. Unter 18 wird `verheiratet` nicht gelesen.

**F9. Eingetragene Partner fehlen.** § 111 Abs 2 wendet die §§ 13, 16 und 41 sinngemäß an. `Angehoeriger`,
`einkommenMonatCent` und „Nicht modelliert“ schweigen dazu.

**F10. Vorschriften, die modellierte Ergebnisse ändern, fehlen oder sind falsch bezeichnet.**
* § 64a Abs 1 Satz 2: Bei Zusammentreffen mit einer Witwen(Witwer)rente wird deren Zusatzrente samt Zulage nach § 35a
  bei der Beschädigtenzusatzrente als Einkommen angesetzt, wenn das günstiger ist. Das betrifft `zusatzrenteCent`; die
  Einstufung als wirkungslos beim Durchgehen der Abschnitte trifft nicht zu.
* Das Ruhen bei Heilbehandlung steht in § 29, nicht in „§ 25 und folgende“ (`KOVG/Pflegezulage.lean`, Zeile 59). § 29
  Abs 2 stellt auch Diätzuschuss, Kleiderpauschale und Zusatzrente ein; in `KOVG/Zusatzrente.lean` fehlt das.
* § 61 (Ruhen bei Freiheitsstrafe; Abs 3 für Familienzulagen in Erziehungsanstalten) wird nirgends genannt.

**F11. Praktisch Blinde und § 19 Abs 5 Satz 1.** `blindenStufe .praktischBlind false true = some .II` (besonderes Ausmaß,
kein Fall des Abs 4 Satz 2) entscheidet still, dass „dem Blinden“ praktisch Blinde nicht erfasst. Abs 1 zählt sie zu
den „Blinden im Sinne der Abs. 2 und 3“, Abs 5 Satz 2 grenzt ausdrücklich auf Abs 2 ein. Offene Lesart, `none`.

**F12. § 18 Abs 2 letzter Satz fehlt.** Die eigene Voraussetzung der Stufe V (zwei Gebrechen, die je für sich
Hilflosigkeit verursachen, oder besonders erhöhtes Ausmaß) ist weder Eingabe noch als nicht modelliert genannt;
`stufeGebuehrt .V` begnügt sich mit außergewöhnlicher Pflege und kann für die Stufe V zu Unrecht `.ja` geben (vgl. auch
VwGH Ra 2024/11/0063).

**F13. Materialien und Z 6 Satz 2.** Der Kopf von `KOVG/Leistungsbetrag.lean` zitiert, Erstantragstellern stünden „bei
der Erstantragstellung und danach sämtliche Leistungen offen“, der Befund sagt, nach der Zuerkennung blieben nur drei
beantragbar. Der Befund folgt dem Gesetzestext; dass die Materialien anders lauten, wird nicht gesagt (Spannung
„Materialien“).

### Klasse 4: kleinere Unschärfen

* **F14.** `erhoehteStufeVDrittelcent`: § 19 Abs 5 Satz 2 erhöht „die Blindenzulage“ (gleich welcher Stufe) um ein
  Drittel des Betrags der Stufe V. Stufe V plus Drittel ist eine Lesart (gestützt von § 11a Abs 5), nicht als solche genannt.
* **F15.** `KOVG/Rente.lean` Zeilen 51, 52 und 139: „bekommt sie erst ab“ und „bekommt die Erhöhung ab“ behaupten eine
  Zahlung, die § 113j für Bestandsrenten ausschließt. `KOVG/RenteAllaussagen.lean` Zeile 22: § 11 Abs 2 gilt nicht erst
  seit 1. 1. 2008 (die Novelle 2008 nach § 115 Abs 11 betrifft Abs 1).
* **F16.** `frage_pflege_drei`: „Wie hoch …?“ wird mit „Ja, ein fester Betrag“ beantwortet. `frage_frau_schalttag`:
  „ab einem Tag nach dem 1. 3. 2023“, der Code schließt den 1. 3. ein.
* **F17.** `KOVG/Pflegezulage.lean`, `## Befunde`: Fettdruck beim Punkt zur Stufe V nicht geschlossen; „Die Beträge gelten
  für eine Zuerkennung oder Neubemessung nach § 113j Abs 1 Z 5 und 8“ passt nicht für Führzulage und Kleiderpauschale
  (nicht in Z 5).
* **F18.** `KOVG/Schwerstbeschaedigt.lean`, `## Rechtsprechung`: „Ein Rechtssatz“ ohne Nummer (VwGH 91/09/0217,
  ECLI:AT:VWGH:1993:1991090217.X02).
* **F19.** Befundtitel „seit 2017 keine Alterserhöhung mehr“ sagt mehr als das Modell, das bei Erstzuerkennung die
  Erhöhung gibt. `zusatzrente_differenz` zeigt nur Beispiele; die Aussage „je Euro Einkommen ein Euro weniger“ ist als
  Satz nicht bewiesen (`zusatzrente_faellt` zeigt nur, dass sie nicht steigt).

## Erledigung

| Fund | Erledigt |
|---|---|
| F1 | VwGH 95/09/0120 im Kopf von `KOVG/Pflegezulage.lean`; neu `pflegeGliedmassen` ohne Hilflosigkeitsprüfung, `gliedmassen_ohne_hilflosigkeit`; `stufeGebuehrt` gilt nur außerhalb der Aufzählung; Frage neu gefasst. |
| F2 | `Schwerstbeschaedigt.anspruch` nimmt den Pflegebezug auf (Abs 5, VwGH 99/09/0122); Annahme 4. |
| F3 | `erhoehtAbs2` und `stufeAbs3` nehmen `schwerAb`; spätere Schwerbeschädigung gibt keine neue Erhöhung. `zuerkanntAb` ist die erstmalige Zuerkennung; frühere erfolglose Anträge sind als Grenze genannt. |
| F4 | `satz` ist `Option`: nahe unter jeder Grenze `none`, außer Abs 5 entscheidet (`satz_offen`); Befund neu. |
| F5 | Frage und Annahme 4 nennen die Voraussetzungen des § 41 Abs 1 Z 1. |
| F6 | `gebuehrtNeu` entfernt; `satz` ist als Satz für eine Zuerkennung beschrieben, die Antragsfrage beantwortet `antragMoeglich`. |
| F7 | § 12 Abs 3 als offen genannt, Kopf auf Anträge eingeschränkt. |
| F8 | Verheiratung gibt auch unter 18 `.offen`. |
| F9 | § 111 Abs 2 zitiert und genannt. |
| F10 | § 29, § 61 und § 64a Abs 1 Satz 2 unter ‚Nicht modelliert‘. |
| F11, F14 | Als Lesart gekennzeichnet. |
| F12 | § 18 Abs 2 Satz 3 unter ‚Nicht modelliert‘. |
| F13 | Abschnitt ‚Spannungen‘ in `KOVG/Leistungsbetrag.lean`. |
| F15 bis F19 | Wortlaut in `KOVG/Rente.lean`, `KOVG/RenteAllaussagen.lean`, `Fragen/Kriegsopfer.lean` und den Köpfen berichtigt; Rechtssatz 91/09/0217 mit Nummer; Befundtitel an `zusatzrente_faellt`. |
