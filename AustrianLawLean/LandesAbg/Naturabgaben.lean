import AustrianLawLean.LandesAbg.Wohnsitzabgaben

/-!
# Naturschutz- und Landschaftsabgaben der Länder (Landesrecht, Sätze nach Menge)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit
`ris.py gesetz ... --land ... --datum 2026-12-07`; die Kundmachungen im Landesgesetzblatt über die Landesgesetzblatt-Suche des RIS). Die Fassung ab
1. Jänner 2027 (Abruf mit `--datum 2027-01-01`) ist bei allen gelesenen Gesetzen gleich (gleiche Dokumente, gleiche Inkrafttretensdaten);
**Änderungen der Beträge liegen in Kundmachungen und Verordnungen**: Niederösterreich ab 1. 1. 2027 (Verordnung LGBl. Nr. 62/2026, im konsolidierten
Landesrecht des RIS noch nicht eingearbeitet), Oberösterreich ab 1. 1. 2027 (Kundmachung LGBl. Nr. 54/2026),
Tirol ab 1. 1. 2027 (Verordnung LGBl. Nr. 106/2026, kundgemacht am 22. 12. 2026, gelesen in der Landesgesetzblatt-Suche des RIS am 24. 12. 2026;
die Verordnung für 2026, LGBl. Nr. 84/2025, tritt mit Ablauf des 31. 12. 2026 außer Kraft).

Alle sieben Abgaben sind **ausschließliche oder gemeinschaftliche Landesabgaben** (Abgabenerfindungsrecht der Länder, § 8 Abs 3 F-VG 1948); die Länder setzen die Sätze selbst.
Das Modell führt je Land den **Grundbetrag** (Wortlaut des Gesetzes) und den **geltenden Wert** (Verordnung oder Kundmachung) getrennt und rechnet aus einer Menge den Betrag.

| Land | Abgabe und Gesetz | Menge | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|---|
| Burgenland | Landschaftsschutzabgabe, Bgld. Naturschutz- und Landschaftspflegegesetz (NG 1990) §§ 75a bis 75c; Verordnung LGBl. Nr. 100/2022 (i. d. F. LGBl. Nr. 8/2025) | je m³ verwerteten Materials | `LBG40023016`, `LBG40023017`, `LBG40023018`, `LBG40027629` |
| Kärnten | Naturschutzabgabe, K-NSG 2002 §§ 50a bis 50d; Verordnung LGBl. Nr. 74/2025 | je Tonne (Gewässer, Torf, sonstige Bodenschätze) | `LKT40011207`, `LKT40011629`, `LKT40011208`, `LKT40011630` |
| Niederösterreich | Landschaftsabgabe, NÖ Landschaftsabgabegesetz 2007 §§ 1 bis 6; Landschaftsabgabeverordnung 2024; Verordnung LGBl. Nr. 62/2026 (ab 1. 1. 2027) | je Tonne gewonnenen Materials | `LNO40004058`, `LNO40004060`, `LNO40004061`, `LNO40004062`, `LNO40004063`, `LNO40070470` |
| Oberösterreich | Landschaftsabgabe, Oö. Landschaftsabgabegesetz §§ 1 bis 6; Kundmachungen LGBl. Nr. 36/2025 und 54/2026 | je Tonne gewonnenen und verwerteten Rohstoffs | `LOO40024441`, `LOO40018275`, `LOO40018276`, `LOO40024442`, `LOO40018278` |
| Salzburg | Naturschutzabgabe, Sbg. Naturschutzgesetz 1999 §§ 59 und 60; Verordnung LGBl. Nr. 86/2024 | je Tonne (Lockergestein, Festgestein), je m³ Torf | `LSB40023990`, `LSB40028669`, `LSB40028672` |
| Tirol | Naturschutzabgabe, Tiroler Naturschutzgesetz 2005 §§ 19 und 20; Verordnungen LGBl. Nr. 84/2025 und 106/2026 | je m³ (Abbau), je Meter Trasse, je m² u. a. | `LTI40053222`, `LTI40053223`, `LTI40053568`, `LTI40056582` |
| Vorarlberg | Naturschutzabgabe, Gesetz über Naturschutz und Landschaftsentwicklung §§ 12 bis 14 | je Tonne (Steine, Sand, Kies, Schutt) | `LVB40006403`, `LVB40038792`, `LVB40006428` |
| Steiermark, Wien | **nicht gefunden** (siehe Befunde) | – | – |

## Gegenstand, Schuldner und Befreiung je Land

