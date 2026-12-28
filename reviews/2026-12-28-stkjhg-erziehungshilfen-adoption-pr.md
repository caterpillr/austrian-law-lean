# Review vor dem PR: StKJHG §§ 4, 6, 7, 9, 24 bis 30, 32, 36 bis 40, 42, 43, 45, 50

Inoffiziell, keine Rechtsauskunft. Erst Gesetzestext und Fragen, dann das Modell (die Antworten standen in derselben Datei wie die Fragen und waren
dabei sichtbar); nichts gebaut, keine RIS-Abfrage, nur gespeicherte Seiten. Die Antworten in `Fragen/KinderJugendhilfeStmkHilfen.lean` sind im Ergebnis richtig.

**Zahl je Klasse: K1 0 · K2 4 · K3 2 · K4 6.**

## K2: fehlende Voraussetzung, Altfall, im Code entschiedene Lesart
- **K2-1** `StKJHG/Kostentragung.lean`, `zuschussHoechstens`, Abschnitt „Geltungsbeginn“. Die Höchstgrenze des § 43 Abs 3 gilt nicht erst seit 19. 12. 2017:
  Schon die Stammfassung (`LST40014829`) sagt in Abs 3: „Als Höchstgrenze … gilt das durch Verordnung gemäß § 34 Abs. 2 festgelegte Pflegekindergeld.“
  Für 31. 12. 2013 bis 18. 12. 2017 liefert das Modell `none`, der Kopf behauptet das Gegenteil des Textes. Vorschlag: Grenze 31. 12. 2013, Beispiel auf
  `⟨2013, 12, 30⟩ = none`, Kopf berichtigen (die Fassung von damals: „Wird … untergebracht“, Antragsberechtigte auch Kind und Unterhaltspflichtige).
- **K2-2** `StKJHG/Einrichtungen.lean`, `absehenMoeglich`. `!einzelperson && betreutKinder` schließt Einzelpersonen von § 7 Abs 8 aus. VwGH Ra 2020/11/0227
  (Rechtssatz L01), im selben Kopf angeführt: Unter den Begriff der privaten Einrichtung sind „in Ausnahmefällen auch Einzelpersonen zu subsumieren“.
  Vorschlag: Einzelperson mit Betreuung und anderer Bewilligung ergibt `offen` statt `nein`; Docstring und Beispiel `true .nein true .ja` anpassen.
- **K2-3** `StKJHG/Zustaendigkeit.lean`, `zustaendig`. Hauptwohnsitz außerhalb, gewöhnlicher Aufenthalt in der Steiermark, Gefahr, verständigt: Ergebnis ist der
  Handlungsbezirk (`beispielBesuch`: 7). Nach der im Kopf offen gelassenen Gegenlesart ginge die Zuständigkeit auf Bezirk 3 über (§ 6 Abs 2 Satz 3).
  Vorschlag: in diesem Fall `none`; Beispiel und Satz unter „Lesarten“ („außer der Handlungsbezirk“: nur vor der Verständigung) anpassen.
- **K2-4** `Kostentragung.rueckerstattung`. § 43 Abs 5 Satz 1 verpflichtet nur die „gemäß Abs. 1 und 3 antragsberechtigten Personen“. Abs 1 hat heute keine
  Antragsberechtigten (Verordnung); die Personen des Abs 2 sind dem Wortlaut nach nicht erfasst. In `LST40014829` passte der Verweis (Abs 1 war der Antrag);
  offenbar beim Tausch der Absätze nicht nachgezogen. Das Modell fragt nicht nach der Person und sagt `some true`. Vorschlag: unter „Lesarten“ die Lesart
  (Abs 1 meint die Personen des heutigen Abs 2) mit Gegenlesart nennen oder Eingabe „meldepflichtig“; Kandidat für `site/fehler/` (Issue nur durch den Eigentümer).

## K3: Abgrenzung
- **K3-1** `Anwaltschaft.fuehrtGeschaefte`: Dass die Regel auch vor dem 31. 12. 2013 Bestellte erfasst (`bestellt ⟨2012, …⟩`), steht nirgends als Lesart
  (§ 50 regelt dazu nichts). Die frühere Erledigung zu K3-1 nennt das als erledigt. Vorschlag: ein Punkt unter „Lesarten“.
- **K3-2** `Adoption.privatDarf`: § 36 Abs 1 Satz 2 nennt Beratung, Vorbereitung und Begleitung „von AdoptivwerberInnen“. Beratung und Begleitung leiblicher
  Eltern (§ 37 Z 1) sind dort nicht genannt, `.beratung` sagt trotzdem `some true`. Vorschlag: Docstring von `Taetigkeit`/`privatDarf` und Lesart auf
  Adoptivwerber einschränken (dann ist für leibliche Eltern nichts ausgesagt).

## K4: Prosa
- **K4-1** `Einrichtungen`, Rechtsprechung: „keine Entscheidung zu §§ 9 oder 32“ ist für § 9 falsch. Ra 2020/11/0227 L02 und L03 führen `KJHG Stmk 2013 §9`
  (L03: keine bescheidmäßige Eignungsfeststellung als Fachpersonal; L02: beschäftigtes Fachpersonal wird nicht nach § 7 Abs 2 bewilligt).
  Vorschlag: beide anführen, nur „keine Entscheidung zu § 32“ stehen lassen.
