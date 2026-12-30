import AustrianLawLean.LandesVergabe.Nachpruefung

/-!
# Kärntner Vergaberechtsschutzgesetz 2018: Fristen der Nachprüfung, Vorverfahren-Hemmung, Entscheidungsfrist (§§ 15, 20)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 20000328, Gesamtfassung vom 23. Dezember 2026 (LGBl. Nr. 84/2018, zuletzt
geändert durch LGBl. Nr. 47/2025). Dokumentnummern: § 15 `LKT40012397`, § 20 `LKT40012402`, § 3 `LKT40012385`, § 4 `LKT40012386`,
§ 33 `LKT40012415`. Die übrigen Zitate stehen im Modul `LandesVergabe.Nachpruefung` (Kopf).

**§ 15 Abs 1 K-VergRG 2018** (Auszug): „Anträge auf Nachprüfung einer gesondert anfechtbaren Entscheidung sind bei einer
Übermittlung bzw. Bereitstellung der Entscheidung auf elektronischem Weg sowie bei einer Bekanntmachung der Entscheidung binnen
zehn Tagen einzubringen, bei einer Übermittlung über den Postweg oder einen anderen geeigneten Weg binnen 15 Tagen.“

**§ 15 Abs 2 K-VergRG 2018** (Auszug): „Bei der Durchführung einer Direktvergabe beträgt die Frist zehn Tage ab dem Zeitpunkt,
in dem der Antragsteller von der gesondert anfechtbaren Entscheidung Kenntnis erlangt hat oder erlangen hätte können.“

**§ 15 Abs 4 K-VergRG 2018** (Auszug): „Der Fortlauf der Fristen gemäß Abs. 1 bis 3 wird für die Dauer eines Vorverfahrens nach
§§ 3 und 4 gehemmt. Der Tag des Einlangens eines Antrages auf Durchführung eines Vorverfahrens … ist nicht in die Fristen … einzurechnen.“

**§ 20 K-VergRG 2018**: „Über Anträge auf Nichtigerklärung von Entscheidungen eines Auftraggebers ist spätestens zwei Monate nach
Einlangen des Antrages zu entscheiden.“

## Geltungsbeginn

Das Gesetz gilt seit dem Tag nach seiner Kundmachung (§ 33 Abs 1; LGBl. Nr. 84/2018), laut RIS seit dem 18. Dezember 2018 (`inkraft`). Verfahren, die bei Inkrafttreten bei der Ombudsstelle oder beim Landesverwaltungsgericht anhängig waren, laufen
nach dem bisherigen Recht weiter (§ 33 Abs 2). Der Wortlaut sagt nicht, wie die Übergangsregel auf eine Frist nach § 15 wirkt; das Modell
nimmt keine Lesart dazu vor.
Für ein vor dem 18. Dezember 2018 eingeleitetes Vergabeverfahren gibt das Modell kein Ergebnis (`none`).

## Lesarten

* **Hemmung (§ 15 Abs 4) als Fortlaufshemmung:** Die Frist ruht, und der Rest läuft nach dem Ende des Vorverfahrens weiter
  (VwGH Ra 2023/04/0014, ECLI:AT:VWGH:2025:RA2023040014.L01). Das Vorverfahren beginnt mit dem Einlangen bei der Ombudsstelle und
  endet mit der Übermittlung der Empfehlung, spätestens mit Ablauf der zwei Wochen (§ 4 Abs 2; L05). Der Rest sind die Tage der Frist
  ab dem Einlangenstag (der nicht zählt, § 15 Abs 4 Satz 2); er läuft ab dem Tag nach dem Ende weiter.
* **Nur das eigene Vorverfahren hemmt**: Es muss das Vorverfahren sein, das der antragstellende Unternehmer selbst zu der angefochtenen
  Entscheidung beantragt hat (ECLI:AT:VWGH:2025:RA2023040014.L04; Eingabe `eigenes`).