| Land | Gegenstand | Schuldner | Befreiung, Bagatellgrenze | Ertragsverwendung |
|---|---|---|---|---|
| Burgenland (§§ 75a bis 75c) | Abbau oder Entnahme von Kies, Sand, Schotter, Stein, Lehm und Torf aus Anlagen zur Gewinnung | der oder die Bergbauberechtigte nach dem MinroG, bei Torf der Inhaber der Anlage (Abs 1) | im gelesenen Wortlaut keine | 60 % Land, 40 % Gemeinde des Abbaus (§ 75a Abs 2) |
| Kärnten (§§ 50a, 50b, 50d) | Gewinnung von Bodenschätzen aus bewilligungspflichtiger Anlage und von mineralischen Rohstoffen nach dem MinroG, auch Entnahme aus Gewässern | wer die Maßnahme durchführt (§ 50b Abs 1) | entfällt, wenn die Entnahme als Maßnahme nach § 3 lit a erforderlich ist oder dem Hochwasserschutz dient und gefördert wird; Überweisung nur bei Jahressumme über 20 Euro (§ 50d Abs 2) | Landesregierung zweckgewidmet, mindestens 20 v. H. an Gemeinden auf Ansuchen (§ 50a Abs 4 und 5) |
| Niederösterreich (§§ 3 bis 5) | obertägiges Gewinnen mineralischer Rohstoffe | Betreiber der Gewinnungsstätte | Schuld im Kalendervierteljahr unter 30 Euro (§ 5); ausgenommen Abraum, bundeseigene Rohstoffe, Kohle, Seitenentnahmen (§ 3 Abs 2) | 10 % Gemeinde der Gewinnungsstätte, Rest Landschaftsfonds (§ 1) |
| Oberösterreich (§§ 1, 3, 4) | obertägiges Gewinnen mineralischer Rohstoffe | Betreiber der Gewinnungsstätte | Schuld im Kalenderjahr unter 120 Euro (§ 4); weitere Ausnahmen wie NÖ, dazu Gefahrenabwehr (§ 1 Abs 2) | 20 % Gemeinde (§ 1 Abs 3) |
| Salzburg (§§ 59, 60) | Gewinnung von Bodenschätzen, wenn nach dem Gesetz eine Bewilligung erforderlich ist oder wäre | im gelesenen Wortlaut nicht ausdrücklich bestimmt (§ 59 Abs 2 und 4: „Abgabepflichtige“) | keine Pflicht bei Jahressumme bis 36 Euro (§ 59 Abs 2) | Naturschutzfonds, davon mindestens 50 % für Vorhaben der Gemeinden (§ 60) |
| Tirol (§§ 19, 20) | Vorhaben mit naturschutzrechtlicher oder UVP-Bewilligung: maschineller Abbau, Seilbahnen, Sportanlagen, Schneeanlagen, Wasserkraft | Inhaber der Bewilligung (§ 19 Abs 3) | Vorhaben von Körperschaften öffentlichen Rechts im Wirkungsbereich, ausgenommen erwerbswirtschaftliche Unternehmen (§ 19 Abs 1) | Tiroler Naturschutzfonds (§ 20) |
| Vorarlberg (§§ 12 bis 14) | Abbau von Steinen, Sand, Kies und Schuttmaterial in einer Bodenabbauanlage oder Entnahme aus Gewässern | wer abbaut oder entnimmt (§ 13 Abs 1) | entfällt bei Abbau zur Abwendung einer unmittelbar drohenden Gefahr (§ 13 Abs 3) | 35 v. H. Gemeinde, Rest Naturschutzfonds (§ 12 Abs 2) |

Zitate (Wortlaut RIS):
* **Burgenland, § 75c Abs 1 (`LBG40023018`):** „Abgabenpflichtige oder Abgabenpflichtiger ist die oder der Bergbauberechtigte im Sinne des § 1 Z 20 Mineralrohstoffgesetz“; Neufestsetzung (`LBG40027629`): „Die Höhe der Landschaftsschutzabgabe beträgt 0,52 Euro“.
* **Kärnten, § 50c Abs 1 (`LKT40011208`):** „Die Naturschutzabgabe beträgt: 1. 11 Cent/Tonne des aus Gewässern entnommenen Materials, 2. 40 Cent/Tonne abgebauten Torfes und 3. 21 Cent/Tonne sonstiger abgebauter Bodenschätze.“
* **Kärnten, Verordnung LGBl. Nr. 74/2025 (Landesgesetzblatt-Suche, `LGBLA_KA_20251210_74`):** „1. 15 Cent/Tonne des aus Gewässern entnommenen Materials, 2. 54 Cent/Tonne abgebauten Torfes und 3. 29 Cent/Tonne sonstiger abgebauter Bodenschätze“, in Kraft ab 1. Jänner 2026.
* **Niederösterreich, § 6 Abs 3 (`LNO40004063`):** „Die Landesregierung hat durch Verordnung die Hebesätze entsprechend den Änderungen der Verbraucherpreise (Verbraucherpreisindex) zu Beginn eines Jahres neu festzusetzen, wenn die Änderung der Verbraucherpreise bis Juli des Vorjahres seit der letzten Festsetzung mehr als 5 % beträgt.“
* **Oberösterreich, § 5 Abs 1 (`LOO40024442`):** „Die Höhe der Landschaftsabgabe beträgt 15,95 Cent pro Tonne gewonnenen und verwerteten mineralischen Rohstoffs.“
* **Salzburg, § 59 Abs 2 (`LSB40023990`):** „Die Abgabepflicht besteht nicht, wenn die jeweilige Abgabensumme eines Jahres den Betrag von 36 € nicht übersteigt.“
* **Tirol, § 19 Abs 1 (`LTI40053222`):** „Für die Inanspruchnahme der Natur durch Vorhaben nach Abs. 3, für die eine naturschutzrechtliche Bewilligung oder eine Bewilligung nach dem Umweltverträglichkeitsprüfungsgesetz 2000 erteilt wurde, ist eine Naturschutzabgabe zu entrichten.“
* **Vorarlberg, § 13 Abs 1 und 4 (`LVB40038792`):** „Zur Entrichtung der Naturschutzabgabe ist verpflichtet, wer Steine, Sand, Kies sowie Schuttmaterial aller Art in einer Bodenabbauanlage (§ 33 Abs. 1 lit. k) abbaut oder aus Gewässern entnimmt.“ und „Die Landesregierung hat den jeweils geltenden Abgabensatz zu Beginn eines Jahres im Amtsblatt für das Land Vorarlberg zu verlautbaren.“

