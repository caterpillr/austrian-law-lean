import AustrianLawLean.LandesVergabe.Nachpruefung

/-!
# Steiermärkisches Vergaberechtsschutzgesetz 2018: Fristen der Nachprüfung und Entscheidungsfristen (§§ 6, 11)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20001432, Gesamtfassung vom 23. Dezember 2026 (StVergRG 2018). Dokumentnummern:
§ 6 `LST40022650`, § 11 `LST40022655`, § 17 `LST40022661` (einstweilige Verfügung). Die übrigen Zitate stehen im Modul
`LandesVergabe.Nachpruefung` (Kopf).

**§ 6 Abs 1 StVergRG 2018** (Auszug): „Anträge auf Nachprüfung einer gesondert anfechtbaren Entscheidung sind bei einer Übermittlung
der Entscheidung auf elektronischem Weg sowie bei einer Bekanntmachung der Entscheidung binnen zehn Tagen einzubringen, bei einer
postalischen oder einer anderen geeigneten Übermittlung binnen 15 Tagen.“

**§ 6 Abs 1 Z 4** (Auszug): „… soweit die Entscheidung weder an die Antragstellerin/den Antragsteller übermittelt (Z 1) oder dieser/diesem bereitgestellt (Z 2) wurde und auch keine Bekanntmachung der Entscheidung (Z 3) erfolgte, ab dem Zeitpunkt, in dem die Antragstellerin/der Antragsteller von der gesondert anfechtbaren Entscheidung Kenntnis erlangt hat oder erlangen hätte können.“

**§ 6 Abs 2 StVergRG 2018** (Auszug): Ausschreibungen und die Aufforderung zur Abgabe eines Teilnahmeantrages können bis spätestens
sieben Tage vor Ablauf der Angebotsfrist angefochten werden, „sofern diese Frist mehr als 17 Tage beträgt“; bei nicht elektronisch bereitgestellten Unterlagen erst, wenn sie mehr als
22 Tage beträgt.

**§ 11 Abs 1 StVergRG 2018**: „Über Anträge auf Nichtigerklärung von Entscheidungen einer Auftraggeberin/eines Auftraggebers ist
unverzüglich, spätestens aber binnen zwei Monaten ab Einlangen des Antrages zu entscheiden.“

**§ 11 Abs 2 StVergRG 2018** (Auszug): Bei einem Verhandlungsverfahren ohne vorherige Bekanntmachung aus dringlichen, zwingenden
Gründen oder einem beschleunigten Verfahren bei Dringlichkeit ist „spätestens sechs Wochen nach Einlangen des Antrages zu
entscheiden, sofern das Landesverwaltungsgericht in diesem Nachprüfungsverfahren eine einstweilige Verfügung erlassen hat.“

## Geltungsbeginn

Das Gesetz gilt seit dem 10. Juli 2018 (§ 37: der Tag nach der Kundmachung). Auf Vergabeverfahren, die bei seinem Inkrafttreten liefen, ist
das StVergRG 2012 anzuwenden, ebenso auf Verfahren, die beim Landesverwaltungsgericht anhängig waren (§ 36). Die Novelle LGBl. Nr. 43/2019
hat nach § 37a das Inhaltsverzeichnis, § 4 und die Anlage 1 betroffen; § 6 nennt die Vorschrift nicht. Für ein vor dem 10. Juli 2018
eingeleitetes Vergabeverfahren gibt das Modell kein Ergebnis (`none`).

## Lesarten

* **Bereitstellung (§ 6 Abs 1):** Die Bereitstellung nennt der Wortlaut nur beim Fristbeginn (Z 2), nicht bei der Dauer. Dass eine
  Bereitstellung auf elektronischem Weg zehn Tage hat, ist eine Lesart.
* **Kenntnis als Beginn (§ 6 Abs 1 Z 4):** Läuft die Frist ab Kenntnis, nennt der Wortlaut keine Zahl. Das Modell zeigt beide Zahlen
  des Abs 1 als Spanne (`kenntnisFristende`: zehn und 15 Tage); welche gilt, entscheidet es nicht.