* **Rest, wenn die Frist ohne Vorverfahren an einem freien Tag geendet hätte:** Ob der Rest bis zum rechnerischen oder bis zum nach
  § 33 Abs 2 AVG verschobenen Fristende zählt, sagt der Wortlaut nicht. Für das rechnerische Ende spricht, dass nach dem VwGH »der noch
  nicht abgelaufene Teil der Frist« weiterläuft (ECLI:AT:VWGH:2025:RA2023040014.L01). Das LVwG Kärnten (KLVwG-S1-962/14/2022,
  ECLI:AT:LVWGKA:2022:KLVwG.S1.962.14.2022) nimmt bei einem Antrag am verschobenen letzten Tag einen Tag Rest an (der Fall unten); über
  einen früheren Antrag sagt es nichts. Das Modell rechnet beides, mindestens aber einen Tag Rest, und gibt eine Spanne, wenn die
  Ergebnisse auseinandergehen (`rest_freier_tag_offen`).
* **Grenzen der Rechnung mit Vorverfahren:** Eine Hemmung setzt voraus, dass der Antrag bei der Ombudsstelle zulässig ist (§ 3
  Abs 6 und 7: Eingabe `vorverfahrenZulaessig`) und binnen der Frist einlangt. Für ein Ende mehr als 14 Tage nach dem Einlangen
  gibt es kein Ergebnis: Ob die zwei Wochen verlängert werden, wenn sie an einem freien Tag enden, ist nicht modelliert. Ebenso keines
  für einen Antrag bei der Ombudsstelle vor dem Fristbeginn.
* **Hemmung bei der Ausschreibung (Abs 3) ist offen**: § 15 Abs 4 nennt die „Fristen gemäß Abs. 1 bis 3“, also auch Abs 3. Das LVwG
  Kärnten verneint dagegen, dass der zurückgerechnete Tag gehemmt wird; der VwGH hat Abs 3 nicht behandelt (Ra 2023/04/0014, Rn 28).
  Mit einem zulässigen eigenen Vorverfahren gibt `ausschreibungEnde` deshalb ‚offen‘ (`Ausgang.hemmungOffen`): Das Ende ohne
  Hemmung ist sicher, ob mehr Zeit bleibt, ist offen und nicht berechnet.
* **Entscheidungsfrist (§ 20) als Ordnungsfrist:** Das Gesetz knüpft an die Überschreitung keine Rechtsfolge. Das Modell
  stellt nur fest, ob die Entscheidung innerhalb der zwei Monate liegt (`innerhalbMonate`).

## Rechtsprechung

Abgefragt am 23. und 24. Dezember 2026 (VwGH und Lvwg, Normtreffer ‚LVergRG Krnt 2018 §15‘; VwGH: Rechtssätze L01, L03 bis L06):
* VwGH Ra 2023/04/0014, 26. November 2025, ECLI:AT:VWGH:2025:RA2023040014.L01: »der noch nicht abgelaufene Teil der Frist läuft bei
  Wegfall des Hemmungsgrundes weiter« (Fortlaufshemmung).
* ECLI:AT:VWGH:2025:RA2023040014.L03: Die Frist für den Antrag bei der Ombudsstelle richtet sich nach § 15 (dieselbe Frist, ob Vorverfahren
  oder nicht).
* ECLI:AT:VWGH:2025:RA2023040014.L04: Hemmend ist nur ein Vorverfahren, das der antragstellende Unternehmer selbst zur angefochtenen
  Entscheidung beantragt hat.
* ECLI:AT:VWGH:2025:RA2023040014.L05: »Die Fortlaufshemmung gemäß § 15 Abs. 4 K-VergRG 2018 endet mit dem Ende des Vorverfahrens«.
* ECLI:AT:VWGH:2025:RA2023040014.L06: Auch die Erläuterungen geben keinen Anhalt, dass ein Vorverfahren eines anderen hemmt.
* LVwG Kärnten KLVwG-S1-962/14/2022, 6. Juli 2022 (ECLI:AT:LVWGKA:2022:KLVwG.S1.962.14.2022), Gegenstand der Revision Ra 2023/04/0014
  (zurückgewiesen): Die Ombudsstelle hatte am 23. Mai 2022 eine Arbeitsgemeinschaft angerufen (Empfehlung am 3. Juni eingelangt), den
  Nachprüfungsantrag stellte eine GmbH, ein Mitglied, am 7. Juni nach Ende der Amtsstunden (bei Gericht am 8. Juni). Weil nur das eigene
  Vorverfahren hemmt, endete die Frist am 23. Mai. Das Gericht hielt den Antrag zudem für zurückzuweisen, weil der Vertrag nicht dem
  BVergG unterlag. Hätte die Hemmung gegriffen, wäre nach ihm der 4. Juni der letzte Tag gewesen.