## Rechtsprechung

* VwGH 19. 4. 2023, Ra 2023/13/0005 (Tirol, Tiroler Naturschutzgesetz 2005 § 19 Abs 1): Rechtssatz: Der Abgabentatbestand stellt nur darauf ab, ob eine (bestimmte)
  naturschutzrechtliche Bewilligung rechtskräftig erteilt wurde; die Abgabenbehörde ist bei der Vorschreibung an den Bewilligungsbescheid und an die dort festgesetzte Abbaumenge gebunden
  (so auch VwGH 25. 9. 2012, 2011/17/0259). Im Modell: Die Tiroler Menge ist die **bewilligte** Menge (Eingabe), nicht die tatsächlich abgebaute.
* VwGH 29. 4. 2002, 2001/17/0146 (Vorarlberg, Gesetz über Naturschutz und Landschaftsentwicklung § 13, Fassung 1997): Rechtssatz: Die Naturschutzabgabe stellt keine Verbrauchsteuer dar.
* Rechtsprechung mit Zahlen zu den Sätzen liegt nicht vor; der Rechtssatz zur Bindung an die Abbaumenge liefert die Rechenregel für Tirol (Menge aus dem Bescheid). Der **Fall** (`Faelle.Landesabgaben1`) ist erfunden und kein Praxisfall.

## Befunde

* **Burgenland: 0,43 Euro im Gesetz, 0,52 Euro nach der Verordnung.** Der Satz ist je m³ des verwerteten Materials (nicht je Tonne). Grundbetrag und geltender Wert:
  `bgld_grund_und_geltend`. Das bestehende Verzeichnis nannte nur den geltenden Wert.
* **Niederösterreich: Hebesätze 0,246 und 0,067 Euro nach der Landschaftsabgabeverordnung 2024 (bis 31. 12. 2026), ab 1. 1. 2027 0,262 und 0,071 Euro; im Gesetz stehen 0,18 und 0,05 Euro.** Das Gesetz nennt 0,18 und 0,05 Euro (§ 6 Abs 2); das
  bisherige Verzeichnis führte sie als geltenden Satz. Die Verordnung (gilt für ab 1. 1. 2024 gewonnene Rohstoffe, § 2) hebt sie an; die Verordnung LGBl. Nr. 62/2026 (Artikel 4, Landesgesetzblatt vom 4. 12. 2026) ersetzt „0,246“ durch „0,262“
  und „0,067“ durch „0,071“ ab 1. 1. 2027 (`noe_geltend_hoeher`). Das konsolidierte Landesrecht des RIS zeigt am 1. 1. 2027 noch 0,246 und 0,067; maßgeblich ist die Kundmachung. Z 1 und Z 2 haben denselben Satz, Z 3 und Z 4 ebenfalls.
* **Oberösterreich: drei Werte.** Gesetz 15,95 Cent je Tonne, geltend 2026 nach Kundmachung LGBl. Nr. 36/2025 (so die RIS-Anmerkung zu § 5) 20,74 Cent, ab 1. 1. 2027 nach Kundmachung LGBl. Nr. 54/2026 21,46 Cent
  (`ooe_drei_werte`). Die RIS-Anmerkung zu § 5 nennt den Wert 2027 noch nicht.
* **Salzburg: 14,6 Cent im Gesetz, 23,40 Cent nach der Verordnung LGBl. Nr. 86/2024.** Torf je m³: 29,1 und 46,80 Cent. Die Verordnung nennt keine Befristung.
* **Tirol: Grundbetrag 27,50 Cent je m³, 2026 geltend 29 Cent (Verordnung LGBl. Nr. 84/2025),** 2027 30 Cent (Verordnung LGBl. Nr. 106/2026, `tirol_drei_jahre`). Sportanlagen: 1,10 Euro je m², höchstens 44.000 Euro im Gesetz, 2026 1,17 Euro und 46.815,56 Euro, 2027 1,21 Euro und 48.313,66 Euro.
  Wie sich die Beträge nach § 19 Abs 5a fortschreiben, steht in `AustrianLawLean.LandesAbg.NaturabgabenIndex`.