* **Entscheidungsfrist des § 11 Abs 2 (Bedingung):** Die sechs Wochen gelten nur, wenn beide Bedingungen zusammentreffen (Verfahrensart
  und erlassene einstweilige Verfügung). Fehlt eine davon, gilt die Frist des Abs 1 (zwei Monate). Die Bedingungen sind Tatsachen-Eingaben.
* **Ordnungsfrist:** Die Entscheidungsfristen haben keine Rechtsfolge im Gesetz; das Modell stellt nur fest, ob die Entscheidung
  innerhalb liegt (Fristsetzungsantrag nach § 38 VwGG: siehe gemeinsamer Rahmen).

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Lvwg, Suchworte ‚VergRG Stmk‘ und ‚Vergaberechtsschutz Steiermark‘; VwGH, Normname ‚LVergRG Stmk 2018‘
ohne Treffer): Die Lvwg-Treffer betreffen ein älteres Gesetz (LVergRG Stmk 2012, § 24) oder das BVergG. Keine Entscheidung zu § 6 oder § 11 dieses
Gesetzes im Treffer. Die Fristen sind nach dem Wortlaut gelesen.

## Befunde

* **Sechs Wochen nur, wenn beide Bedingungen zutreffen (`stmk_sechs_wochen_nur_dringlich`):** Am 14. April 2026 ist bei Einlangen am
  2. März die Frist mit beiden Bedingungen vorbei, mit nur einer nicht.

## Nicht modelliert

* § 5 Abs 7 (Antrag bei der unrichtig angegebenen Behörde).

* Der Inhalt des Antrags (§ 7), Bekanntmachungen und Verständigungen (§ 8), Parteien (§ 9), die Nichtigerklärung (§ 10) mit ihren Folgen.
* Einstweilige Verfügung und Feststellungsverfahren stehen in `LandesVergabe.Verfuegung`, `LandesVergabe.Feststellung` und `LandesVergabe.Rechtsfolgen`;
  Gebühren und Ersatz (§§ 30 bis 32) stehen in `StmkVergRSG.Gebuehren`.
-/

-- Modultabelle: § 6 Abs 1 und 2, § 11 Abs 1 und 2 StVergRG 2018: Nachprüfungsfristen, Kenntnis-Beginn, Entscheidungsfrist zwei Monate, sechs Wochen bei Dringlichkeit | `stmk_sechs_wochen_nur_dringlich`

namespace AustrianLawLean.StmkVergRSG.Nachpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- § 37 StVergRG 2018: in Kraft seit dem 10. Juli 2018. -/
def inkraft : Datum := ⟨2018, 7, 10⟩

/-- § 6 Abs 1 StVergRG 2018: die Nachprüfungsfrist in Tagen (zehn bzw. 15 Tage). -/
def frist (eingeleitet : Datum) (w : Zustellweg) : Option Nat :=
  abInkraft inkraft eingeleitet (antragsfristTage w)

