import AustrianLawLean.ASVG.Leistungszustaendigkeit126

/-!
# Beamten-Kranken- und Unfallversicherung: Erkrankung im Ausland und Kostenerstattung (§§ 58 bis 61 B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967:
§ 58 (`NOR40094920`), § 59 (`NOR40230083`), § 60 (`NOR40071324`), § 60a (`NOR40062247`), § 61 (`NOR12095534`).

Zitate:
* **§ 58 Abs 1 Satz 1:** „so erhält sie für die Dauer des Auslandsaufenthaltes die ihr nach diesem Bundesgesetz zustehenden Leistungen vom Dienstgeber.“
* **§ 58 Abs 2:** „Der Dienstgeber hat binnen einem Monat den Eintritt des Versicherungsfalles der Versicherungsanstalt mitzuteilen;“
* **§ 59 Abs 1 Satz 1:** „in der Höhe des Betrages, der bei Inanspruchnahme der entsprechenden Vertragspartner aufzuwenden gewesen wäre.“
* **§ 59 Abs 2:** „Die Erstattung von Kosten der Krankenbehandlung ist ausgeschlossen, wenn der Anspruchsberechtigte in demselben Versicherungsfall einen Vertragspartner oder eine eigene Einrichtung (Vertragseinrichtung) der Versicherungsanstalt in Anspruch nimmt.“
* **§ 60 Satz 2:** „Die Kostenerstattung ist um den Betrag zu vermindern, der vom Versicherten als Behandlungsbeitrag (§ 63 Abs. 4) bei Inanspruchnahme der ärztlichen Hilfe als Sachleistung zu leisten gewesen wäre.“
* **§ 61 Satz 2:** „Die Höhe der baren Leistungen darf 80 v. H. der dem Versicherten tatsächlich erwachsenen Kosten nicht überschreiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "B-KUVG §59"` (OGH 5 Rechtssätze, VwGH 0); §§ 58, 60, 60a und 61 nicht abgefragt.
* **OGH RS0126108 (ECLI:AT:OGH0002:2010:RS0126108):** »§ 59 Abs 1 B‑KUVG scheidet als Anspruchsgrundlage aus, wenn Kostenerstattung für eine Behandlung begehrt wird, die nicht von einem Vertragspartner des Krankenversicherungsträgers erbracht hätte werden können.« Eigene Eingabe `vertragspartnerKoenntenErbringen`.
* **OGH RS0131108 (ECLI:AT:OGH0002:2016:RS0131108):** »Der Kostenersatzanspruch für die Leistung eines Wahlarztes ist auch daran gebunden, dass dieser nach dem ÄrzteG zulässigerweise als Wahlarzt tätig sein kann.« Eigene Eingabe `arztDarfTaetigSein`.
* **OGH RS0103537 (ECLI:AT:OGH0002:1996:RS0103537):** zur Einordnung selbständiger Psychotherapeuten als keine entsprechenden Vertragspartner im Sinne des § 59 Abs 1; nicht eigens modelliert.

## Befunde

* **Ein Wahlarzt kostet im B-KUVG nicht 80 vom Hundert: ersetzt wird der volle Betrag des Vertragstarifs, abzüglich Behandlungsbeitrag oder Rezeptgebühr (`bkuvg_ersatz_voller_tarif`).** Das ASVG ersetzt dagegen 80 vom Hundert (§ 131).

## Annahmen

* Bei § 59 Abs 1 erstattet die Anstalt höchstens die tatsächlichen Kosten: Liegen sie unter dem Vertragstarif, ist die Höhe offen (der Wortlaut sagt „Ersatz der Kosten“ und nennt als Höhe den Tarif).
* Der Behandlungsbeitrag und die Rezeptgebühr sind die als Sachleistung fälligen Beträge (Eingabe).
* Die 80 vom Hundert des § 61 werden auf Cent abgerundet (Lesart).

## Nicht modelliert

* Die Höhe der Satzungsbeträge (§ 59 Abs 1 Satz 2, Abs 3, § 60 Satz 3, § 60a, § 61) und die Pflicht, die weitere Behandlung bald an Vertragspartner zu verlegen (§ 59 Abs 3 Satz 5).
* Die Vereinbarung über Pauschbeträge (§ 58 Abs 4).

## Mutationsprüfung

39 gültige Mutanten, alle getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 58 bis 61 B-KUVG (Erkrankung im Ausland, Kostenerstattung, vertragsloser Zustand), OGH RS0126108, RS0131108, RS0103537 | `bkuvg_ersatz_voller_tarif`, `bkuvg_ersatz_ausgeschlossen_bei_vertragspartner`, `bkuvg_meldung_ein_monat`

namespace AustrianLawLean.BKUVG.Kostenerstattung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Erkrankung im Ausland (§ 58) -/

/-- § 58 Abs 1 Satz 1 und 2: Leistet der Dienstgeber? Pflichtversicherte im dienstlichen Auftrag im Ausland; Angehörige, wenn sie sich aus einem der Gründe des § 56 Abs 1 Z 1 oder 2 dort aufhalten.
    `pflichtversichert`, `dienstlichImAusland` beziehen sich auf die versicherte Person.
    @key p58/abs1/satz1
    @key p58/abs1/satz2 -/
def dienstgeberLeistet (pflichtversichert dienstlichImAusland angehoeriger grundNach56Z1oder2 : Wertung) : Wertung :=
  und (und pflichtversichert dienstlichImAusland) (oder (nicht angehoeriger) grundNach56Z1oder2)

/-- § 58 Abs 1 Satz 3: Läuft das Entgelt weiter, schuldet der Dienstgeber nur Sachleistungen.
    @key p58/abs1/satz3 -/
def vomDienstgeberGeschuldet (art : ASVG.Leistungszustaendigkeit126.Leistungsart) (entgeltLaeuftWeiter : Bool) : Bool :=
  ASVG.Leistungszustaendigkeit126.vomDienstgeberGeschuldet art entgeltLaeuftWeiter

/-- § 58 Abs 2: Meldung des Versicherungsfalls durch den Dienstgeber binnen einem Monat.
    @key p58/abs2 -/
def meldungRechtzeitig (eintritt tag : Datum) : Wertung := ASVG.Leistungszustaendigkeit126.meldungRechtzeitig eintritt tag

/-- § 58 Abs 3 Satz 1: Die Anstalt erstattet dem Dienstgeber höchstens die Kosten, die ihr bei Inanspruchnahme im Inland erwachsen wären (Cent).
    @key p58/abs3/satz1
    @nicht-modelliert p58/abs3/satz2: Pflegekostenzuschuss nach § 68a, dort geregelt
    @nicht-modelliert p58/abs4/satz1: Vereinbarung über Pauschbeträge, Vertragsinhalt
    @nicht-modelliert p58/abs4/satz2: Inhalt dieser Vereinbarung, Vertragsinhalt -/
def dienstgeberErstattung (kosten inlandKosten : Nat) : Nat := min kosten inlandKosten

/-! ## Kostenerstattung (§ 59) -/

/-- Ergebnis der Kostenerstattung. -/
inductive Erstattung where
  | betrag (cent : Nat)
  /-- Ausgeschlossen (§ 59 Abs 2 oder fehlende Berechtigung). -/
  | ausgeschlossen
  /-- Nicht nach § 59 Abs 1, sondern § 60a. -/
  | nichtNachAbs1
  | offen
  deriving DecidableEq, Repr

/-- § 59 Abs 1 Satz 1 und 4, Abs 2 und 4: Ersatz bei anderweitiger Krankenbehandlung: der Betrag, den der Vertragspartner gekostet hätte (`tarif`), ohne Behandlungsbeitrag oder Rezeptgebühr (`abzug`).
    `vertragspartnerImSelbenFall`: Abs 2; `vertragspartnerKoenntenErbringen`: RS0126108; `arztDarfTaetigSein`: Abs 4 und RS0131108. Liegen die Kosten unter dem Tarif, offen.
    @key p59/abs1/satz1
    @key p59/abs1/satz4
    @key p59/abs2
    @key p59/abs4
    @nicht-modelliert p59/abs1/satz2: Anstaltspflege außerhalb der allgemeinen Gebührenklasse nach der Satzung, Betrag dort
    @nicht-modelliert p59/abs1/satz3: Bedachtnahme auf die Leistungsfähigkeit bei der Satzung, Ermessen -/
def kostenersatz (arztDarfTaetigSein vertragspartnerImSelbenFall vertragspartnerKoenntenErbringen : Bool) (kosten tarif abzug : Nat) : Erstattung :=
  if !arztDarfTaetigSein then .ausgeschlossen
  else if vertragspartnerImSelbenFall then .ausgeschlossen
  else if !vertragspartnerKoenntenErbringen then .nichtNachAbs1
  else if kosten < tarif then .offen
  else .betrag (tarif - abzug)

/-- § 59 Abs 3: Ohne eigene Einrichtung oder bei Unfall, plötzlicher Erkrankung und Ähnlichem im Inland darf die nächste geeignete Einrichtung genutzt werden; ersetzt wird der in der Satzung
    festgesetzte Ersatz für die tatsächlichen Kosten, vermindert um Behandlungsbeitrag oder Rezeptgebühr (`none`: die Satzung ist nicht bekannt).
    @key p59/abs3/satz1
    @key p59/abs3/satz2
    @key p59/abs3/satz3
    @key p59/abs3/satz4
    @nicht-modelliert p59/abs3/satz5: Pflicht, bald an Vertragspartner zu verlegen, wenn ohne Gefahr möglich; Folge ist kein neuer Anspruch -/
def ersatzNaechsteEinrichtung (keineEigeneEinrichtung unfallOderPloetzlich : Bool) (satzungsErsatz : Option Nat) (abzug : Nat) : Erstattung :=
  if keineEigeneEinrichtung || unfallOderPloetzlich then
    match satzungsErsatz with
    | some s => .betrag (s - abzug)
    | none => .offen
  else .nichtNachAbs1

/-! ## Vertragsloser Zustand (§§ 60, 60a) -/

/-- § 60: Fehlen Verträge mit Ärzten, Zahnärzten oder Gruppenpraxen, ersetzt die Anstalt den Betrag, der vor dem vertragslosen Zustand beim Wahlarzt gebührt hätte (`frueherWahl`), ohne Behandlungsbeitrag;
    die Satzung kann erhöhen (`satzungErhoehung`, Cent).
    @key p60/t1/satz1
    @key p60/t1/satz2
    @key p60/t1/satz3 -/
def ersatzVertragslos (frueherWahl behandlungsbeitrag satzungErhoehung : Nat) : Nat := frueherWahl - behandlungsbeitrag + satzungErhoehung

/-- § 60a Abs 1: Sonstige Vertragspartner ohne Vertrag: ohne jede Verträge für die Berufsgruppe die Zuschüsse der Satzung (`none`: Betrag nicht bekannt), sonst wie § 60.
    @key p60a/abs1/satz1
    @key p60a/abs1/satz2 -/
def zuschussVertragslos (keineVertraegeDerBerufsgruppe : Bool) (satzungZuschuss : Option Nat) (wie60 : Nat) : Option Nat :=
  if keineVertraegeDerBerufsgruppe then satzungZuschuss else some wie60

/-- § 60a Abs 2 Satz 1: Für die ambulante Tumorbestrahlung mit Protonen oder Kohlenstoffionen ist ein Zuschuss festzusetzen.
    @key p60a/abs2/satz1
    @nicht-modelliert p60a/abs2/satz2: Höhe nach der durchschnittlichen Kostentragung ausländischer Träger im EWR, Beurteilung der Satzung -/
def zuschussFestzusetzen (alsKrankenbehandlung ambulant protonenOderKohlenstoffionen : Bool) : Bool := alsKrankenbehandlung && ambulant && protonenOderKohlenstoffionen

/-! ## Bare Leistungen (§ 61) -/

/-- § 61: Kann die Anstalt statt Sachleistungen bare Leistungen gewähren? Nur wenn die Satzung es bestimmt und die Bezüge den Satzungsbetrag überschreiten.
    @key p61/t1/satz1 -/
def bareStattSach (satzungBestimmt : Bool) (bezuege grenze : Nat) : Bool := satzungBestimmt && decide (grenze < bezuege)

/-- § 61 Satz 2: Höchstens 80 vom Hundert der tatsächlichen Kosten (Cent, abgerundet).
    @key p61/t1/satz2 -/
def bareHoechstens (kosten : Nat) : Nat := kosten * 80 / 100

/-! ## Sätze und Beispiele -/

/-- Beim Wahlarzt ersetzt die BVAEB den vollen Vertragstarif, nicht nur 80 vom Hundert, vermindert um den Behandlungsbeitrag. -/
theorem bkuvg_ersatz_voller_tarif :
    kostenersatz true false true 12000 10000 2000 = .betrag 8000 ∧ kostenersatz true false true 10000 10000 0 = .betrag 10000 ∧
    kostenersatz true false true 9999 10000 0 = .offen := by decide

/-- Wer im selben Versicherungsfall einen Vertragspartner nutzt, bekommt keine Kosten erstattet. -/
theorem bkuvg_ersatz_ausgeschlossen_bei_vertragspartner :
    kostenersatz true true true 12000 10000 0 = .ausgeschlossen ∧ kostenersatz false false true 12000 10000 0 = .ausgeschlossen ∧
    kostenersatz true false false 12000 10000 0 = .nichtNachAbs1 := by decide

theorem bkuvg_naechste_einrichtung_beispiele :
    ersatzNaechsteEinrichtung true false (some 9000) 1000 = .betrag 8000 ∧ ersatzNaechsteEinrichtung false true (some 9000) 0 = .betrag 9000 ∧
    ersatzNaechsteEinrichtung false false (some 9000) 0 = .nichtNachAbs1 ∧ ersatzNaechsteEinrichtung true false none 0 = .offen := by decide

theorem bkuvg_vertragslos_beispiele :
    ersatzVertragslos 10000 2000 500 = 8500 ∧ zuschussVertragslos true (some 3000) 8000 = some 3000 ∧ zuschussVertragslos false (some 3000) 8000 = some 8000 ∧
    zuschussVertragslos true none 8000 = none ∧ zuschussFestzusetzen true true true = true ∧ zuschussFestzusetzen false true true = false ∧
    zuschussFestzusetzen true false true = false ∧ zuschussFestzusetzen true true false = false := by decide

theorem bkuvg_bare_leistung_beispiele :
    bareStattSach true 500001 500000 = true ∧ bareStattSach true 500000 500000 = false ∧ bareStattSach false 900000 500000 = false ∧
    bareHoechstens 100000 = 80000 ∧ bareHoechstens 999 = 799 := by decide

theorem bkuvg_dienstgeber_beispiele :
    dienstgeberLeistet ja ja nein nein = ja ∧ dienstgeberLeistet ja ja ja ja = ja ∧ dienstgeberLeistet ja ja ja nein = nein ∧
    dienstgeberLeistet ja nein nein nein = nein ∧ dienstgeberLeistet nein ja nein nein = nein ∧ dienstgeberLeistet ja offen nein nein = offen ∧
    vomDienstgeberGeschuldet .sach true = true ∧ vomDienstgeberGeschuldet .bar true = false ∧ vomDienstgeberGeschuldet .bar false = true ∧
    dienstgeberErstattung 5000 4000 = 4000 ∧ dienstgeberErstattung 3000 4000 = 3000 := by decide

/-- Der Dienstgeber meldet den Versicherungsfall binnen einem Monat. -/
theorem bkuvg_meldung_ein_monat :
    meldungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 4, 2⟩ = ja ∧ meldungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 4, 3⟩ = nein := by decide +kernel

end AustrianLawLean.BKUVG.Kostenerstattung