* **Vorarlberg: nur die Beträge des Gesetzes,** die sich jährlich mit dem Baukostenindex ändern (§ 13 Abs 4) und im Amtsblatt für das Land Vorarlberg verlautbart werden. Der Gesetzestext nennt zudem „Steine“ mit der Hälfte des Satzes für Sand, Kies und Schutt (§ 13 Abs 4 zweiter Satz).
  Der verlautbarte Wert steht nicht im RIS-Landesrecht: Das Modell antwortet `geltenderWertNichtGelesen`.
* **Kärnten: Gesetzesbeträge 11, 40 und 21 Cent je Tonne, geltend seit 1. 1. 2026 15, 54 und 29 Cent.** § 50c Abs 2 verlangt eine Neufestsetzung durch Verordnung, wenn der VPI seit der letzten Festsetzung um mindestens 10 v. H. gestiegen ist;
  die Verordnung LGBl. Nr. 74/2025 (10. 12. 2025) setzt 15, 54 und 29 Cent fest (davor LGBl. Nr. 98/2022: 14, 49 und 26 Cent). Sie ist nicht befristet; eine Verordnung für 2027 ist nicht kundgemacht, das Modell rechnet für 2027 mit dem Wert 2026 (`ktn_grundbetrag_und_geltend`).
  Die Verordnung steht nur in der Landesgesetzblatt-Suche des RIS, nicht im konsolidierten Landesrecht.
* **Steiermark und Wien: nicht gefunden.** Suche nach „Naturschutzabgabe“, „Landschaftsabgabe“, „Landschaftsschutzabgabe“ und „Bodenschätze“ im Landesrecht und nach „Naturschutzabgabe“ in der Landesgesetzblatt-Suche: kein Treffer
  außer dem Geodateninfrastrukturgesetz. **Nicht gefunden, nicht „gibt es nicht“** (`Satz.nichtGefunden`).
* **Bagatellgrenzen sind verschieden gebaut:** Niederösterreich befreit bei einer Schuld unter 30 Euro im Kalendervierteljahr, Oberösterreich unter 120 Euro im Kalenderjahr, Salzburg bis einschließlich 36 Euro im Jahr, Kärnten nimmt nur
  die Überweisungspflicht bei 20 Euro und darunter aus (die Abgabe bleibt geschuldet, `kaernten_bagatelle`).

**Annahmen:** (1) Sätze in Hundertstel Cent je Mengeneinheit (0,246 Euro = 2460), Beträge in Cent. (2) Der Betrag ist Menge mal Satz, auf ganze Cent **abgerundet**
(der Wortlaut regelt die Rundung des Betrags nicht; der Satz selbst wird in Kärnten, Oberösterreich und Tirol gerundet). (3) `Stoff`: `lockergestein` (Kies, Sand, Schotter, Lehm), `festgestein` (Steine, Kalkstein),
`kalkZement` (NÖ Z 3), `bergfrei` (NÖ Z 4), `torf`, `gewaesser` (Kärnten: Entnahme aus Gewässern), `schutt` (Vorarlberg). Wo der Wortlaut den Stoff nicht nennt, antwortet das Modell `nichtGeregelt`.
(4) Salzburg: `kalkZement` und `bergfrei` zählen zu den Festgesteinen (die Fußnote der Verordnung nennt Kalksteine, Tone, Quarzite, Erze und mineralische Erden dort). (5) Tirol: `lockergestein`, `festgestein`, `kalkZement`, `bergfrei` und `schutt` zählen
zum „maschinellen Abbau von mineralischen Rohstoffen“ (Lesart); die Menge ist die bewilligte (VwGH Ra 2023/13/0005); maßgeblich ist der Satz des Jahres, in dem der Abgabenanspruch mit der Rechtskraft der Bewilligung entsteht (§ 19 Abs 4; Lesart, der Wortlaut sagt nicht, welches Jahr für welchen Anspruch gilt). (6) Die Bagatellgrenze (`faelltAn`) bezieht sich auf die Schuld im Bezugszeitraum des Landes (Vierteljahr, Jahr).
(7) Der Gemeindeanteil (`gemeindeAnteil`) gilt für den Ertrag der Abgabe; Kärnten (mindestens 20 v. H. auf Ansuchen) und Salzburg (vom Ertrag der Abgabe jedenfalls 50 % zweckgebunden für Förderungsvorhaben der Gemeinden, über den Naturschutzfonds, § 60 Abs 4) sind kein fester Anteil und daher `none`.

## Nicht modelliert

* Anzeige-, Aufzeichnungs- und Erklärungspflichten, Fälligkeiten und Strafen, die Aufteilung auf Gewinnungsstätten und Gemeinden, Teilbeträge (Tirol § 19 Abs 7), nachträgliche Vorschreibung (Tirol Abs 6).
* Die Abgrenzung von Abraum, Seitenentnahmen und bundeseigenen Rohstoffen (NÖ § 3 Abs 2, OÖ § 1 Abs 2), das Bergbaurecht des Bundes (MinroG).
* Die Indexanpassungen, soweit sie nicht in der Verordnung oder Kundmachung als Betrag stehen (Kärnten, Burgenland § 75c Abs 5, Niederösterreich § 6 Abs 3, Salzburg § 59 Abs 3). Die Rechenregeln von Tirol und Vorarlberg stehen in
  `AustrianLawLean.LandesAbg.NaturabgabenIndex` (ohne die Indexwerte selbst).
