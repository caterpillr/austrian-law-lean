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
* **Rest, wenn die Frist ohne Vorverfahren an einem freien Tag geendet hätte:** Ob der Rest bis zum rechnerischen oder bis zum nach
  § 33 Abs 2 AVG verschobenen Fristende zählt, sagt der Wortlaut nicht. Für das rechnerische Ende spricht, dass nach dem VwGH »der noch
  nicht abgelaufene Teil der Frist« weiterläuft (ECLI:AT:VWGH:2025:RA2023040014.L01). Das LVwG Kärnten (KLVwG-S1-962/14/2022,
  ECLI:AT:LVWGKA:2022:KLVwG.S1.962.14.2022) nimmt bei einem Antrag am verschobenen letzten Tag einen Tag Rest an (`hemmung_lvwg`); über
  einen früheren Antrag sagt es nichts. Das Modell rechnet beides, mindestens aber einen Tag Rest, und gibt eine Spanne, wenn die
  Ergebnisse auseinandergehen (`rest_freier_tag_offen`).
* **Grenzen der Rechnung mit Vorverfahren:** Eine Hemmung setzt voraus, dass der Antrag bei der Ombudsstelle zulässig ist (§ 3
  Abs 6 und 7: Eingabe `vorverfahrenZulaessig`) und binnen der Frist einlangt. Für ein Ende mehr als 14 Tage nach dem Einlangen
  gibt es kein Ergebnis: Ob die zwei Wochen verlängert werden, wenn sie an einem freien Tag enden, ist nicht modelliert. Ebenso keines
  für einen Antrag bei der Ombudsstelle vor dem Fristbeginn.
  Die Hemmung gilt nur für die vorwärts laufenden Fristen der Abs 1 und 2; bei dem rückwärts bestimmten Tag des Abs 3 verneint sie
  das LVwG Kärnten (dieselbe Entscheidung), und das Modell rechnet dort keine.
* **Entscheidungsfrist (§ 20) als Ordnungsfrist:** Das Gesetz knüpft an die Überschreitung keine Rechtsfolge. Das Modell
  stellt nur fest, ob die Entscheidung innerhalb der zwei Monate liegt (`innerhalbMonate`).

## Rechtsprechung

Abgefragt am 23. und 24. Dezember 2026 (VwGH und Lvwg, Normtreffer ‚LVergRG Krnt 2018 §15‘; VwGH: Rechtssätze L01, L03 bis L06):
* VwGH Ra 2023/04/0014, 26. November 2025, ECLI:AT:VWGH:2025:RA2023040014.L01: »der noch nicht abgelaufene Teil der Frist läuft bei
  Wegfall des Hemmungsgrundes weiter« (Fortlaufshemmung).
* ECLI:AT:VWGH:2025:RA2023040014.L03: Die Frist für den Antrag bei der Ombudsstelle richtet sich nach § 15 (dieselbe Frist, ob Vorverfahren
  oder nicht).
* ECLI:AT:VWGH:2025:RA2023040014.L05: »Die Fortlaufshemmung gemäß § 15 Abs. 4 K-VergRG 2018 endet mit dem Ende des Vorverfahrens«.
* ECLI:AT:VWGH:2025:RA2023040014.L06: Die Hemmung betrifft nur das Vorverfahren, das der Unternehmer selbst veranlasst; ein Vorverfahren
  eines anderen Unternehmers hemmt nicht.
* LVwG Kärnten KLVwG-S1-962/14/2022, 6. Juli 2022 (ECLI:AT:LVWGKA:2022:KLVwG.S1.962.14.2022), rechtliche Beurteilung: Wenn
  überhaupt gehemmt war, lief nach einem Antrag am letzten Tag nur der Rest weiter (dort bis 4. Juni 2022); der Antrag vom 8. Juni war
  verspätet. Bei dem vom Ende der Angebotsfrist zurückgerechneten Tag tritt nach dem Gericht keine Hemmung ein.
Zu § 20 gab es unter den abgefragten Treffern keine Entscheidung.

## Befunde

* **Der Antrag bei der Ombudsstelle am letzten Tag rettet nur einen Tag (`hemmung_lvwg`):** Nach dem Ende des Vorverfahrens bleibt
  für den Antrag an das Landesverwaltungsgericht nur der Rest der Frist.

## Nicht modelliert

* § 14 Abs 2 (Ausscheiden gemeinsam mit der Zuschlags- oder Widerrufsentscheidung, innerhalb deren Frist) und § 16 Abs 4 (Antrag bei
  der in der Ausschreibung unrichtig angegebenen Behörde): Das Fristende im Modell ist das der angefochtenen Entscheidung selbst.

* Die Ombudsstelle selbst (§§ 2 bis 4: Bestellung, Zuständigkeit, Empfehlung), das Verbot des Zuschlags während des Vorverfahrens (§ 3 Abs 9).
* § 14 (Antragsrecht: Interesse und Schaden) und § 16 (Inhalt des Antrags) als Voraussetzung; das Fristmodell setzt sie voraus.
* Die einstweilige Verfügung (§§ 22 bis 24) und das Feststellungsverfahren (§§ 25 bis 29), mit deren Fristen.
* Gebühren (§ 11, Verordnung der Landesregierung) und Gebührenersatz (§ 12).
* Die Übergangsbestimmung (§ 33 Abs 2 und 3): Verfahren nach dem K-VergRG 2014 laufen nach dem alten Recht weiter.
-/