- **K4-2** `Erziehungshilfen`, Rechtsprechung: „keine weitere Entscheidung zu §§ 24 bis 30“; VwGH Ra 2024/11/0149 L04 führt § 28 Abs 2 (Anknüpfung des § 31).
  Vorschlag: nennen (§ 28 Abs 2 ist nicht modelliert).
- **K4-3** `Zustaendigkeit`, `Adoption`, `Anwaltschaft`: Die Köpfe nennen nur die Suche nach der Norm `StKJHG`, unter der das RIS VwGH und LVwG nicht führt.
  Die Trefferlisten zu `KJHG Stmk 2013` (VwGH, LVwG) zeigen in den Rechtssätzen nichts zu §§ 4, 6, 36 bis 40; diese Suche in die Köpfe setzen.
- **K4-4** `Kostentragung`: Ra 2017/11/0257 (15. 12. 2017) erging zur Fassung des § 43 vor dem 19. 12. 2017 (`LST40014829`); dazuschreiben.
  `Erziehungshilfen`: „ohne Zustimmung ist das Gericht anzurufen“ steht nach dem Zitat des LVwG-Rechtssatzes, folgt aber aus § 30 Abs 1, nicht aus ihm.
- **K4-5** `Einrichtungen`, „Nicht modelliert“: „§ 8 (fachliche Ausrichtung, Pilotprojekte)“; § 8 hat keine Pilotprojekte (das ist § 50 Abs 6).
  Vorschlag: „Standards, Verordnung, Verträge über weitere Erziehungshilfen“. Im Prüfblatt ebenso.
- **K4-6** `Erziehungshilfen`: `Grundlage.sofortAntragOffen` heißt im Docstring „bei Einverständnis“, gilt aber auch ohne Zustimmung bei nicht gekündigter
  Vereinbarung. `stkjhg_ohne_zustimmung_nie_vereinbarung` beweist die im Docstring genannte Sichtbarkeit als `kuendigungFehlt` nicht (und bei Gefahr gilt sie
  nicht); `stkjhg_keine_hilfe_ohne_hilfeplan` setzt auch „keine Alt-Hilfe“ voraus. Vorschlag: die drei Docstrings entsprechend fassen.

## Geprüft ohne Fund
- Frühere Fassungen der §§ 7, 25, 39, 42: Die Angaben in den Köpfen stimmen mit den gespeicherten Texten überein.
- `bewilligungMoeglich` und die Wiedergaben von Ra 2020/11/0227 L01, 2001/11/0158 X02, 2011/11/0005 X02 und LVwG 40.14-2407/2025 decken sich mit den Quellen.
- Prüfblatt „no effect“: §§ 46, 47 und 41 nachgelesen, richtig eingeordnet; § 8 ebenso ohne Wirkung (nur die Beschreibung, K4-5).

## Erledigung

| Fund | Was geschah |
|---|---|
| K2: Höchstgrenze § 43 Abs 3 | `zuschussHoechstens` gilt ab 31. 12. 2013; Beispiele an beiden Seiten; Kopf berichtigt (Stammfassung gelesen). |
| K2: Einzelperson und § 7 Abs 8 | `absehenMoeglich` gibt für eine Einzelperson, die Kinder betreut und anders bewilligt ist, `offen`. |
| K2: Zuständigkeit nach Verständigung | `zustaendig` gibt bei Hauptwohnsitz außerhalb und gewöhnlichem Aufenthalt in der Steiermark `none`. |
| K2: § 43 Abs 5 Verweis | `rueckerstattung` hat die Eingabe `antragNachAbs3`; für Abs 2 `none`; Lesart und Gegenlesart im Kopf. |
| K3: vor 2014 Bestellte | Als Lesart in `Anwaltschaft` eingetragen. |
| K3: Beratung durch Private | Docstring und Lesart auf Adoptivwerber eingeschränkt. |
| K4 (6 Funde) | Köpfe und Docstrings berichtigt: Rechtssätze zu § 9 und § 28 Abs 2 angeführt, Suche unter `KJHG Stmk 2013` genannt, Fassungshinweis zu Ra 2017/11/0257, § 30 Abs 1 als Quelle, § 8 ohne Pilotprojekte. |

## Nachtrag: Schlussdurchsicht

Vier weitere Punkte, alle erledigt; kein weiterer Review danach.

| Fund | Was geschah |
|---|---|
| K2: § 43 Abs 5 in der Fassung bis 18. 12. 2017 | Der Verweis auf Abs 1 erfasste damals alle Antragsteller; `rueckerstattung` gibt für diese Zeit auch ohne Antrag nach Abs 3 `some true`. Beispiele an beiden Seiten des 19. 12. 2017. |
| K3: `art` bei gefährdetem, aber als gewährleistet oder offen eingegebenem Kindeswohl | Für § 27 genügt jetzt auch die festgestellte Gefährdung. |
| K4: Widerruf vor Mängelauftrag | VwGH 2001/11/0158, Rechtssatz 1, als Analogie angeführt. |
| K4: ‚Nicht modelliert‘ | § 7 Abs 2 Satz 3 und Abs 3 Satz 2, § 25 Abs 4, § 32 Abs 1 und 2 ergänzt. |