* Die Höchstgrenze für Sportanlagen in Tirol gilt nur in `tirolVorhaben`; weitere Vorhaben (Wasserkraft nach UVP) nur als Satz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Naturschutz- und Landschaftsabgaben (Abbau von Bodenmaterial) von Burgenland, Kärnten, Niederösterreich, Oberösterreich, Salzburg, Tirol und Vorarlberg: Satz je Menge in Hundertstel Cent, Grundbetrag des Gesetzes und geltender Wert getrennt (NÖ Verordnung 0,246 und 0,067 Euro, ab 2027 0,262 und 0,071 Euro nach LGBl. Nr. 62/2026, Kärntner Verordnung LGBl. Nr. 74/2025, Oö. Kundmachungen 2026 und 2027, Salzburger und Tiroler Verordnungen, Burgenland Neufestsetzung), Bagatellgrenzen, Gemeindeanteile; Tiroler Verordnung 2027 (LGBl. Nr. 106/2026); Vorarlberg verlautbarter Wert nicht gelesen; Steiermark und Wien nicht gefunden; VwGH Ra 2023/13/0005, 2011/17/0259, 2001/17/0146 | `bgld_grund_und_geltend`, `noe_geltend_hoeher`, `ooe_drei_werte`, `sbg_grund_und_geltend`, `tirol_drei_jahre`, `tirol_vorhaben_2026`, `vbg_steine_halb`, `ktn_grundbetrag_und_geltend`, `stmk_wien_nicht_gefunden`, `bagatellgrenzen`, `kaernten_bagatelle`, `gemeindeanteile`, `betrag_ausgewiesen`

namespace AustrianLawLean.LandesAbg.Naturabgaben

open Wohnsitzabgaben (Land Fassung Stufe)

/-- Der abgebaute Stoff (Zuordnung zu den Sätzen der Länder, siehe Annahme 3). -/
inductive Stoff where
  /-- Kies, Sand, Schotter, Lehm. -/
  | lockergestein
  /-- Steine, Kalkstein, sonstiges Festgestein. -/
  | festgestein
  /-- Torf. -/
  | torf
  /-- NÖ Z 3: Kalkstein mit mindestens 95 % CaCO3 für Zement-, Kalk- oder Putzerzeugung. -/
  | kalkZement
  /-- NÖ Z 4: andere bergfreie mineralische Rohstoffe und Quarzit. -/
  | bergfrei
  /-- Kärnten: Material, das aus Gewässern entnommen wird. -/
  | gewaesser
  /-- Vorarlberg: Schuttmaterial. -/
  | schutt
  deriving DecidableEq, Repr

/-- Der Satz je Mengeneinheit in Hundertstel Cent (ein Hundertstel Cent ist ein Zehntausendstel Euro). -/
inductive Satz where
  /-- Der Satz in Hundertstel Cent. -/
  | satz (hundertstelCent : Nat)
  /-- Der geltende Wert steht nicht im gelesenen Landesrecht. -/
  | geltenderWertNichtGelesen
  /-- Der Wortlaut des Landesgesetzes nennt den Stoff nicht. -/
  | nichtGeregelt
  /-- Kein Landesgesetz gefunden: **nicht gefunden, nicht „gibt es nicht“**. -/
  | nichtGefunden
  deriving DecidableEq, Repr

/-- Der Satz nach Land, Fassung, Stufe (Grundbetrag oder geltender Wert) und Stoff. `ab2027` heißt: am 1. Jänner 2027 bekannter Stand. Die Tiroler
    Verordnung dafür tritt mit Ablauf des 31. 12. 2027 außer Kraft; nach Tagen fragt `LandesAbg.NaturabgabenIndex.verlautbart` (ab 2028 `none`). -/