-- Modultabelle: § 15 Abs 1 bis 4, § 20 K-VergRG 2018: Nachprüfungsfristen, Ausschreibung, Hemmung im Vorverfahren, Entscheidungsfrist | `hemmung_lvwg`, `rest_freier_tag_offen`

namespace AustrianLawLean.KtnVergRSG.Nachpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- § 33 Abs 1: in Kraft seit dem Tag nach der Kundmachung, laut RIS seit dem 18. Dezember 2018. -/
def inkraft : Datum := ⟨2018, 12, 18⟩

/-- § 15 Abs 1 und 2 K-VergRG 2018: die Nachprüfungsfrist in Tagen, nach dem Zustellweg (zehn bzw. 15 Tage); bei einer Direktvergabe
(`direktvergabe`) zehn Tage ab Kenntnis, gleich auf welchem Weg. -/
def frist (eingeleitet : Datum) (direktvergabe : Bool) (w : Zustellweg) : Option Nat :=
  abInkraft inkraft eingeleitet (if direktvergabe then direktvergabeFristTage else antragsfristTage w)

/-- § 15 Abs 1, 2 und 4 K-VergRG 2018: das Fristende. `beginn` ist die Übermittlung, Bereitstellung oder Bekanntmachung, bei der
Direktvergabe die Kenntnis. Mit einem zulässigen eigenen Vorverfahren (`vorverfahren` = Tag des Einlangens bei der Ombudsstelle und Tag
des Endes, Übermittlung der Empfehlung oder Ablauf der zwei Wochen) läuft der Rest der Frist ab dem Tag nach dem Ende weiter. Der Rest
zählt bis zum rechnerischen (mindestens ein Tag) oder bis zum verschobenen Fristende; gehen beide auseinander, ist das Ergebnis eine
Spanne (Lesart, siehe Kopf). Kein Ergebnis (`none`) für ein Einlangen vor dem Fristbeginn, ein Ende vor dem Einlangen oder mehr als 14
Tage danach, wenn das Fristende ohne Vorverfahren offen ist, und für Daten vor 2018 (`Datum.toTag` zählt
erst ab 2000; das Gesetz gilt seit Ende 2018). -/
def fristEnde (eingeleitet beginn : Datum) (direktvergabe : Bool) (w : Zustellweg) (vorverfahren : Option (Datum × Datum))
    (vorverfahrenZulaessig : Bool) : Option Fristende.Ende :=
  (frist eingeleitet direktvergabe w).bind fun t =>
    let ohne := fristende beginn t
    if beginn.jahr < inkraft.jahr then none else
    match vorverfahren with
    | none => some ohne
    | some (eingang, ende) =>
      if eingang.jahr < inkraft.jahr || ende.jahr < inkraft.jahr then none
      else if !vorverfahrenZulaessig || ohne.spaet < eingang.toTag then some ohne
      else if eingang.toTag < beginn.toTag || ende.toTag < eingang.toTag || 14 < ende.toTag - eingang.toTag || ohne.frueh != ohne.spaet then none
      else
        let ab := max eingang.toTag (beginn.toTag + 1)
        let restRechnerisch := max 1 ((beginn.plusTage t).toTag + 1 - ab)
        let restVerschoben := ohne.spaet + 1 - ab
        some (Fristende.Ende.aus (fristende ende restRechnerisch).frueh (fristende ende restVerschoben).spaet)

/-- § 20 K-VergRG 2018: Liegt die Entscheidung über den Antrag auf Nichtigerklärung innerhalb von zwei Monaten nach Einlangen? -/
def entscheidungInnerhalb (eingeleitet einlangen entscheidung : Datum) : Option Wertung.Wertung :=
  abInkraft inkraft eingeleitet (innerhalbMonate einlangen entscheidung 2)

/-- § 15 Abs 3 K-VergRG 2018: Nachprüfung der Ausschreibung, als Zahl der Tage ab der Bekanntmachung (`ausschreibungsFristFuer`: Schwelle 17 bzw.
22 Tage, Ausnahme der Bekanntmachung bei einer Direktvergabe mit vorheriger Bekanntmachung). Ohne Vorverfahren; eine Hemmung nach Abs 4
ist hier nicht gerechnet. -/
def ausschreibungsTage (eingeleitet : Datum) (direktMitBek elektronisch : Bool) (w : Zustellweg) (angebotsfrist : Nat) : Option Nat :=
  abInkraft inkraft eingeleitet (ausschreibungsFristFuer direktMitBek elektronisch w angebotsfrist)

/-- § 15 Abs 3 K-VergRG 2018: Bei 18 Tagen Angebotsfrist und elektronischen Unterlagen elf Tage, bei 17 Tagen zehn. -/
example : ausschreibungsTage ⟨2026, 1, 5⟩ false true .elektronischOderBekanntmachung 18 = some 11 ∧
    ausschreibungsTage ⟨2026, 1, 5⟩ false true .elektronischOderBekanntmachung 17 = some 10 := by
  decide +kernel

