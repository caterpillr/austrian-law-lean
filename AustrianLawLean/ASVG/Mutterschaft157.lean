import AustrianLawLean.ASVG.Wochengeld
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Leistungen aus der Mutterschaft, Sonderwochengeld und Ruhen (§§ 157 bis 168, Ergänzung zu §§ 162, 163, 166 ASVG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 157 (`NOR40178777`), § 158
(`NOR40263013`), § 159 (`NOR40264348`), § 160 (`NOR12093647`), § 161 (`NOR40178778`), § 162 (`NOR40262585`), § 163 (`NOR40262586`),
§ 166 (`NOR40154278`), § 167 (`NOR12093654`), § 168 (`NOR40262584`). Dauer und Höhe des Wochengeldes und das Ruhen nach Fortbezug
rechnet `ASVG/Wochengeld`; hier folgen die weiteren Absätze. Das Sonderwochengeld (§ 163) und § 158 Abs 5 gelten, wenn der Zeitpunkt nach
§ 120 Z 3 nach dem 31. August 2022 liegt (§ 800 Abs 1 ASVG).

Zitate:
* **§ 158 Abs 3 ASVG:** „Die Leistungen im Falle der Mutterschaft für die Ehegattin eines Versicherten werden auch nach Auflösung der Ehe
  durch Tod des Versicherten, Aufhebung oder Scheidung sowie nach Nichtigerklärung der Ehe gewährt, wenn die Entbindung vor dem Ablauf
  des 302. Tages nach der Auflösung oder Nichtigerklärung der Ehe stattfindet.“
* **§ 158 Abs 6 ASVG:** „Hebammenbeistand nach § 159 ist über die Bestimmungen des § 157 hinaus zu gewähren, wenn eine Fehlgeburt nach
  Vollendung der 18. Schwangerschaftswoche eintritt.“
* **§ 161 Abs 1 ASVG:** „Für die Entbindung ist Pflege in einer Krankenanstalt längstens für zehn Tage zu gewähren;“
* **§ 161 Abs 2 ASVG:** „Zeiten einer Pflege nach Abs. 1 sind auf die Höchstdauer des Krankengeldanspruches (§ 139) nicht anzurechnen.“
* **§ 162 Abs 5 Z 3 ASVG:** „Teilversicherte nach § 8 Abs. 1 Z 1 lit. f außer jene, die aufgrund der dem Kinderbetreuungsgeld-Bezug
  zugrundeliegenden Entbindung Anspruch auf Wochengeld hatten“
* **§ 163 Abs 1 ASVG:** „Sonderwochengeld gebührt Personen, die sich zum in § 120 Z 3 festgelegten Zeitpunkt in einer Karenz nach dem
  MSchG oder nach vergleichbaren österreichischen Rechtsvorschriften befinden und keinen Anspruch auf Wochengeld nach § 162 haben,“
* **§ 166 Abs 1 Z 3 ASVG:** „solange die Versicherte während des Anspruches auf Wochengeld eine Erwerbstätigkeit ausübt, in der Höhe des
  aus dieser Erwerbstätigkeit erzielten Einkommens;“
* **§ 167 ASVG:** „so ist dieses bis zum Ablauf der gesetzlichen Höchstdauer an denjenigen weiterzuzahlen, der für den Unterhalt des
  Kindes sorgt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 28. Dezember 2026 (‚ASVG §157‘: 1 Treffer, ‚§159‘: 1 Treffer, beide gelesen; ‚§158‘, ‚§160‘, ‚§161‘, ‚§167‘,
‚§168‘: 0 Treffer unter der Norm, ohne Suchworte und Volltext). Zu §§ 162 bis 166 siehe `ASVG/Wochengeld`. VwGH und VfGH nicht abgefragt.
* **OGH RS0111539** (`ECLI:AT:OGH0002:1999:RS0111539`): »Es besteht kein Anspruch auf Leistungen aus dem Versicherungsfall der Mutterschaft, wenn die Mutter bloß zur Zeit der Entbindung, nicht aber zur Zeit des Eintrittes des Versicherungsfalles nach § 120 Abs 1 Z 3 ASVG versichert war.«
* **OGH RS0109553** (`ECLI:AT:OGH0002:1998:RS0109553`): »Ebenso wie eine Wöchnerin für die Zeit der Unterbringung in einer Krankenanstalt ärztlichen Beistand, Heilmittel und Heilbehelfe nicht neben den Kosten der Anstaltsunterbringung begehren kann, kann sie nicht die Kosten der Beiziehung einer Hebamme gesondert begehren.«

## Befunde

* **Scheidung (`asvg_302_tage`):** Die Ehegattin eines Versicherten behält die Mutterschaftsleistungen, wenn die Entbindung vor Ablauf
  des 302. Tages nach Auflösung der Ehe stattfindet; der 302. Tag zählt mit. Für eingetragene Partnerinnen sagt Abs 3 nichts.
* **Fehlgeburt (`asvg_hebamme_ab_18_wochen`):** Hebammenbeistand nach Vollendung der 18. Schwangerschaftswoche, über § 157 hinaus.
* **Spital zur Entbindung (`asvg_entbindung_zehn_tage`):** Höchstens zehn Tage; danach richtet sich die Pflege nach den Regeln für
  die Krankheit.

## Annahmen und Lesarten

* Der 302. Tag zählt nach der Auflösung: Tag 1 ist der Tag nach der Auflösung.
* ‚Vollendung der 18. Schwangerschaftswoche‘ wird in vollen Wochen (7 Tage) gezählt.

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p158/abs1/satz1: Grundverweis auf die Leistungen des § 117 Z 4; Voraussetzungen in den folgenden Bestimmungen.
* @nicht-modelliert 10008147/p158/abs1/satz2: Anmerkung über den aufgehobenen Abs 2.
* @nicht-modelliert 10008147/p159/t1/satz1: Entsprechende Anwendung der §§ 134 und 135, siehe `ASVG/Krankenbehandlung133`.
* @nicht-modelliert 10008147/p158/abs4/satz1: Nur einmalige Gewährung bei mehreren Ansprüchen: wer sie zuerst in Anspruch nimmt, ist Tatsache.
* @nicht-modelliert 10008147/p158/abs4/satz2: Zuständigkeit des zuerst in Anspruch genommenen Trägers.
* @nicht-modelliert 10008147/p160/abs1: Verweis auf §§ 136 und 137, siehe `ASVG/Heilbehelfe137` und `ASVG/Rezeptgebuehr`.
* @nicht-modelliert 10008147/p160/abs2: Freiwillige Beistellung von Pflegebehelfen.
* @nicht-modelliert 10008147/p162/abs1/satz4: Anspruch bei Beschäftigungsverbot nach § 13a Abs 5 Tabakgesetz; Verbot nicht modelliert.
* @nicht-modelliert 10008147/p162/abs2/satz1: Berechnungsgrundlage der Frist nach ärztlichem Zeugnis; Dauer siehe `ASVG/Wochengeld`.
* @nicht-modelliert 10008147/p162/abs3/satz2: Berechnung des Nettos freier Dienstnehmerinnen nach § 21 Abs 3 AlVG.
* @nicht-modelliert 10008147/p162/abs3/satz3: Fiktion des Zeitpunkts bei Verdienst nur im Eintrittsmonat; Verteilung des Verdiensts nicht gerechnet.
* @nicht-modelliert 10008147/p162/abs3/satz4: Ersatzverdienst bei Kinderbetreuungsgeld- oder AlVG-Zeiten.
* @nicht-modelliert 10008147/p162/abs3/satz5: Günstigerer Beitragszeitraum nach Lehrverhältnis.
* @nicht-modelliert 10008147/p162/abs3/s1/satz3: Günstigerer Zeitraum in den Fällen des § 122 Abs 3.
* @nicht-modelliert 10008147/p162/abs3a/s1: Ermittlung der Bemessungsgrundlage beim Sonderwochengeld-Vergleich.
* @nicht-modelliert 10008147/p162/abs3b/s1: Jährliche Vervielfachung des Betrags der Z 1; die Beträge 2026 und 2027 in `ASVG/Wochengeld`.
* @nicht-modelliert 10008147/p162/abs3b/satz1: Einleitung der Abweichung; Ziffern in `ASVG/Wochengeld`.
* @nicht-modelliert 10008147/p162/abs3b/z2/satz2: Anmerkung über die aufgehobene Z 3.
* @nicht-modelliert 10008147/p162/abs5/z3/satz2: Anmerkung mit den Beträgen je Jahr.
* @nicht-modelliert 10008147/p163/abs4: Zuständiger Träger.
* @nicht-modelliert 10008147/p163/abs3/satz4: Entsprechende Anwendung der §§ 166 und 167.
* @nicht-modelliert 10008147/p166/abs1/z2/satz3: Entsprechende Geltung des § 143 Abs 1 Z 3 letzter Satz und Abs 5, siehe `ASVG/KrankengeldLuecken138`.
* @nicht-modelliert 10008147/p166/abs2/satz2: Anmerkung über den aufgehobenen Abs 3.
* @nicht-modelliert 10008147/p168/t1: Lastentragung der Krankenversicherung; Geldfluss.
-/

-- Modultabelle: §§ 157 bis 168 ASVG (Mutterschaft, Sonderwochengeld, Ruhen), OGH RS0111539, RS0109553 | `asvg_302_tage`, `asvg_hebamme_ab_18_wochen`, `asvg_entbindung_zehn_tage`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Mutterschaft157

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 157: Der Versicherungsfall umfasst Schwangerschaft ab Eintritt, Entbindung und Folgen, soweit diese nicht Krankheit oder
    Arbeitsunfähigkeit infolge Krankheit sind.
    @key 10008147/p157/t1 -/
def folgeZaehltZurMutterschaft (abEintritt krankheitOderArbeitsunfaehigkeit : Bool) : Bool :=
  abEintritt && !krankheitOderArbeitsunfaehigkeit

theorem asvg_folge_als_krankheit : folgeZaehltZurMutterschaft true true = false ∧ folgeZaehltZurMutterschaft true false = true ∧
    folgeZaehltZurMutterschaft false false = false := by decide

/-- § 158 Abs 3: Leistungen für die Ehegattin auch nach Auflösung oder Nichtigerklärung der Ehe, wenn die Entbindung vor dem Ablauf des
    302. Tages danach stattfindet (der 302. Tag zählt mit). `eingetragenePartnerin`: Abs 3 nennt nur die Ehegattin, dazu `offen`.
    @key 10008147/p158/abs3 -/
def nachAufloesung (eingetragenePartnerin : Bool) (aufloesung entbindung : Datum) : Wertung :=
  if eingetragenePartnerin then offen
  else ofBool (decide (entbindung.toTag ≤ aufloesung.toTag + 302))

theorem asvg_302_tage :
    nachAufloesung false ⟨2026, 1, 1⟩ ⟨2026, 10, 30⟩ = ja ∧ nachAufloesung false ⟨2026, 1, 1⟩ ⟨2026, 10, 31⟩ = nein ∧
    nachAufloesung true ⟨2026, 1, 1⟩ ⟨2026, 5, 1⟩ = offen := by decide +kernel

/-- § 158 Abs 5: Für Teilversicherte nach § 8 Abs 1 Z 1 lit h sind die Leistungen der §§ 159 bis 161 auch dann zu gewähren, wenn der
    Zeitpunkt nach § 120 Z 3 (`eintritt`) vor Beginn der Teilversicherung lag. Die Fassung gilt, wenn der Zeitpunkt nach dem 31. August
    2022 eintrat (§ 800 Abs 1). Abs 5 gewährt nur; für andere Personen, andere Leistungen und frühere Zeitpunkte sagt er nichts
    (`offen`).
    @key 10008147/p158/abs5 -/
def leistungenTrotzFruehemEintritt (teilversichertLitH paragraph159Bis161 eintrittVorBeginn : Bool) (eintritt : Datum) : Wertung :=
  if eintrittVorBeginn && teilversichertLitH && paragraph159Bis161 && (⟨2022, 8, 31⟩ : Datum).lt eintritt then ja else offen

theorem asvg_lit_h_auch_bei_fruehem_eintritt :
    leistungenTrotzFruehemEintritt true true true ⟨2022, 9, 1⟩ = ja ∧ leistungenTrotzFruehemEintritt true true true ⟨2022, 8, 31⟩ = offen ∧
    leistungenTrotzFruehemEintritt true false true ⟨2026, 1, 1⟩ = offen ∧
    leistungenTrotzFruehemEintritt false true true ⟨2026, 1, 1⟩ = offen := by decide

/-- § 158 Abs 6: Hebammenbeistand bei Fehlgeburt nach Vollendung der 18. Schwangerschaftswoche (`vollendeteWochen`), über § 157 hinaus.
    Bei früherer Fehlgeburt sagt Abs 6 nichts.
    @key 10008147/p158/abs6 -/
def hebammeBeiFehlgeburt (vollendeteWochen : Nat) : Wertung := if 18 ≤ vollendeteWochen then ja else offen

theorem asvg_hebamme_ab_18_wochen : hebammeBeiFehlgeburt 18 = ja ∧ hebammeBeiFehlgeburt 17 = offen := by decide

/-- § 159 Satz 2: Wer nicht Vertragspartnerinnen, Vertragspartner oder eigene Einrichtungen in Anspruch genommen hat, erhält
    Kostenersatz nach § 131; bei Anstaltspflege ist der Beistand mit den Verpflegskosten abgegolten (RS0109553).
    @key 10008147/p159/t1/satz2 -/
def kostenersatzBeistand (vertragspartnerOderEigene stationaer : Bool) : Bool := !vertragspartnerOderEigene && !stationaer

theorem asvg_beistand_ersatz :
    kostenersatzBeistand false false = true ∧ kostenersatzBeistand false true = false ∧ kostenersatzBeistand true false = false := by
  decide

/-- § 161 Abs 1 Satz 1: Spitalspflege zur Entbindung längstens zehn Tage; für spätere Tage greift diese Bestimmung nicht (dann
    § 144, als Krankheit).
    @key 10008147/p161/abs1/satz1 -/
def entbindungsTage (tage : Nat) : Nat × Nat := (min tage 10, tage - 10)

theorem asvg_entbindung_zehn_tage : entbindungsTage 14 = (10, 4) ∧ entbindungsTage 10 = (10, 0) ∧ entbindungsTage 3 = (3, 0) := by
  decide

/-- § 161 Abs 1 Satz 2: Beförderungskosten, wenn Zustand der Wöchnerin oder Entfernung des Wohnsitzes es erfordern.
    @key 10008147/p161/abs1/satz2 -/
def befoerderungWoechnerin (zustandErfordert entfernungErfordert : Wertung) : Wertung := oder zustandErfordert entfernungErfordert

theorem asvg_woechnerin_transport : befoerderungWoechnerin ja nein = ja ∧ befoerderungWoechnerin nein nein = nein := by decide

/-- § 161 Abs 2 Satz 1: Zeiten dieser Pflege zählen nicht zur Höchstdauer des Krankengeldes.
    @key 10008147/p161/abs2/satz1
    @key 10008147/p161/abs2/satz2 -/
def angerechnetBeiEntbindung (krankengeldTage entbindungsPflegeTage : Nat) : Nat := krankengeldTage - entbindungsPflegeTage

theorem asvg_entbindung_nicht_angerechnet : angerechnetBeiEntbindung 100 10 = 90 ∧ angerechnetBeiEntbindung 100 0 = 100 := by decide

/-! ## §§ 162 bis 166: Ergänzung -/

/-- § 162 Abs 3 lit a bis d und Schlussteil Satz 1 und 2: Welche Zeiten bleiben außer Betracht; liegen nur solche im Zeitraum, verlängert
    sich der Zeitraum um sie. Rückgabe: Tage, um die verlängert wird.
    @key 10008147/p162/abs3/satz6
    @key 10008147/p162/abs3/lita
    @key 10008147/p162/abs3/litb
    @key 10008147/p162/abs3/litc
    @key 10008147/p162/abs3/litd
    @key 10008147/p162/abs3/s1/satz1
    @key 10008147/p162/abs3/s1/satz2 -/
def verlaengerung (zeitraumTage litA litB litC litD : Nat) : Nat :=
  let neutral := litA + litB + litC + litD
  if zeitraumTage ≤ neutral then neutral else 0

theorem asvg_neutrale_zeiten_verlaengern :
    verlaengerung 91 0 91 0 0 = 91 ∧ verlaengerung 91 30 0 0 0 = 0 ∧ verlaengerung 91 0 40 0 51 = 91 := by decide

/-- § 162 Abs 3a Z 2: Sonderwochengeld-Höhe (wenn günstiger) auch bei Eintritt vor dem Ablauf des zweiten Lebensjahres eines im
    gemeinsamen Haushalt lebenden Kindes mit herabgesetzter Arbeitszeit. Z 1 steht in `Wochengeld.mitGuenstigkeit`.
    @key 10008147/p162/abs3a/z2 -/
def abs3aZ2 (kindGeburtstag eintritt : Datum) (imGemeinsamenHaushalt arbeitszeitHerabgesetzt : Bool) : Bool :=
  imGemeinsamenHaushalt && arbeitszeitHerabgesetzt && eintritt.lt (kindGeburtstag.plusJahre 2)

theorem asvg_abs3a_bis_zum_zweiten_geburtstag :
    abs3aZ2 ⟨2025, 3, 1⟩ ⟨2027, 2, 28⟩ true true = true ∧ abs3aZ2 ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩ true true = false ∧
    abs3aZ2 ⟨2025, 3, 1⟩ ⟨2026, 1, 1⟩ true false = false := by decide

/-- § 162 Abs 5 Satz 1, Z 2 und Z 3: Ausgeschlossen sind Selbstversicherte nach § 16 und Teilversicherte nach § 8 Abs 1 Z 1 lit f,
    außer jene, die wegen der dem Kinderbetreuungsgeld zugrunde liegenden Entbindung Wochengeld hatten (oder bei Adoption gehabt hätten).
    @key 10008147/p162/abs5/satz1
    @key 10008147/p162/abs5/z2
    @key 10008147/p162/abs5/z3/satz1 -/
def ausgeschlossenZ2Z3 (selbstversichertP16 teilversichertLitF hatteOderHaetteWochengeld : Bool) : Bool :=
  selbstversichertP16 || (teilversichertLitF && !hatteOderHaetteWochengeld)

theorem asvg_lit_f_mit_frueherem_wochengeld :
    ausgeschlossenZ2Z3 false true true = false ∧ ausgeschlossenZ2Z3 false true false = true ∧ ausgeschlossenZ2Z3 true false false = true := by
  decide

/-- Voraussetzungen des § 163 Abs 1. -/
structure Sonder where
  /-- In Karenz nach MSchG oder vergleichbarem österreichischem Recht zum Zeitpunkt nach § 120 Z 3. -/
  karenz : Bool
  /-- Anspruch auf Wochengeld nach § 162. -/
  wochengeldAnspruch : Bool
  /-- Ohne Karenz bestünde ein Anspruch nach § 162. -/
  ohneKarenzAnspruch : Wertung
  /-- Nach der Geburt des Kindes, das die Karenz begründet, bestand wegen Selbstversicherung nach § 19a ein Anspruch. -/
  anspruchNachSelbstversicherung : Wertung

/-- § 163 Abs 1: Sonderwochengeld in Karenz ohne Wochengeldanspruch, wenn er ohne Karenz bestünde, oder wenn nach der Geburt des Kindes
    ein Anspruch aus der Selbstversicherung nach § 19a bestand. § 163 gilt, wenn der Zeitpunkt nach § 120 Z 3 (`eintritt`) nach dem
    31. August 2022 liegt (§ 800 Abs 1 ASVG, rückwirkend); davor gab es die Leistung nicht.
    @key 10008147/p163/abs1
    @key 10008147/p800/abs1 -/
def sonderwochengeld (s : Sonder) (eintritt : Datum) : Wertung :=
  if !(⟨2022, 8, 31⟩ : Datum).lt eintritt || !s.karenz || s.wochengeldAnspruch then nein
  else oder s.ohneKarenzAnspruch s.anspruchNachSelbstversicherung

theorem asvg_sonderwochengeld_beide_wege :
    sonderwochengeld ⟨true, false, ja, nein⟩ ⟨2026, 1, 1⟩ = ja ∧ sonderwochengeld ⟨true, false, nein, ja⟩ ⟨2026, 1, 1⟩ = ja ∧
    sonderwochengeld ⟨true, false, nein, nein⟩ ⟨2026, 1, 1⟩ = nein ∧ sonderwochengeld ⟨false, false, ja, ja⟩ ⟨2026, 1, 1⟩ = nein ∧
    sonderwochengeld ⟨true, true, ja, ja⟩ ⟨2026, 1, 1⟩ = nein := by decide

theorem asvg_sonderwochengeld_ab_september_2022 :
    sonderwochengeld ⟨true, false, ja, ja⟩ ⟨2022, 8, 31⟩ = nein ∧ sonderwochengeld ⟨true, false, ja, ja⟩ ⟨2022, 9, 1⟩ = ja := by decide

/-- § 163 Abs 2 Satz 1 bis 3: Tage vor und nach der Entbindung bei Geburt am errechneten Termin: 56 Tage vorher, der
    Entbindungstag, 56 (bei Früh-, Mehrlings- oder Kaiserschnittgeburt 84) danach. Kommt das Kind früher oder später:
    `sonderTageNachGeburt`.
    @key 10008147/p163/abs2/satz1
    @key 10008147/p163/abs2/satz2 -/
def sonderTage (besonders : Bool) : Nat := 56 + 1 + (if besonders then 84 else 56)

theorem asvg_sonder_113_und_141 : sonderTage false = 113 ∧ sonderTage true = 141 := by decide

/-- § 163 Abs 2 Satz 4 mit § 162 Abs 2: Die Frist vor der Entbindung verkürzt oder verlängert sich mit dem tatsächlichen Tag, die Frist
    danach reicht bis zum Ende des Beschäftigungsverbots nach dem Mutterschutzrecht (`MSchG.Schutzfristen.verbotTage`, wie beim
    Wochengeld).
    @key 10008147/p163/abs2/satz4 -/
def sonderTageNachGeburt (g : MSchG.Schutzfristen.Geburt) : Nat := MSchG.Schutzfristen.verbotTage g

/-- Geburt zum Termin: 113 Tage; zehn Tage danach: 123; 20 Tage davor: 36 davor, der Tag, 76 danach, zusammen 113; ein
    Kaiserschnitt 20 Tage davor: 36 davor, der Tag, 104 danach, zusammen 141. -/
theorem asvg_sonder_tage_nach_geburt :
    sonderTageNachGeburt { voraussichtlich := ⟨2026, 6, 1⟩, tatsaechlich := ⟨2026, 6, 1⟩ } = 113 ∧
    sonderTageNachGeburt { voraussichtlich := ⟨2026, 6, 1⟩, tatsaechlich := ⟨2026, 6, 11⟩ } = 123 ∧
    sonderTageNachGeburt { voraussichtlich := ⟨2026, 6, 1⟩, tatsaechlich := ⟨2026, 5, 12⟩ } = 113 ∧
    sonderTageNachGeburt { voraussichtlich := ⟨2026, 6, 1⟩, tatsaechlich := ⟨2026, 5, 12⟩, besonders := true } = 141 := by decide +kernel

/-- § 163 Abs 2 Satz 3: In Fällen des § 120 Z 3 zweiter Satz (Gefährdungsfreistellung) beginnt der Anspruch mit dem Ende der Karenz.
    @key 10008147/p163/abs2/satz3 -/
def beginnBeiGefaehrdung (karenzEnde beginnSonderfall : Datum) : Datum := if beginnSonderfall.lt karenzEnde then karenzEnde else beginnSonderfall

theorem asvg_sonder_ab_karenzende :
    beginnBeiGefaehrdung ⟨2026, 5, 1⟩ ⟨2026, 4, 1⟩ = ⟨2026, 5, 1⟩ ∧ beginnBeiGefaehrdung ⟨2026, 5, 1⟩ ⟨2026, 6, 1⟩ = ⟨2026, 6, 1⟩ := by
  decide

/-- § 163 Abs 3 Satz 2: Liegt der letzte Arbeitsverdienst zur Gänze in einem vergangenen Kalenderjahr, wird er mit den
    Anpassungsfaktoren der seither vergangenen Jahre vervielfacht (Faktoren in Tausendsteln, je Schritt abgerundet; die Rundung sagt der
    Text nicht).
    @key 10008147/p163/abs3/satz2 -/
def aufgewertet (verdienst : Nat) (faktoren : List Nat) : Nat := faktoren.foldl (fun v f => v * f / 1000) verdienst

theorem asvg_aufwertung_in_ketten : aufgewertet 200000 [1027, 1028] = 211151 ∧ aufgewertet 200000 [] = 200000 := by decide

/-- § 163 Abs 3 Satz 3: Beruhte der Wochengeldanspruch vor der Karenz auf einer Selbstversicherung nach § 19a, gebührt Sonderwochengeld
    im Betrag des § 141 Abs 5, sonst im Ausmaß des erhöhten Krankengeldes (60 vH der Bemessungsgrundlage, abgerundet).
    @key 10008147/p163/abs3/satz3 -/
def sonderTagessatz (ausSelbstversicherung : Bool) (bemessungsgrundlage selbstversichertTag : Nat) : Nat :=
  if ausSelbstversicherung then selbstversichertTag else bemessungsgrundlage * 60 / 100

theorem asvg_sonder_hoehe : sonderTagessatz true 8000 707 = 707 ∧ sonderTagessatz false 8000 707 = 4800 := by decide

/-- § 166 Abs 1 Z 2 Satz 2: Urlaubsentschädigungen, Urlaubsabfindungen und Kündigungsentschädigungen sind keine weitergeleisteten Bezüge:
    Sie erhöhen den Prozentsatz nicht.
    @key 10008147/p166/abs1/z2/satz2 -/
def fortbezugOhneEntschaedigungen (laufend entschaedigung : Nat) (entschaedigungIstSolche : Bool) : Nat :=
  if entschaedigungIstSolche then laufend else laufend + entschaedigung

theorem asvg_entschaedigung_kein_fortbezug : fortbezugOhneEntschaedigungen 0 100 true = 0 ∧ fortbezugOhneEntschaedigungen 0 100 false = 100 := by
  decide

/-- § 166 Abs 2 Satz 1: Zeiten, in denen das Wochengeld nach Z 2 ganz ruht, zählen nicht zur Höchstdauer.
    @key 10008147/p166/abs2/satz1 -/
def wochengeldDauerGezaehlt (tage davonGanzGeruht : Nat) : Nat := tage - davonGanzGeruht

theorem asvg_geruhte_tage_nicht_gezaehlt : wochengeldDauerGezaehlt 112 30 = 82 := by decide

/-- § 167: Stirbt die Wöchnerin bei der Entbindung oder während des Bezugs, geht das restliche Wochengeld bis zum Ablauf der
    Höchstdauer an die Person, die für den Unterhalt des Kindes sorgt. `tageBisEnde`: Resttage bis zur Höchstdauer.
    @key 10008147/p167/t1 -/
def nachTod (stirbtBeiEntbindungOderBezug : Bool) (sorgtFuerUnterhalt : Wertung) (tageBisEnde tagessatz : Nat) : Option Nat :=
  if !stirbtBeiEntbindungOderBezug then some 0
  else match sorgtFuerUnterhalt with
    | ja => some (tageBisEnde * tagessatz)
    | nein => some 0
    | offen => none

theorem asvg_tod_der_woechnerin :
    nachTod true ja 30 5000 = some 150000 ∧ nachTod true nein 30 5000 = some 0 ∧ nachTod true offen 30 5000 = none ∧
    nachTod false ja 30 5000 = some 0 := by decide

/-- Ohne frühen Eintritt sagt Abs 5 nichts; alle vier Zeiten nach lit a bis d zählen zusammen. -/
theorem asvg_abs5_und_neutrale_zeiten :
    leistungenTrotzFruehemEintritt true true false ⟨2026, 1, 1⟩ = offen ∧ verlaengerung 10 1 2 3 4 = 10 ∧ verlaengerung 11 1 2 3 4 = 0 := by
  decide

end AustrianLawLean.ASVG.Mutterschaft157