Zu § 20 gab es unter den abgefragten Treffern keine Entscheidung.

## Befunde

* **Der Antrag bei der Ombudsstelle am letzten Tag rettet nur einen Tag (`ktn_ombudsstelle_letzter_tag`):** Nach dem Ende des
  Vorverfahrens bleibt für den Antrag an das Landesverwaltungsgericht nur der Rest der Frist.

## Nicht modelliert

* § 14 Abs 2 (Ausscheiden gemeinsam mit der Zuschlags- oder Widerrufsentscheidung, innerhalb deren Frist) und § 16 Abs 4 (Antrag bei
  der in der Ausschreibung unrichtig angegebenen Behörde): Das Fristende im Modell ist das der angefochtenen Entscheidung selbst.

* Die Ombudsstelle selbst (§§ 2 bis 4: Bestellung, Zuständigkeit, Empfehlung), das Verbot des Zuschlags während des Vorverfahrens (§ 3 Abs 9).
* § 14 (Antragsrecht: Interesse und Schaden) und § 16 (Inhalt des Antrags) als Voraussetzung; das Fristmodell setzt sie voraus.
* Einstweilige Verfügung (§§ 22 bis 24) und Feststellungsverfahren (§§ 25 bis 29) stehen in `LandesVergabe.Verfuegung`, `LandesVergabe.Feststellung` und `LandesVergabe.Rechtsfolgen`.
* Gebühren, Gebührenersatz und Mutwillensstrafe (§§ 11, 12, 21): `KtnVergRSG.Gebuehren`.
* Die Übergangsbestimmung (§ 33 Abs 2 und 3): Verfahren nach dem K-VergRG 2014 laufen nach dem alten Recht weiter.
-/

-- Modultabelle: § 15 Abs 1 bis 4, § 20 K-VergRG 2018: Nachprüfungsfristen, Ausschreibung, Hemmung im Vorverfahren, Entscheidungsfrist | `ktn_ombudsstelle_letzter_tag`, `ktn_rest_freier_tag_offen`

namespace AustrianLawLean.KtnVergRSG.Nachpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- § 33 Abs 1: in Kraft seit dem Tag nach der Kundmachung, laut RIS seit dem 18. Dezember 2018. -/
def inkraft : Datum := ⟨2018, 12, 18⟩

/-- § 15 Abs 1 und 2 K-VergRG 2018: die Nachprüfungsfrist in Tagen, nach dem Zustellweg (zehn bzw. 15 Tage); bei einer Direktvergabe
(`direktvergabe`) zehn Tage ab Kenntnis, gleich auf welchem Weg. -/
def frist (eingeleitet : Datum) (direktvergabe : Bool) (w : Zustellweg) : Option Nat :=
  abInkraft inkraft eingeleitet (if direktvergabe then direktvergabeFristTage else antragsfristTage w)

/-- Ein Vorverfahren vor der Ombudsstelle (§§ 2 bis 4). -/
structure Vorverfahren where
  /-- Tag des Einlangens bei der Ombudsstelle -/
  eingang : Datum
  /-- Tag des Endes: Übermittlung der Empfehlung oder Ablauf der zwei Wochen -/
  ende : Datum
  /-- Der Antrag bei der Ombudsstelle ist zulässig (§ 3 Abs 6 und 7). -/
  zulaessig : Bool
  /-- Der antragstellende Unternehmer hat es selbst zur angefochtenen Entscheidung beantragt. -/
  eigenes : Bool
  deriving DecidableEq, Repr