/-- Übergang: Am 18. Dezember 2018 eingeleitet gilt das Gesetz, am Tag davor gibt das Modell kein Ergebnis. -/
theorem geltungsbeginn_grenze :
    frist ⟨2018, 12, 17⟩ false .elektronischOderBekanntmachung = none ∧
    frist ⟨2018, 12, 18⟩ false .elektronischOderBekanntmachung = some 10 := by
  decide +kernel

/-- § 15 Abs 4, Daten aus dem Fall des LVwG Kärnten KLVwG-S1-962/14/2022: Bekanntmachung am 12. Mai 2022, Antrag bei der Ombudsstelle
am letzten Tag (23. Mai), Ende des Vorverfahrens am 3. Juni. Es bleibt ein Tag Rest, rechnerisch der 4. Juni, ein Samstag vor Pfingsten;
das Modell verschiebt nach § 33 Abs 2 AVG auf Dienstag, 7. Juni. Das Gericht nennt den 4. Juni und sagt zur Verschiebung nichts; der
Antrag vom 8. Juni war nach beiden Rechnungen verspätet. -/
theorem hemmung_lvwg :
    fristEnde ⟨2022, 1, 5⟩ ⟨2022, 5, 12⟩ false .elektronischOderBekanntmachung (some (⟨2022, 5, 23⟩, ⟨2022, 6, 3⟩)) true =
      some (fristende ⟨2022, 6, 3⟩ 1) ∧
    fristende ⟨2022, 6, 3⟩ 1 = .am (⟨2022, 6, 7⟩ : Datum).toTag := by
  decide +kernel

/-- Zustellung elektronisch am Donnerstag, 5. März 2026: Die zehn Tage enden rechnerisch am Sonntag, 15. März, verschoben am Montag,
16. März. Antrag bei der Ombudsstelle am 9. März, Ende des Vorverfahrens am 23. März: Verbraucht sind drei Tage. Bis zum rechnerischen
Ende gezählt bleiben sieben Tage (bis 30. März), bis zum verschobenen acht (bis 31. März); das Modell lässt das offen. -/
theorem rest_freier_tag_offen :
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 5⟩ false .elektronischOderBekanntmachung (some (⟨2026, 3, 9⟩, ⟨2026, 3, 23⟩)) true =
      some (.offen (⟨2026, 3, 30⟩ : Datum).toTag (⟨2026, 3, 31⟩ : Datum).toTag) := by
  decide +kernel

/-- Zustellung elektronisch am Montag, 2. März 2026, ohne Vorverfahren Ende am 12. März. Antrag bei der Ombudsstelle am selben Tag
und Ende am 16. März: der ganze Rest von zehn Tagen läuft bis 26. März. Antrag am 9. März und Ende am 23. März: vier Tage Rest, bis
27. März. -/
example :
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung none true = some (.am (⟨2026, 3, 12⟩ : Datum).toTag) ∧
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung (some (⟨2026, 3, 2⟩, ⟨2026, 3, 16⟩)) true =
      some (.am (⟨2026, 3, 26⟩ : Datum).toTag) ∧
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung (some (⟨2026, 3, 9⟩, ⟨2026, 3, 23⟩)) true =
      some (.am (⟨2026, 3, 27⟩ : Datum).toTag) := by
  decide +kernel

/-- Kein Ergebnis für einen Antrag bei der Ombudsstelle vor dem Fristbeginn. -/
example : fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 10⟩ false .elektronischOderBekanntmachung (some (⟨2026, 3, 2⟩, ⟨2026, 3, 4⟩)) true = none := by
  decide +kernel

/-- Keine Hemmung bei unzulässigem oder verspätetem Antrag bei der Ombudsstelle; kein Ergebnis für 15 Tage Vorverfahren. -/
example :
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung (some (⟨2026, 3, 9⟩, ⟨2026, 3, 23⟩)) false =
      some (.am (⟨2026, 3, 12⟩ : Datum).toTag) ∧
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung (some (⟨2026, 3, 13⟩, ⟨2026, 3, 23⟩)) true =
      some (.am (⟨2026, 3, 12⟩ : Datum).toTag) ∧
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung (some (⟨2026, 3, 9⟩, ⟨2026, 3, 24⟩)) true = none := by
  decide +kernel

/-- § 15 Abs 2: Bei der Direktvergabe gilt auch auf dem Postweg die Frist von zehn Tagen. -/
example : frist ⟨2026, 1, 5⟩ true .postOderAnders = some 10 ∧ frist ⟨2026, 1, 5⟩ false .postOderAnders = some 15 := by
  decide +kernel

/-- Beispiel für die Entscheidungsfrist: Einlangen am 31. Jänner 2026, der 31. März 2026 liegt innerhalb, der 1. April nicht. -/
example : entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 1, 31⟩ ⟨2026, 3, 31⟩ = some .ja ∧
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 1, 31⟩ ⟨2026, 4, 1⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.KtnVergRSG.Nachpruefung