def satz (l : Land) (f : Fassung) (s : Stufe) (st : Stoff) : Satz :=
  match l with
  | .burgenland =>
      match st with
      | .lockergestein | .festgestein | .torf =>
          match s with
          | .grundbetrag => .satz 4300
          | .geltend => .satz 5200
      | _ => .nichtGeregelt
  | .kaernten =>
      match st with
      | .schutt => .nichtGeregelt
      | .gewaesser =>
          match s with
          | .grundbetrag => .satz 1100
          | .geltend => .satz 1500
      | .torf =>
          match s with
          | .grundbetrag => .satz 4000
          | .geltend => .satz 5400
      | _ =>
          match s with
          | .grundbetrag => .satz 2100
          | .geltend => .satz 2900
  | .niederoesterreich =>
      match st with
      | .lockergestein | .festgestein =>
          match s, f with
          | .grundbetrag, _ => .satz 1800
          | .geltend, .stichtag2026 => .satz 2460
          | .geltend, .ab2027 => .satz 2620
      | .kalkZement | .bergfrei =>
          match s, f with
          | .grundbetrag, _ => .satz 500
          | .geltend, .stichtag2026 => .satz 670
          | .geltend, .ab2027 => .satz 710
      | _ => .nichtGeregelt
  | .oberoesterreich =>
      match st with
      | .torf | .gewaesser | .schutt => .nichtGeregelt
      | _ =>
          match s, f with
          | .grundbetrag, _ => .satz 1595
          | .geltend, .stichtag2026 => .satz 2074
          | .geltend, .ab2027 => .satz 2146
  | .salzburg =>
      match st with
      | .gewaesser | .schutt => .nichtGeregelt
      | .torf =>
          match s with
          | .grundbetrag => .satz 2910
          | .geltend => .satz 4680
      | _ =>
          match s with
          | .grundbetrag => .satz 1460
          | .geltend => .satz 2340
  | .vorarlberg =>
      match s with
      | .geltend => .geltenderWertNichtGelesen
      | .grundbetrag =>
          match st with
          | .festgestein => .satz 2070
          | .lockergestein | .schutt => .satz 4140
          | _ => .nichtGeregelt
  | .tirol =>
      match st with
      | .lockergestein | .festgestein | .kalkZement | .bergfrei | .schutt =>
          match s, f with
          | .grundbetrag, _ => .satz 2750
          | .geltend, .stichtag2026 => .satz 2900
          | .geltend, .ab2027 => .satz 3000
      | _ => .nichtGeregelt
  | .steiermark | .wien => .nichtGefunden

/-- Der Betrag in Cent oder der Grund, warum keiner genannt wird. -/
inductive Betrag where
  /-- Der Betrag in Cent. -/
  | cent (c : Nat)
  /-- Der geltende Wert steht nicht im gelesenen Landesrecht. -/
  | geltenderWertNichtGelesen
  /-- Der Wortlaut nennt den Stoff nicht. -/
  | nichtGeregelt
  /-- Kein Landesgesetz gefunden. -/
  | nichtGefunden
  deriving DecidableEq, Repr

/-- Der Betrag für `menge` Mengeneinheiten (Tonnen, in Burgenland und Tirol m³, bei Torf in Salzburg m³):
    Menge mal Satz, auf ganze Cent abgerundet. -/
def betrag (l : Land) (f : Fassung) (s : Stufe) (st : Stoff) (menge : Nat) : Betrag :=
  match satz l f s st with
  | .satz h => .cent (menge * h / 100)
  | .geltenderWertNichtGelesen => .geltenderWertNichtGelesen
  | .nichtGeregelt => .nichtGeregelt
  | .nichtGefunden => .nichtGefunden

/-- Fällt die Abgabe an? `summe` ist die Abgabenschuld in Cent im Bezugszeitraum des Landes (Niederösterreich: Kalendervierteljahr,
    sonst Kalenderjahr). Niederösterreich und Oberösterreich befreien bei einer Schuld **unter** 30 bzw. 120 Euro, Salzburg kennt keine
    Pflicht bei einer Jahressumme **bis** 36 Euro; sonst `true`. Kärnten: siehe `ueberweisungPflicht`. -/
def faelltAn (l : Land) (summe : Nat) : Bool :=
  match l with
  | .niederoesterreich => decide (3000 ≤ summe)
  | .oberoesterreich => decide (12000 ≤ summe)
  | .salzburg => decide (3600 < summe)
  | _ => true

/-- Muss überwiesen werden? Kärnten: nicht, wenn die Jahressumme 20 Euro nicht übersteigt (§ 50d Abs 2; die Abgabe bleibt geschuldet);
    sonst wie `faelltAn`. -/
def ueberweisungPflicht (l : Land) (summe : Nat) : Bool :=
  match l with
  | .kaernten => decide (2000 < summe)
  | _ => faelltAn l summe

/-- Der feste Anteil der Gemeinde in Prozent des Ertrags, soweit das Gesetz einen nennt. -/
def gemeindeAnteil (l : Land) : Option Nat :=
  match l with
  | .burgenland => some 40
  | .niederoesterreich => some 10
  | .oberoesterreich => some 20
  | .vorarlberg => some 35
  | _ => none

/-- Der Gemeindeanteil in Cent am Ertrag `ertrag` (abgerundet). -/
def anteilGemeinde (l : Land) (ertrag : Nat) : Option Nat :=
  (gemeindeAnteil l).map (fun p => ertrag * p / 100)

/-- Die Vorhaben der Tiroler Naturschutzabgabe außer dem Abbau (§ 19 Abs 3 lit b bis e). -/
inductive Vorhaben where
  /-- Seilbahn: je Meter Trasse. -/
  | seilbahn
  /-- Sportanlage: je m², mit Höchstbetrag. -/
  | sportanlage
  /-- Schneeanlage: je tausend m³ jährlicher Wasserentnahme. -/
  | schnee
  /-- Stromerzeugung: je Sekundenliter Ausbauwassermenge. -/
  | strom
  deriving DecidableEq, Repr

