import AustrianLawLean.ASVG.Eintreibung64
import AustrianLawLean.ASVG.Verjaehrung68
import AustrianLawLean.BAO.Einbringung222

/-!
# GSVG: Eintreibung, Sicherung und Verjährung der Beiträge (§§ 37 bis 40)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 37 (`NOR40120885`), § 38
(`NOR40120143`), § 39 (`NOR40246536`), § 40 (`NOR40178456`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht. Die
Rückforderung zu Unrecht entrichteter Beiträge (§ 41) liegt außerhalb dieses Moduls.

Zitate:
* **§ 37 Abs 3 GSVG** (`NOR40120885`): „Vor Ausstellung eines Rückstandsausweises ist der rückständige Betrag einzumahnen.“
  „binnen zwei Wochen, von der Zustellung an gerechnet“, „bei Postversand wird die Zustellung des Mahnschreibens am dritten Tag
  nach der Aufgabe zur Post vermutet.“ Abs 4: „ein Halbes vom Hundert des einzutreibenden Betrages, mindestens jedoch 1,45 €.“
* **§ 38 Abs 2 Satz 1 GSVG** (`NOR40120143`): „sind rückständige Beiträge aus dem letzten Jahr vor Bewilligung der
  Zwangsverwaltung oder Zwangsverpachtung“ „vor den rückständigen Steuern und öffentlichen Abgaben zu berichtigen“.
* **§ 39 GSVG** (`NOR40246536`): „Die Bestimmungen der §§ 232 und 233 der Bundesabgabenordnung“ sind „entsprechend anzuwenden“;
  „Gegen den Sicherstellungsauftrag ist das Rechtsmittel der Beschwerde (§ 414 ASVG) gegeben.“
* **§ 40 Abs 1 GSVG** (`NOR40178456`): „Das Recht auf Feststellung der Verpflichtung zur Zahlung von Beiträgen verjährt binnen
  drei Jahren vom Tag der Fälligkeit der Beiträge.“ Satz 2: „auf fünf Jahre, wenn der Versicherte die Erstattung einer Anmeldung
  bzw. Änderungsmeldung oder Angaben über das Versicherungsverhältnis bzw. über die Grundlagen für die Berechnung der Beiträge
  unterlassen oder unrichtige Angaben“ „gemacht hat, die er bei gehöriger Sorgfalt als unrichtig hätte erkennen müssen.“
  Abs 2 Satz 1: „verjährt binnen zwei Jahren nach Verständigung des Zahlungspflichtigen vom Ergebnis der Feststellung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. 12. 2026: `GSVG § 40`, VwGH, 35 Treffer, die ersten zwanzig gesehen; `GSVG § 37` 22 Treffer, nicht ausgewertet.
Justiz, VfGH, BVwG nicht abgefragt.

* VwGH 10. 9. 2014, Ra 2014/08/0024 (`ECLI:AT:VWGH:2014:RA2014080024.L01`): drei »bzw. - im Fall von schuldhaften
  Meldepflichtverletzungen des Versicherten - fünf« Jahre.
* VwGH 17. 12. 2014, 2012/08/0147 (`ECLI:AT:VWGH:2014:2012080147.X02`): der Lauf beginnt schon mit dem früheren Zeitpunkt, »in
  welchem der Sozialversicherungsanstalt auf Grund der Verfügbarkeit (der Daten) des Einkommensteuerbescheides eine Feststellung
  der endgültigen Beitragsgrundlage möglich gewesen wäre«.
* VwGH 4. 9. 2013, 2012/08/0049 (`ECLI:AT:VWGH:2013:2012080049.X02`): wird die Zahlungspflicht bestritten, kann von
  »"festgestellten Beitragsschulden" im Sinne des § 40 Abs 2 GSVG nicht gesprochen werden«. (`ECLI:AT:VWGH:2013:2012080049.X03`):
  die Mahnung muss rechtlich wirksam zugestellt sein.
* VwGH 13. 11. 2013, 2011/08/0214 (`ECLI:AT:VWGH:2013:2011080214.X02`): Anmeldung im Konkurs unterbricht, nach Aufhebung
  beginnt die Frist neu.

## Spannungen

### § 40 Abs 1 Satz 2: fünf Jahre nur bei Verschulden auch beim Unterlassen

**Art:** Einschränkung.
**Wortlaut:** „unterlassen oder unrichtige Angaben“ „gemacht hat, die er bei gehöriger Sorgfalt als unrichtig hätte erkennen
müssen“; die Sorgfaltsbedingung steht bei den unrichtigen Angaben.
**Rechtsprechung:** Fünf Jahre »im Fall von schuldhaften Meldepflichtverletzungen« (Ra 2014/08/0024,
`ECLI:AT:VWGH:2014:RA2014080024.L01`).
**Modell:** Beim Unterlassen ist das Verschulden eine eigene Eingabe; ist es verneint oder offen, sind fünf Jahre offen.

## Befunde

* **Drei oder fünf Jahre Feststellung, zwei Jahre Einforderung (`verjaehrung_beispiele`):** Die Verpflichtung ist nach drei Jahren
  ab Fälligkeit verjährt, nach fünf bei schuldhaft unterlassener oder erkennbar unrichtiger Angabe; die festgestellte Schuld
  nach zwei Jahren ab Verständigung.
* **Mahnung vor Rückstandsausweis, zwei Wochen Zahlungsfrist (`mahnung_beispiele`):** Der Kostenersatz ist ein halbes Prozent,
  mindestens 1,45 Euro, und darf für dieselbe Schuld nur einmal vorgeschrieben werden.

**Annahmen:** (1) Beträge in Cent. (2) Ob die Zahlungsfrist oder eine Verjährungsfrist an einem freien Tag rückt, ist offen. (3)
Ist die Insolvenz eröffnet, ist die Einforderungsverjährung offen (§ 40 Abs 2 Satz 3 verweist auf die IO).

## Nicht modelliert

@nicht-modelliert p37/abs1: Die Einbringung im Verwaltungsweg (§ 3 Abs 3 VVG) ist eine Zuständigkeit des Trägers, ohne Frist und Betrag
@nicht-modelliert p37/abs2/satz4: Darstellung im Rückstandsausweis (einheitliche Summen), keine Rechtsfolge für die Höhe
@nicht-modelliert p37/abs4/satz4: Anwaltskosten nur im Rechtsmittelverfahren; die Höhe steht in anderen Gesetzen
@nicht-modelliert p37/abs4/satz5: Die eingehobenen Kostenersätze bleiben beim Träger, keine Folge für die Versicherte
@nicht-modelliert p38/abs1: Verweis auf die Insolvenzordnung, hier nicht gerechnet

Keine Rechtsauskunft. Siehe README.

## Mutationstest

`tools/mutiere.py` (31. 12. 2026). Verblieben ist ein gleichwertiger Mutant in `feststellungNochMoeglich` (`bei 4` statt
`bei 3`, wenn drei und fünf Jahre übereinstimmen: das Ergebnis ist in der Jahreszahl monoton). `ausweisVollstaendig`,
`zustelltag`, `sicherstellung` und `rechtsmittelSicherstellung` haben keinen gültigen Mutanten.

-/

-- Modultabelle: §§ 37 bis 40 GSVG, VwGH Ra 2014/08/0024, 2012/08/0147, 2012/08/0049 | `verjaehrung_beispiele`, `mahnung_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.Eintreibung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-! ## § 37: Rückstandsausweis und Mahnung -/

/-- § 37 Abs 2 Satz 2: Enthält der Rückstandsausweis alle Angaben? Derselbe Inhalt wie nach § 64 Abs 2 ASVG
    (`ASVG.Eintreibung64.ausweisVollstaendig`).
    @key p37/abs2/satz2 -/
def ausweisVollstaendig (a : ASVG.Eintreibung64.Ausweis) : Bool := ASVG.Eintreibung64.ausweisVollstaendig a

/-- § 37 Abs 2 Satz 1 und 3, Abs 3 Satz 1: Exekutionstitel ist der vollständige Ausweis nach Mahnung; sonst sagt der Text nichts
    (`offen`, `ASVG.Eintreibung64.exekutionstitel`).
    @key p37/abs2/satz1
    @key p37/abs2/satz3
    @key p37/abs3/satz1 -/
def exekutionstitel (a : ASVG.Eintreibung64.Ausweis) (vorherGemahnt : Bool) : Wertung :=
  ASVG.Eintreibung64.exekutionstitel a vorherGemahnt

/-- § 37 Abs 3 Satz 3: Zustelltag des Mahnschreibens: nachgewiesen, sonst vermutet der dritte Tag nach Aufgabe zur Post.
    @key p37/abs3/satz3 -/
def zustelltag (aufgabe : Datum) (nachgewiesen : Option Datum) : Datum := ASVG.Eintreibung64.zustelltag aufgabe nachgewiesen

/-- § 37 Abs 3 Satz 2: Zahlung binnen zwei Wochen ab Zustellung.
    @key p37/abs3/satz2 -/
def zahlungInMahnfrist (k : Fristkalender) (zustellung tag : Datum) : Wertung :=
  ASVG.Eintreibung64.zahlungInMahnfrist k zustellung tag

/-- § 37 Abs 4 Satz 1 bis 3: Pauschalierter Kostenersatz: ein halbes Prozent des einzutreibenden Betrags, mindestens 1,45 Euro, für
    dieselbe Schuldigkeit nur einmal; `none`, wenn Auf- und Abrunden auseinanderfallen.
    @key p37/abs4/satz1
    @key p37/abs4/satz2
    @key p37/abs4/satz3 -/
def kostenersatz (betragCent : Nat) (schonVorgeschrieben : Bool) : Option Nat :=
  if schonVorgeschrieben then some 0 else ASVG.Eintreibung64.kostenersatz betragCent

/-! ## § 38: Rang bei Zwangsverwaltung -/

/-- Wie ein rückständiger Beitrag bei der Zwangsverwaltung oder -verpachtung zu berichtigen ist. -/
inductive Rang where
  /-- Vor den rückständigen Steuern und öffentlichen Abgaben. -/
  | vorAbgaben
  /-- Wie von der Liegenschaft zu entrichtende öffentliche Abgaben. -/
  | wieAbgaben
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 38 Abs 2: Rang. `ausDemBetrieb`: aus Versicherungsverhältnissen des Betriebs oder Unternehmens; `ausDemLetztenJahr`: aus dem
    letzten Jahr vor der Bewilligung; `liegenschaft`: Zwangsverwaltung einer Betriebsliegenschaft.
    @key p38/abs2/satz1
    @key p38/abs2/satz2 -/
def rang (ausDemBetrieb ausDemLetztenJahr liegenschaft : Bool) : Rang :=
  if !ausDemBetrieb then .nichtGeregelt
  else if ausDemLetztenJahr then .vorAbgaben
  else if liegenschaft then .wieAbgaben else .nichtGeregelt

/-! ## § 39: Sicherstellung -/

/-- § 39 Satz 1: §§ 232 und 233 BAO mit dem Versicherungsträger statt der Abgabenbehörde (`BAO.Einbringung222.sicherstellung`).
    @key p39/t1/satz1 -/
def sicherstellung (l : BAO.Einbringung222.Lage232) : BAO.Nachsicht235.Ausgang := BAO.Einbringung222.sicherstellung l

/-- Rechtsmittel gegen den Sicherstellungsauftrag. -/
inductive Rechtsmittel where
  /-- Beschwerde nach § 414 ASVG. -/
  | beschwerde
  deriving DecidableEq, Repr

/-- § 39 Satz 2: Beschwerde.
    @key p39/t1/satz2 -/
def rechtsmittelSicherstellung : Rechtsmittel := .beschwerde

/-! ## § 40: Verjährung -/

/-- Was der Versicherte bei Meldung oder Angaben getan hat. -/
inductive Angaben where
  | ordnungsgemaess
  /-- Meldung oder Angaben unterlassen; `verschuldet` nach der Rechtsprechung. -/
  | unterlassen (verschuldet : Wertung)
  /-- Unrichtige Angaben; `erkennbar`: bei gehöriger Sorgfalt als unrichtig erkennbar. -/
  | unrichtig (erkennbar : Wertung)
  deriving DecidableEq, Repr

/-- § 40 Abs 1 Satz 1 und 2: Jahre der Feststellungsverjährung: drei, fünf bei unterlassener Meldung oder Angabe (nach der
    Rechtsprechung nur schuldhaft) oder erkennbar unrichtiger Angabe; `none`, wenn offen.
    @key p40/abs1/satz1
    @key p40/abs1/satz2 -/
def feststellungsJahre : Angaben → Option Nat
  | .ordnungsgemaess => some 3
  | .unterlassen w => match w with
    | .ja => some 5
    | .nein => none
    | .offen => none
  | .unrichtig w => match w with
    | .ja => some 5
    | .nein => some 3
    | .offen => none

/-- Beginn der Feststellungsverjährung: die Fälligkeit; ist der früheste Zeitpunkt der möglichen Feststellung früher, dieser
    (2012/08/0147). -/
def fristbeginn (faellig : Datum) (fruehestMoeglich : Option Datum) : Datum :=
  match fruehestMoeglich with
  | some f => if f.lt faellig then f else faellig
  | none => faellig

/-- § 40 Abs 1: Kann die Verpflichtung am Tag `tag` noch festgestellt werden? Mit Unterbrechung durch eine zur Kenntnis gebrachte
    Maßnahme (Satz 3) und Hemmung während eines anhängigen Verfahrens (Satz 4), Fristende wie `ASVG.Verjaehrung68.fristende`. Ist
    die Jahreszahl offen, gilt das Ergebnis, wenn drei und fünf Jahre übereinstimmen.
    @key p40/abs1/satz3
    @key p40/abs1/satz4 -/
def feststellungNochMoeglich (k : Fristkalender) (beginn : Datum) (a : Angaben) (unterbrechung : Option Datum)
    (hemmung : Option (Datum × Option Datum)) (tag : Datum) : Wertung :=
  let bei (j : Nat) : Wertung :=
    match ASVG.Verjaehrung68.fristende beginn j unterbrechung hemmung with
    | none => .ja
    | some e => inFristVerschiebungOffen k e tag
  match feststellungsJahre a with
  | some j => bei j
  | none => if bei 3 = bei 5 then bei 3 else .offen

/-- § 40 Abs 2: Kann die festgestellte Schuld noch eingefordert werden? Nur eine festgestellte (nicht bestrittene) Schuld läuft;
    zwei Jahre ab Verständigung, unterbrochen durch Hereinbringungsmaßnahme (zugestellte Mahnung), gehemmt durch Zahlungserleichterung
    oder bis zum Ende der Verlassenschaft (§ 35c, als Hemmung anzugeben); bei Insolvenz offen. Ist die Schuld nicht festgestellt,
    ist die Einforderung nicht verjährt, aber auch nicht möglich (`offen`).
    @key p40/abs2/satz1
    @key p40/abs2/satz2
    @key p40/abs2/satz3 -/
def einforderungNochMoeglich (k : Fristkalender) (festgestellt : Bool) (verstaendigung : Datum) (massnahme : Option Datum)
    (hemmung : Option (Datum × Option Datum)) (insolvenzEroeffnet : Bool) (tag : Datum) : Wertung :=
  if !festgestellt then .offen
  else ASVG.Verjaehrung68.einforderungNochMoeglich k verstaendigung massnahme hemmung insolvenzEroeffnet tag

/-- § 40 Abs 3: Innerhalb von 30 Jahren nach der grundbücherlichen Eintragung kann gegen das Pfandrecht die Verjährung nicht
    eingewendet werden.
    @key p40/abs3 -/
def einredeGegenPfandrechtAusgeschlossen (k : Fristkalender) (eintragung geltendmachung : Datum) : Wertung :=
  ASVG.Verjaehrung68.einredeGegenPfandrechtAusgeschlossen k eintragung geltendmachung

/-- Befund: Drei Jahre ab Fälligkeit, fünf bei schuldhaft unterlassener oder erkennbar unrichtiger Angabe; offen dazwischen, wenn das
    Verschulden nicht feststeht. Die Einforderung verjährt zwei Jahre nach Verständigung. -/
theorem verjaehrung_beispiele :
    feststellungNochMoeglich (argKalender .offen) ⟨2023, 5, 31⟩ .ordnungsgemaess none none ⟨2026, 5, 29⟩ = .ja ∧
    feststellungNochMoeglich (argKalender .offen) ⟨2023, 5, 31⟩ .ordnungsgemaess none none ⟨2026, 6, 30⟩ = .nein ∧
    feststellungNochMoeglich (argKalender .offen) ⟨2023, 5, 31⟩ (.unterlassen .ja) none none ⟨2027, 6, 30⟩ = .ja ∧
    feststellungNochMoeglich (argKalender .offen) ⟨2023, 5, 31⟩ (.unterlassen .offen) none none ⟨2027, 6, 30⟩ = .offen ∧
    feststellungNochMoeglich (argKalender .offen) ⟨2023, 5, 31⟩ (.unterlassen .nein) none none ⟨2025, 6, 30⟩ = .ja ∧
    feststellungNochMoeglich (argKalender .offen) ⟨2023, 5, 31⟩ .ordnungsgemaess (some ⟨2026, 3, 1⟩) none ⟨2027, 6, 30⟩ = .ja ∧
    einforderungNochMoeglich (argKalender .offen) true ⟨2025, 5, 7⟩ none none false ⟨2027, 5, 7⟩ = .ja ∧
    einforderungNochMoeglich (argKalender .offen) true ⟨2025, 5, 7⟩ none none false ⟨2027, 6, 1⟩ = .nein ∧
    einforderungNochMoeglich (argKalender .offen) false ⟨2025, 5, 7⟩ none none false ⟨2025, 6, 1⟩ = .offen ∧
    einforderungNochMoeglich (argKalender .offen) true ⟨2025, 5, 7⟩ none none true ⟨2025, 6, 1⟩ = .offen := by
  decide +kernel

example : feststellungsJahre .ordnungsgemaess = some 3 ∧ feststellungsJahre (.unterlassen .ja) = some 5 ∧
    feststellungsJahre (.unterlassen .nein) = none ∧ feststellungsJahre (.unrichtig .ja) = some 5 ∧
    feststellungsJahre (.unrichtig .nein) = some 3 ∧ feststellungsJahre (.unrichtig .offen) = none ∧
    fristbeginn ⟨2027, 8, 31⟩ (some ⟨2026, 11, 30⟩) = ⟨2026, 11, 30⟩ ∧ fristbeginn ⟨2027, 8, 31⟩ (some ⟨2028, 1, 1⟩) = ⟨2027, 8, 31⟩ ∧
    fristbeginn ⟨2027, 8, 31⟩ none = ⟨2027, 8, 31⟩ := by decide

example : einredeGegenPfandrechtAusgeschlossen (argKalender .offen) ⟨2000, 3, 1⟩ ⟨2030, 3, 1⟩ = .ja ∧
    einredeGegenPfandrechtAusgeschlossen (argKalender .offen) ⟨2000, 3, 1⟩ ⟨2030, 6, 1⟩ = .nein := by decide +kernel

/-- Befund: Zustellung vermutet am dritten Tag, zwei Wochen zu zahlen, Kostenersatz nur einmal. -/
theorem mahnung_beispiele :
    zustelltag ⟨2027, 3, 1⟩ none = ⟨2027, 3, 4⟩ ∧ zustelltag ⟨2027, 3, 1⟩ (some ⟨2027, 3, 8⟩) = ⟨2027, 3, 8⟩ ∧
    zahlungInMahnfrist (argKalender .offen) ⟨2027, 3, 4⟩ ⟨2027, 3, 18⟩ = .ja ∧
    zahlungInMahnfrist (argKalender .offen) ⟨2027, 3, 4⟩ ⟨2027, 3, 19⟩ = .nein ∧
    kostenersatz 100000 false = some 500 ∧ kostenersatz 100 false = some 145 ∧ kostenersatz 100001 false = none ∧
    kostenersatz 100000 true = some 0 := by
  decide +kernel

example : ausweisVollstaendig ⟨true, true, true, true, false, false, true⟩ = true ∧
    ausweisVollstaendig ⟨true, true, true, true, true, false, true⟩ = false ∧
    exekutionstitel ⟨true, true, true, true, false, false, true⟩ true = .ja ∧
    exekutionstitel ⟨true, true, true, true, false, false, true⟩ false = .offen ∧
    rang true true false = .vorAbgaben ∧ rang true false true = .wieAbgaben ∧ rang true false false = .nichtGeregelt ∧
    rang false true true = .nichtGeregelt ∧ rechtsmittelSicherstellung = .beschwerde := by decide

example : (sicherstellung ⟨true, false, false, .ja⟩) = BAO.Einbringung222.sicherstellung ⟨true, false, false, .ja⟩ := rfl

/-- Ein noch laufendes Verfahren hemmt; steht das Verschulden nicht fest, ist im vierten Jahr offen und im sechsten verjährt. -/
example : feststellungNochMoeglich (argKalender .offen) ⟨2023, 5, 31⟩ .ordnungsgemaess none (some (⟨2026, 1, 1⟩, none)) ⟨2040, 1, 1⟩
      = .ja ∧
    feststellungNochMoeglich (argKalender .offen) ⟨2023, 5, 31⟩ (.unterlassen .offen) none none ⟨2027, 1, 15⟩ = .offen ∧
    feststellungNochMoeglich (argKalender .offen) ⟨2023, 5, 31⟩ (.unterlassen .offen) none none ⟨2029, 1, 15⟩ = .nein := by
  decide +kernel

end AustrianLawLean.GSVG.Eintreibung