/-- § 6 Abs 1 StVergRG 2018 als Datum: das Fristende ab `beginn` (Übermittlung, Bereitstellung oder Bekanntmachung), begrenzt durch Zuschlag oder
Widerruf (siehe `LandesVergabe.Nachpruefung.mitZuschlagsgrenze`). -/
def fristEnde (eingeleitet beginn : Datum) (w : Zustellweg) (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  if beginn.jahr < inkraft.jahr then none else
  (frist eingeleitet w).bind fun t =>
    covidFreiAntrag beginn t (some (antragsEnde beginn t zuschlagOderWiderruf antragstag))

/-- § 11 Abs 1 und 2 StVergRG 2018: Liegt die Entscheidung innerhalb der Frist? `dringlich` ist eine Verfahrensart des Abs 2
(Verhandlungsverfahren ohne vorherige Bekanntmachung aus dringlichen Gründen oder beschleunigtes Verfahren), `einstweilig`, dass in
diesem Nachprüfungsverfahren eine einstweilige Verfügung erlassen wurde. Nur wenn beides zutrifft, gelten sechs Wochen (42 Tage),
sonst zwei Monate. -/
def entscheidungInnerhalb (eingeleitet einlangen entscheidung : Datum) (dringlich einstweilig : Bool) : Option Wertung.Wertung :=
  covidFrei einlangen (if dringlich && einstweilig then 42 else 62) <|
    abInkraft inkraft eingeleitet
      (if dringlich && einstweilig then innerhalbTage einlangen entscheidung 42
       else innerhalbMonate einlangen entscheidung 2)

/-- § 6 Abs 1 Z 4 (Lesart, siehe Kopf): Ist die Entscheidung weder übermittelt, bereitgestellt noch bekannt gemacht, läuft die Frist
ab der Kenntnis `kenntnisTag`; das Ende liegt zwischen dem zehnten und dem 15. Tag. -/
def kenntnisFristende (eingeleitet kenntnisTag : Datum) (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  covidFreiAntrag kenntnisTag 15 <|
    abInkraft inkraft eingeleitet (mitZuschlagsgrenze zuschlagOderWiderruf antragstag
      (.bis (Fristende.Ende.aus (fristende kenntnisTag 10).frueh (fristende kenntnisTag 15).spaet)))

/-- § 6 Abs 2 StVergRG 2018 und § 33 AVG: die Anfechtung der Ausschreibung als Kalenderdatum (`ausschreibungsEnde` im gemeinsamen Modul: letzter sicherer
Tag acht Tage vor Ablauf der Angebotsfrist, der siebte Tag davor nur offen, freie Tage beidseitig), begrenzt durch Zuschlag oder Widerruf.
`bekanntmachung` und `angebotsfristEnde` sind Kalendertage. Kein Ergebnis für ein früher eingeleitetes Verfahren, eine Bekanntmachung vor
2018 oder ein Ende der Angebotsfrist nicht nach ihr. -/
def ausschreibungEnde (eingeleitet bekanntmachung angebotsfristEnde : Datum) (direktMitBek elektronisch : Bool) (w : Zustellweg)
    (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  covidFreiAntrag bekanntmachung (max (antragsfristTage w) (angebotsfristEnde.toTag - bekanntmachung.toTag - 7)) <|
    if bekanntmachung.jahr < inkraft.jahr || Datum.le angebotsfristEnde bekanntmachung then none else
    abInkraft inkraft eingeleitet (mitZuschlagsgrenze zuschlagOderWiderruf antragstag
      (.bis (ausschreibungsEnde bekanntmachung angebotsfristEnde direktMitBek elektronisch w)))

/-- § 6 Abs 2 StVergRG 2018: Angebotsfrist bis Montag, 30. März 2026: sicher bis Freitag, 20. März, offen bis Montag, 23. März; nach dem Zuschlag nicht mehr. -/
example : ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 10⟩ =
      some (.bis (.offen (⟨2026, 3, 20⟩ : Datum).toTag (⟨2026, 3, 23⟩ : Datum).toTag)) ∧
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ false true .elektronischOderBekanntmachung (some ⟨2026, 3, 9⟩) ⟨2026, 3, 10⟩ =
      some .nichtMehrZulaessig := by
  decide +kernel

/-- Übergang (§§ 36, 37): Am 10. Juli 2018 eingeleitet gilt das Gesetz, am Tag davor gibt das Modell kein Ergebnis. -/
theorem stmk_vergabe_geltungsbeginn_grenze :
    frist ⟨2018, 7, 9⟩ .elektronischOderBekanntmachung = none ∧
    frist ⟨2018, 7, 10⟩ .elektronischOderBekanntmachung = some 10 := by
  decide +kernel

/-- § 11 Abs 2: Einlangen am 2. März 2026, Entscheidung am 14. April: Nur mit beiden Bedingungen ist die Frist vorbei. -/
theorem stmk_sechs_wochen_nur_dringlich :
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ true true = some .nein ∧
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ true false = some .ja ∧
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ false true = some .ja := by
  decide +kernel

/-- § 6 Abs 1 Z 4: Bei Kenntnis am 2. März 2026 liegt das Ende zwischen dem 12. und dem 17. März; auf dem Postweg 15 Tage. -/
example : kenntnisFristende ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ none ⟨2026, 3, 9⟩ =
      some (.bis (.offen (⟨2026, 3, 12⟩ : Datum).toTag (⟨2026, 3, 17⟩ : Datum).toTag)) ∧
    frist ⟨2026, 1, 5⟩ .postOderAnders = some 15 := by
  decide +kernel

/-- Die zwei Monate ab dem 2. März 2026 enden rechnerisch am Samstag, 2. Mai; ob sie bis Montag, 4. Mai, reichen, ist offen. -/
example : entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 2⟩ false false = some .ja ∧
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ false false = some .offen ∧
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ false false = some .nein := by
  decide +kernel

/-- Eine Bekanntmachung im Jahr 2018 nach dem Inkrafttreten hat ein Ergebnis. -/
example : (fristEnde ⟨2018, 12, 18⟩ ⟨2018, 12, 19⟩ .elektronischOderBekanntmachung none ⟨2018, 12, 20⟩).isSome = true := by
  decide +kernel

/-- Ränder der Ausschreibungsanfechtung: Endet die Angebotsfrist nicht nach der Bekanntmachung, gibt es kein Ergebnis; bei 21 Tagen
verlängern nur elektronische Unterlagen; eine Bekanntmachung im Jahr 2018 nach dem Inkrafttreten hat ein Ergebnis. -/
example :
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 3⟩ = none ∧
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 23⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 3⟩ =
      some (.bis (.offen (⟨2026, 3, 13⟩ : Datum).toTag (⟨2026, 3, 16⟩ : Datum).toTag)) ∧
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 23⟩ false false .elektronischOderBekanntmachung none ⟨2026, 3, 3⟩ =
      some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    (ausschreibungEnde ⟨2018, 12, 18⟩ ⟨2018, 12, 19⟩ ⟨2019, 1, 31⟩ false true .elektronischOderBekanntmachung none
      ⟨2018, 12, 20⟩).isSome = true := by
  decide +kernel

/-- § 11 Abs 2: Der 42. Tag (13. April) ist noch innerhalb. -/
example : entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ true true = some .ja := by
  decide +kernel

/-- COVID-19: Grenzen der Fenster, je ein Tag davor mit Ergebnis und am ersten Tag des Fensters ohne. -/
example :
    (kenntnisFristende ⟨2019, 1, 7⟩ ⟨2020, 3, 1⟩ none ⟨2020, 2, 3⟩).isSome = true ∧
    kenntnisFristende ⟨2019, 1, 7⟩ ⟨2020, 3, 2⟩ none ⟨2020, 2, 3⟩ = none ∧
    (entscheidungInnerhalb ⟨2019, 1, 7⟩ ⟨2020, 2, 3⟩ ⟨2020, 6, 30⟩ true true).isSome = true ∧
    entscheidungInnerhalb ⟨2019, 1, 7⟩ ⟨2020, 2, 4⟩ ⟨2020, 6, 30⟩ true true = none ∧
    (entscheidungInnerhalb ⟨2019, 1, 7⟩ ⟨2020, 1, 14⟩ ⟨2020, 6, 30⟩ true false).isSome = true ∧
    entscheidungInnerhalb ⟨2019, 1, 7⟩ ⟨2020, 1, 15⟩ ⟨2020, 6, 30⟩ true false = none ∧
    (entscheidungInnerhalb ⟨2019, 1, 7⟩ ⟨2020, 1, 14⟩ ⟨2020, 6, 30⟩ false true).isSome = true ∧
    entscheidungInnerhalb ⟨2019, 1, 7⟩ ⟨2020, 1, 15⟩ ⟨2020, 6, 30⟩ false true = none ∧
    (ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 3, 6⟩ ⟨2020, 3, 16⟩ false true .elektronischOderBekanntmachung none ⟨2020, 1, 20⟩).isSome = true ∧
    ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 3, 7⟩ ⟨2020, 3, 17⟩ false true .elektronischOderBekanntmachung none ⟨2020, 1, 20⟩ = none ∧
    (ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 2, 12⟩ ⟨2020, 3, 23⟩ false true .elektronischOderBekanntmachung none ⟨2020, 1, 20⟩).isSome = true ∧
    ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 2, 13⟩ ⟨2020, 3, 24⟩ false true .elektronischOderBekanntmachung none ⟨2020, 1, 20⟩ = none := by
  decide +kernel

end AustrianLawLean.StmkVergRSG.Nachpruefung