/-- Die Tiroler Abgabe für ein Vorhaben in Cent (`menge` in Metern, m², tausend m³ bzw. Sekundenlitern). `ab2027`: Verordnung LGBl. Nr. 106/2026, die mit Ablauf des 31. 12. 2027 außer Kraft tritt. -/
def tirolVorhaben (f : Fassung) (s : Stufe) (v : Vorhaben) (menge : Nat) : Betrag :=
  match s, f with
  | .grundbetrag, _ =>
      match v with
      | .seilbahn => .cent (menge * 220)
      | .sportanlage => .cent (min (menge * 110) 4400000)
      | .schnee => .cent (menge * 3300)
      | .strom => .cent (menge * 110)
  | .geltend, .stichtag2026 =>
      match v with
      | .seilbahn => .cent (menge * 234)
      | .sportanlage => .cent (min (menge * 117) 4681556)
      | .schnee => .cent (menge * 3511)
      | .strom => .cent (menge * 117)
  | .geltend, .ab2027 =>
      match v with
      | .seilbahn => .cent (menge * 241)
      | .sportanlage => .cent (min (menge * 121) 4831366)
      | .schnee => .cent (menge * 3623)
      | .strom => .cent (menge * 121)

/-- Burgenland: 1000 m³ verwertetes Material: Grundbetrag 430 Euro, geltend 520 Euro. -/
theorem bgld_grund_und_geltend :
    betrag .burgenland .stichtag2026 .grundbetrag .lockergestein 1000 = .cent 43000 ∧
    betrag .burgenland .stichtag2026 .geltend .lockergestein 1000 = .cent 52000 ∧
    betrag .burgenland .ab2027 .geltend .torf 1000 = .cent 52000 := by decide

/-- Niederösterreich: 1000 t Kies: Gesetz 180 Euro, Verordnung 2024 246 Euro, ab 2027 (LGBl. Nr. 62/2026) 262 Euro; 1000 t Kalkstein für Zement (Z 3) 50 Euro nach dem Gesetz (0,05 je Tonne),
    67 Euro nach der Verordnung (0,067 je Tonne), ab 2027 71 Euro (0,071). -/
theorem noe_geltend_hoeher :
    betrag .niederoesterreich .stichtag2026 .grundbetrag .lockergestein 1000 = .cent 18000 ∧
    betrag .niederoesterreich .stichtag2026 .geltend .lockergestein 1000 = .cent 24600 ∧
    betrag .niederoesterreich .stichtag2026 .grundbetrag .kalkZement 1000 = .cent 5000 ∧
    betrag .niederoesterreich .stichtag2026 .geltend .kalkZement 1000 = .cent 6700 ∧
    betrag .niederoesterreich .stichtag2026 .geltend .festgestein 1000 = betrag .niederoesterreich .stichtag2026 .geltend .lockergestein 1000 ∧
    betrag .niederoesterreich .ab2027 .geltend .lockergestein 1000 = .cent 26200 ∧
    betrag .niederoesterreich .ab2027 .geltend .bergfrei 1000 = .cent 7100 ∧
    betrag .niederoesterreich .ab2027 .grundbetrag .lockergestein 1000 = .cent 18000 := by decide

/-- Oberösterreich: 10.000 t: Gesetz 1.595 Euro, 2026 geltend 2.074 Euro, ab 2027 2.146 Euro. -/
theorem ooe_drei_werte :
    betrag .oberoesterreich .stichtag2026 .grundbetrag .lockergestein 10000 = .cent 159500 ∧
    betrag .oberoesterreich .stichtag2026 .geltend .lockergestein 10000 = .cent 207400 ∧
    betrag .oberoesterreich .ab2027 .geltend .lockergestein 10000 = .cent 214600 := by decide

/-- Salzburg: 1000 t Kies: Gesetz 146 Euro, Verordnung 234 Euro; 1000 m³ Torf 291 bzw. 468 Euro. -/
theorem sbg_grund_und_geltend :
    betrag .salzburg .stichtag2026 .grundbetrag .lockergestein 1000 = .cent 14600 ∧
    betrag .salzburg .stichtag2026 .geltend .lockergestein 1000 = .cent 23400 ∧
    betrag .salzburg .stichtag2026 .grundbetrag .torf 1000 = .cent 29100 ∧
    betrag .salzburg .stichtag2026 .geltend .torf 1000 = .cent 46800 := by decide

/-- Tirol: 1000 m³ bewilligte Abbaumenge: Gesetz 275 Euro, 2026 geltend 290 Euro, 2027 300 Euro. -/
theorem tirol_drei_jahre :
    betrag .tirol .stichtag2026 .grundbetrag .lockergestein 1000 = .cent 27500 ∧
    betrag .tirol .stichtag2026 .geltend .lockergestein 1000 = .cent 29000 ∧
    betrag .tirol .ab2027 .geltend .lockergestein 1000 = .cent 30000 := by decide

/-- Tirol: Sportanlage 40.000 m²: 1,17 Euro je m² ergeben 46.800 Euro, unter dem Höchstbetrag von 46.815,56 Euro; 50.000 m² werden auf den Höchstbetrag begrenzt;
    Seilbahn 1000 m: 2.340 Euro. -/