/-- § 15 Abs 1, 2 und 4 K-VergRG 2018: das Fristende. `beginn` ist die Übermittlung, Bereitstellung oder Bekanntmachung, bei der
Direktvergabe die Kenntnis. Mit einem zulässigen eigenen Vorverfahren läuft der Rest der Frist ab dem Tag nach seinem Ende weiter; ein
fremdes oder unzulässiges Vorverfahren hemmt nicht. Der Rest zählt bis zum rechnerischen (mindestens ein Tag) oder bis zum verschobenen
Fristende; gehen beide auseinander, ist das Ergebnis eine Spanne (Lesart, siehe Kopf). Das Ergebnis ist durch Zuschlag oder Widerruf
begrenzt (`mitZuschlagsgrenze`). Kein Ergebnis (`none`) für ein Einlangen vor dem Fristbeginn, ein Ende vor dem Einlangen oder mehr als
14 Tage danach, wenn das Fristende ohne Vorverfahren offen ist, und für Daten vor 2018 (die Fristen werden erst ab 2000 gerechnet; das Gesetz
gilt seit Ende 2018). -/
def fristEnde (eingeleitet beginn : Datum) (direktvergabe : Bool) (w : Zustellweg) (vorverfahren : Option Vorverfahren)
    (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  (frist eingeleitet direktvergabe w).bind fun t =>
    covidFreiAntrag beginn (if vorverfahren.isSome then 2 * t + 15 else t) <|
      let ohne := fristende beginn t
      let ergebnis : Fristende.Ende → Ausgang := fun e => mitZuschlagsgrenze zuschlagOderWiderruf antragstag (.bis e)
      if beginn.jahr < inkraft.jahr then none else
      match vorverfahren with
      | none => some (ergebnis ohne)
      | some v =>
        if v.eingang.jahr < inkraft.jahr || v.ende.jahr < inkraft.jahr then none
        else if !v.eigenes || !v.zulaessig || ohne.spaet < v.eingang.toTag then some (ergebnis ohne)
        else if v.eingang.toTag < beginn.toTag || v.ende.toTag < v.eingang.toTag || 14 < v.ende.toTag - v.eingang.toTag
            || ohne.frueh != ohne.spaet then none
        else
          let ab := max v.eingang.toTag (beginn.toTag + 1)
          let restRechnerisch := max 1 ((beginn.plusTage t).toTag + 1 - ab)
          let restVerschoben := ohne.spaet + 1 - ab
          some (ergebnis (Fristende.Ende.aus (fristende v.ende restRechnerisch).frueh (fristende v.ende restVerschoben).spaet))

/-- § 20 K-VergRG 2018: Liegt die Entscheidung über den Antrag auf Nichtigerklärung innerhalb von zwei Monaten nach Einlangen? -/
def entscheidungInnerhalb (eingeleitet einlangen entscheidung : Datum) : Option Wertung.Wertung :=
  covidFrei einlangen 62 <|
    abInkraft inkraft eingeleitet (innerhalbMonate einlangen entscheidung 2)

/-- § 15 Abs 3 und 4 K-VergRG 2018 und § 33 AVG: die Anfechtung der Ausschreibung als Kalenderdatum (`ausschreibungsEnde` im
gemeinsamen Modul). `eigenesVorverfahren`: Der Antragsteller hat selbst ein zulässiges Vorverfahren zur Ausschreibung beantragt; dann
ist offen, ob der zurückgerechnete Tag gehemmt wird (siehe Kopf). `bekanntmachung` und `angebotsfristEnde` sind Kalendertage. Kein
Ergebnis für ein früher eingeleitetes Verfahren, eine Bekanntmachung vor 2018 oder ein Ende der Angebotsfrist nicht nach ihr. -/
def ausschreibungEnde (eingeleitet bekanntmachung angebotsfristEnde : Datum) (direktMitBek elektronisch : Bool) (w : Zustellweg)
    (eigenesVorverfahren : Bool) (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  -- Direktvergabe mit vorheriger Bekanntmachung: zehn Tage, auch wenn ein Postweg angegeben ist.
  let w := if direktMitBek then .elektronischOderBekanntmachung else w
  covidFreiAntrag bekanntmachung (max (antragsfristTage w) (angebotsfristEnde.toTag - bekanntmachung.toTag - 7)) <|
    if bekanntmachung.jahr < inkraft.jahr || Datum.le angebotsfristEnde bekanntmachung then none else
    let ohne := ausschreibungsEnde bekanntmachung angebotsfristEnde direktMitBek elektronisch w
    abInkraft inkraft eingeleitet (mitZuschlagsgrenze zuschlagOderWiderruf antragstag
      (if eigenesVorverfahren then .hemmungOffen ohne else .bis ohne))

/-- § 15 Abs 2 und 3: Direktvergabe mit vorheriger Bekanntmachung am 2. März 2026: zehn Tage bis 12. März, auch auf dem Postweg. -/
theorem ktn_ausschreibung_direktvergabe_zehn_tage :
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ true true .postOderAnders false none ⟨2026, 3, 10⟩ =
      some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) := by
  decide +kernel

/-- § 15 Abs 3 und 4 K-VergRG 2018: Angebotsfrist bis Montag, 30. März 2026: sicher bis Freitag, 20. März, offen bis Montag, 23. März.
Mit eigenem Vorverfahren ist zusätzlich offen, ob die Hemmung greift; nach dem Zuschlag ist die Nachprüfung nicht mehr zulässig. -/
theorem ktn_ausschreibung_hemmung_offen :
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ false true .elektronischOderBekanntmachung false none ⟨2026, 3, 10⟩ =
      some (.bis (.offen (⟨2026, 3, 20⟩ : Datum).toTag (⟨2026, 3, 23⟩ : Datum).toTag)) ∧
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ false true .elektronischOderBekanntmachung true none ⟨2026, 3, 10⟩ =
      some (.hemmungOffen (.offen (⟨2026, 3, 20⟩ : Datum).toTag (⟨2026, 3, 23⟩ : Datum).toTag)) ∧
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ false true .elektronischOderBekanntmachung true (some ⟨2026, 3, 9⟩)
      ⟨2026, 3, 10⟩ = some .nichtMehrZulaessig := by
  decide +kernel

/-- Übergang: Am 18. Dezember 2018 eingeleitet gilt das Gesetz, am Tag davor gibt das Modell kein Ergebnis. -/
theorem ktn_vergabe_geltungsbeginn_grenze :
    frist ⟨2018, 12, 17⟩ false .elektronischOderBekanntmachung = none ∧
    frist ⟨2018, 12, 18⟩ false .elektronischOderBekanntmachung = some 10 := by
  decide +kernel

/-- § 15 Abs 4: Zustellung elektronisch am Montag, 2. März 2026, die Frist endet am Donnerstag, 12. März. Der Antrag bei der
Ombudsstelle am 12. März, Ende des Vorverfahrens am Montag, 23. März: Es bleibt ein Tag, also bis Dienstag, 24. März. -/
theorem ktn_ombudsstelle_letzter_tag :
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung (some ⟨⟨2026, 3, 12⟩, ⟨2026, 3, 23⟩, true, true⟩) none
      ⟨2026, 3, 24⟩ = some (.bis (.am (⟨2026, 3, 24⟩ : Datum).toTag)) := by
  decide +kernel

/-- Zustellung elektronisch am Donnerstag, 5. März 2026: Die zehn Tage enden rechnerisch am Sonntag, 15. März, verschoben am Montag,
16. März. Antrag bei der Ombudsstelle am 9. März, Ende des Vorverfahrens am 23. März: Verbraucht sind drei Tage. Bis zum rechnerischen
Ende gezählt bleiben sieben Tage (bis 30. März), bis zum verschobenen acht (bis 31. März); das Modell lässt das offen. -/
theorem ktn_rest_freier_tag_offen :
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 5⟩ false .elektronischOderBekanntmachung (some ⟨⟨2026, 3, 9⟩, ⟨2026, 3, 23⟩, true, true⟩) none
      ⟨2026, 3, 24⟩ = some (.bis (.offen (⟨2026, 3, 30⟩ : Datum).toTag (⟨2026, 3, 31⟩ : Datum).toTag)) := by
  decide +kernel

/-- Zustellung elektronisch am Montag, 2. März 2026, ohne Vorverfahren Ende am 12. März. Antrag bei der Ombudsstelle am selben Tag
und Ende am 16. März: der ganze Rest von zehn Tagen läuft bis 26. März. Antrag am 9. März und Ende am 23. März: vier Tage Rest, bis
27. März. -/
example :
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung none none ⟨2026, 3, 9⟩ =
      some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung (some ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 16⟩, true, true⟩) none
      ⟨2026, 3, 17⟩ = some (.bis (.am (⟨2026, 3, 26⟩ : Datum).toTag)) ∧
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung (some ⟨⟨2026, 3, 9⟩, ⟨2026, 3, 23⟩, true, true⟩) none
      ⟨2026, 3, 24⟩ = some (.bis (.am (⟨2026, 3, 27⟩ : Datum).toTag)) := by
  decide +kernel

/-- COVID-19: Beginnt die Zehntagesfrist am 20. Februar 2020, ist sie vor dem 22. März vorbei und wird gerechnet; am 16. März fällt sie
in die Sonderzeit und bleibt ohne Ergebnis; ab dem 6. April 2020 wird wieder gerechnet (§ 3 COVID-19 Begleitgesetz Vergabe). -/
example :
    (fristEnde ⟨2020, 2, 3⟩ ⟨2020, 2, 20⟩ false .elektronischOderBekanntmachung none none ⟨2020, 2, 25⟩).isSome = true ∧
    fristEnde ⟨2020, 2, 3⟩ ⟨2020, 3, 16⟩ false .elektronischOderBekanntmachung none none ⟨2020, 3, 20⟩ = none ∧
    (fristEnde ⟨2020, 2, 3⟩ ⟨2020, 4, 6⟩ false .elektronischOderBekanntmachung none none ⟨2020, 4, 8⟩).isSome = true := by
  decide +kernel

/-- Kein Ergebnis für einen Antrag bei der Ombudsstelle vor dem Fristbeginn. -/
example : fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 10⟩ false .elektronischOderBekanntmachung
    (some ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 4⟩, true, true⟩) none ⟨2026, 3, 11⟩ = none := by
  decide +kernel

/-- Keine Hemmung bei fremdem, unzulässigem oder verspätetem Antrag bei der Ombudsstelle; kein Ergebnis für 15 Tage Vorverfahren. -/
example :
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung (some ⟨⟨2026, 3, 9⟩, ⟨2026, 3, 23⟩, true, false⟩) none
      ⟨2026, 3, 10⟩ = some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung (some ⟨⟨2026, 3, 9⟩, ⟨2026, 3, 23⟩, false, true⟩) none
      ⟨2026, 3, 10⟩ = some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung (some ⟨⟨2026, 3, 13⟩, ⟨2026, 3, 23⟩, true, true⟩) none
      ⟨2026, 3, 14⟩ = some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung (some ⟨⟨2026, 3, 9⟩, ⟨2026, 3, 24⟩, true, true⟩) none
      ⟨2026, 3, 25⟩ = none := by
  decide +kernel

/-- § 15 Abs 2: Bei der Direktvergabe gilt auch auf dem Postweg die Frist von zehn Tagen. -/
example : frist ⟨2026, 1, 5⟩ true .postOderAnders = some 10 ∧ frist ⟨2026, 1, 5⟩ false .postOderAnders = some 15 := by
  decide +kernel

/-- Beispiel für die Entscheidungsfrist: Einlangen am 31. Jänner 2026, der 31. März 2026 liegt innerhalb, der 1. April nicht. -/
example : entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 1, 31⟩ ⟨2026, 3, 31⟩ = some .ja ∧
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 1, 31⟩ ⟨2026, 4, 1⟩ = some .nein := by
  decide +kernel

/-- Ränder der Ausschreibungsanfechtung: Endet die Angebotsfrist nicht nach der Bekanntmachung, gibt es kein Ergebnis; bei 21 Tagen
verlängern nur elektronische Unterlagen; eine Bekanntmachung im Jahr 2018 nach dem Inkrafttreten hat ein Ergebnis. -/
example :
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ false true .elektronischOderBekanntmachung false none ⟨2026, 3, 3⟩ = none ∧
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 23⟩ false true .elektronischOderBekanntmachung false none ⟨2026, 3, 3⟩ =
      some (.bis (.offen (⟨2026, 3, 13⟩ : Datum).toTag (⟨2026, 3, 16⟩ : Datum).toTag)) ∧
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 23⟩ false false .elektronischOderBekanntmachung false none ⟨2026, 3, 3⟩ =
      some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    (ausschreibungEnde ⟨2018, 12, 18⟩ ⟨2018, 12, 19⟩ ⟨2019, 1, 31⟩ false true .elektronischOderBekanntmachung false none
      ⟨2018, 12, 20⟩).isSome = true := by
  decide +kernel

/-- Bei der Direktvergabe zehn Tage auch auf dem Postweg; Fristbeginn und Vorverfahren im Jahr 2018 nach dem Inkrafttreten haben ein
Ergebnis. -/
example :
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ true .postOderAnders none none ⟨2026, 3, 3⟩ =
      some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    (fristEnde ⟨2018, 12, 18⟩ ⟨2018, 12, 19⟩ false .elektronischOderBekanntmachung (some ⟨⟨2018, 12, 20⟩, ⟨2018, 12, 28⟩, true, true⟩)
      none ⟨2018, 12, 29⟩).isSome = true := by
  decide +kernel

/-- Ränder des Vorverfahrens: Ende am Tag des Einlangens; Einlangen am verschobenen letzten Tag (16. März, rechnerisch war es Sonntag,
15. März), Ende am 23. März: ein Tag Rest, also 24. März. -/
example :
    (fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung (some ⟨⟨2026, 3, 9⟩, ⟨2026, 3, 9⟩, true, true⟩) none
      ⟨2026, 3, 10⟩).isSome = true ∧
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 5⟩ false .elektronischOderBekanntmachung (some ⟨⟨2026, 3, 16⟩, ⟨2026, 3, 23⟩, true, true⟩) none
      ⟨2026, 3, 24⟩ = some (.bis (.am (⟨2026, 3, 24⟩ : Datum).toTag)) := by
  decide +kernel

/-- COVID-19: Grenzen der Fenster, je ein Tag davor mit Ergebnis und am ersten Tag des Fensters ohne. -/
example :
    (fristEnde ⟨2019, 1, 7⟩ ⟨2020, 3, 6⟩ false .elektronischOderBekanntmachung none none ⟨2020, 2, 3⟩).isSome = true ∧
    fristEnde ⟨2019, 1, 7⟩ ⟨2020, 3, 7⟩ false .elektronischOderBekanntmachung none none ⟨2020, 2, 3⟩ = none ∧
    (fristEnde ⟨2019, 1, 7⟩ ⟨2020, 2, 10⟩ false .elektronischOderBekanntmachung (some ⟨⟨2020, 2, 12⟩, ⟨2020, 2, 20⟩, true, true⟩) none ⟨2020, 2, 3⟩).isSome = true ∧
    fristEnde ⟨2019, 1, 7⟩ ⟨2020, 2, 11⟩ false .elektronischOderBekanntmachung (some ⟨⟨2020, 2, 13⟩, ⟨2020, 2, 21⟩, true, true⟩) none ⟨2020, 2, 3⟩ = none ∧
    (entscheidungInnerhalb ⟨2019, 1, 7⟩ ⟨2020, 1, 14⟩ ⟨2020, 6, 30⟩).isSome = true ∧
    entscheidungInnerhalb ⟨2019, 1, 7⟩ ⟨2020, 1, 15⟩ ⟨2020, 6, 30⟩ = none ∧
    (ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 3, 6⟩ ⟨2020, 3, 16⟩ false true .elektronischOderBekanntmachung false none ⟨2020, 1, 20⟩).isSome = true ∧
    ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 3, 7⟩ ⟨2020, 3, 17⟩ false true .elektronischOderBekanntmachung false none ⟨2020, 1, 20⟩ = none ∧
    (ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 2, 12⟩ ⟨2020, 3, 23⟩ false true .elektronischOderBekanntmachung false none ⟨2020, 1, 20⟩).isSome = true ∧
    ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 2, 13⟩ ⟨2020, 3, 24⟩ false true .elektronischOderBekanntmachung false none ⟨2020, 1, 20⟩ = none := by
  decide +kernel

end AustrianLawLean.KtnVergRSG.Nachpruefung