theorem tirol_vorhaben_2026 :
    tirolVorhaben .stichtag2026 .geltend .sportanlage 40000 = .cent 4680000 ∧
    tirolVorhaben .stichtag2026 .geltend .sportanlage 50000 = .cent 4681556 ∧
    tirolVorhaben .stichtag2026 .grundbetrag .sportanlage 50000 = .cent 4400000 ∧
    tirolVorhaben .stichtag2026 .geltend .seilbahn 1000 = .cent 234000 ∧
    tirolVorhaben .ab2027 .geltend .schnee 1 = .cent 3623 := by decide

/-- Vorarlberg: 1000 t Sand: 414 Euro, 1000 t Steine 207 Euro (die Hälfte); der geltende Wert (Baukostenindex, Amtsblatt) ist nicht gelesen. -/
theorem vbg_steine_halb :
    betrag .vorarlberg .stichtag2026 .grundbetrag .lockergestein 1000 = .cent 41400 ∧
    betrag .vorarlberg .stichtag2026 .grundbetrag .festgestein 1000 = .cent 20700 ∧
    2070 * 2 = 4140 ∧
    betrag .vorarlberg .stichtag2026 .geltend .lockergestein 1000 = .geltenderWertNichtGelesen := by decide

/-- Kärnten: 1000 t aus Gewässern 110 Euro, Torf 400 Euro, sonstige Bodenschätze 210 Euro nach dem Gesetz; geltend seit 1. 1. 2026 (Verordnung LGBl. Nr. 74/2025) 150, 540 und 290 Euro;
    für 2027 ist keine Verordnung kundgemacht, es gilt der Wert 2026 weiter. -/
theorem ktn_grundbetrag_und_geltend :
    betrag .kaernten .stichtag2026 .grundbetrag .gewaesser 1000 = .cent 11000 ∧
    betrag .kaernten .stichtag2026 .grundbetrag .torf 1000 = .cent 40000 ∧
    betrag .kaernten .stichtag2026 .grundbetrag .festgestein 1000 = .cent 21000 ∧
    betrag .kaernten .stichtag2026 .geltend .gewaesser 1000 = .cent 15000 ∧
    betrag .kaernten .stichtag2026 .geltend .torf 1000 = .cent 54000 ∧
    betrag .kaernten .stichtag2026 .geltend .festgestein 1000 = .cent 29000 ∧
    betrag .kaernten .ab2027 .geltend .festgestein 1000 = .cent 29000 ∧
    betrag .kaernten .stichtag2026 .geltend .schutt 1000 = .nichtGeregelt := by decide

/-- Steiermark und Wien: kein Landesgesetz gefunden (nicht gefunden, nicht „gibt es nicht“). -/
theorem stmk_wien_nicht_gefunden (f : Fassung) (s : Stufe) (st : Stoff) (m : Nat) :
    betrag .steiermark f s st m = .nichtGefunden ∧ betrag .wien f s st m = .nichtGefunden := by
  simp [betrag, satz]

/-- Bagatellgrenzen: Niederösterreich befreit unter 30 Euro (29,99 Euro befreit, 30 Euro nicht), Oberösterreich unter 120 Euro, Salzburg keine Pflicht bis einschließlich 36 Euro. -/
theorem bagatellgrenzen :
    faelltAn .niederoesterreich 2999 = false ∧ faelltAn .niederoesterreich 3000 = true ∧
    faelltAn .oberoesterreich 11999 = false ∧ faelltAn .oberoesterreich 12000 = true ∧
    faelltAn .salzburg 3600 = false ∧ faelltAn .salzburg 3601 = true ∧ faelltAn .tirol 1 = true := by decide

/-- Kärnten: Bei einer Jahressumme von 20 Euro entfällt nur die Überweisung, die Abgabe bleibt geschuldet. -/
theorem kaernten_bagatelle :
    faelltAn .kaernten 2000 = true ∧ ueberweisungPflicht .kaernten 2000 = false ∧ ueberweisungPflicht .kaernten 2001 = true := by decide

/-- Gemeindeanteile: Burgenland 40 %, Niederösterreich 10 %, Oberösterreich 20 %, Vorarlberg 35 %; bei 1.000 Euro Ertrag 400, 100, 200 und 350 Euro. -/
theorem gemeindeanteile :
    anteilGemeinde .burgenland 100000 = some 40000 ∧ anteilGemeinde .niederoesterreich 100000 = some 10000 ∧
    anteilGemeinde .oberoesterreich 100000 = some 20000 ∧ anteilGemeinde .vorarlberg 100000 = some 35000 ∧
    anteilGemeinde .tirol 100000 = none := by decide

/-- Ausgewiesen (Definitionssatz): Der Betrag ist für jede Menge Menge mal Satz, abgerundet (Burgenland, geltend). -/
theorem betrag_ausgewiesen (m : Nat) :
    betrag .burgenland .stichtag2026 .geltend .lockergestein m = .cent (m * 5200 / 100) := by
  rfl

end AustrianLawLean.LandesAbg.Naturabgaben
