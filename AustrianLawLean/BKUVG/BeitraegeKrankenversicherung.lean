import AustrianLawLean.BKUVG.FreiwilligeVersicherung
import AustrianLawLean.BKUVG.Beitraege
import AustrianLawLean.ASVG.Rueckforderung69
import AustrianLawLean.ASVG.BeitraegeFreiwillig76
import AustrianLawLean.ASVG.Faelligkeit58

/-!
# Beamten-Kranken- und Unfallversicherung: Beitragsgrundlage, Zuschläge, Einzahlung und Erstattung in der Krankenversicherung (§§ 18 bis 24b B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967:
§ 18 (`NOR12095480`), § 19 (`NOR40243377`), § 19a (`NOR40066228`), § 20 (`NOR40269486`), § 20b (`NOR40275116`), § 20d (`NOR40211577`),
§ 21 (`NOR40174441`), § 22 (`NOR40211873`), § 22a (`NOR40241557`), § 22b (`NOR40211578`), § 23 (`NOR40211579`), § 24 (`NOR40106826`), § 24b (`NOR40211580`).
Beträge 2027 aus der Kundmachung BGBl. II Nr. 386/2026 (§ 7: Höchstbeitragsgrundlage 7 410,00 Euro je Monat; § 8 Z 1: Selbstversicherung 24,74 Euro statt 23,65 Euro).
BGBl. I Nr. 145 bis 148/2026 ändern das B-KUVG nicht; BGBl. I Nr. 62/2026 Art. 58 fügt nur § 298 an.

Zitate:
* **§ 19 Abs 3:** „Für Versicherte, deren Gehalt nicht in Monatsbeträgen festgesetzt ist, gilt als Beitragsgrundlage ein Zwölftel des Jahresbezuges.“
* **§ 19 Abs 8 Satz 1:** „Monatliche Beitragsgrundlage für die in der Krankenversicherung nach § 7a Selbstversicherten ist der Betrag gemäß § 5 Abs. 2 ASVG.“
* **§ 20 Abs 2a:** „Versicherte gemäß § 1 Abs. 1 Z 34 lit. c und 36 haben zusätzlich 1,25% der Beitragsgrundlage (§ 19 Abs. 1 Z 2) zu leisten.“
* **§ 20d Abs 1 Satz 2:** „Für jeden Kalendermonat beträgt dieser Pauschalbeitrag 4,00% der allgemeinen Beitragsgrundlage nach § 19a.“
* **§ 22 Abs 2:** „In den Fällen des § 7 Abs. 2 Z. 1 und 3 sind die Beiträge zur Gänze vom Versicherten, in den Fällen des § 7 Abs. 2 Z. 2 zur Gänze vom Dienstgeber zu tragen.“
* **§ 23 Abs 1 Satz 1:** „Die Versicherungsbeiträge samt den Zuschlägen des Dienstgebers sind von diesem bei der Versicherungsanstalt bis zum 15. eines jeden Kalendermonates einzuzahlen, die Sonderbeiträge samt den Zuschlägen des Dienstgebers binnen 14 Tagen nach dem Fälligwerden der Sonderzahlungen.“
* **§ 24 Satz 4:** „dürfen dem Versicherten bei einer Bezugszahlung nicht mehr Beiträge abgezogen werden, als auf zwei Kalendermonate entfallen.“
* **§ 24b Abs 3:** „hat die Beitragserstattung bis zum 30. Juni des Kalenderjahres, das dem Jahr der gänzlichen Entrichtung der Beiträge zur Krankenversicherung für ein Kalenderjahr folgt, durchzuführen,“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` zu `"B-KUVG §19"` und `"§24b"` beim Obersten Gerichtshof und beim Verwaltungsgerichtshof: keine Treffer. Die übrigen Paragraphen dieses Moduls nicht einzeln abgefragt.

## Befunde

* **Erstattung wegen Überschreitung: Mehr als das 35fache der täglichen Höchstbeitragsgrundlage je Pflichtmonat (2027: 8 645 Euro) wird mit dem Anteil der versicherten Person erstattet (`bkuvg_erstattung_35`).**
* **Bei Karenzurlaub trägt je nach Grund die versicherte Person oder der Dienstgeber den ganzen Beitrag (`bkuvg_karenz_beitraege`).**

## Annahmen

* Beträge in Cent, Sätze in Hunderttausendsteln; Rundung auf Cent kaufmännisch (Lesart; § 22 Abs 6 sagt nur „auf Cent zu runden“).
* Die Beitragsgrundlage nach § 19 Abs 1 Z 1 lit a bis g ist die Summe der zählenden Bestandteile; ob ein Bezug dazu gehört, ist die Zuordnung zum Bestandteil.
* § 19 Abs 4: der Hundertsatz der Änderung des Referenzbetrags ist auf eine Dezimalstelle gerundet und als Zehntelprozent angegeben.
* Bei § 24b ist die Summe der Beitragsgrundlagen mit Sonderzahlungen und Pensionen die Eingabe, ebenso die Liste der Monate der Pflichtversicherung.

## Nicht modelliert

* § 19 Abs 2: Für die durch Verordnung Einbezogenen (§ 4) gilt je nach Gruppe Abs 1 Z 2 sinngemäß oder § 73 ASVG; die Beitragsgrundlage dieser Gruppe ist hier nicht gerechnet.
* § 20 Abs 1d und § 22 Abs 1d: Freie Dienstnehmer folgen den entsprechenden Dienstnehmern; `beitragsart` ist mit deren Ziffer aufzurufen.
* § 22b Abs 1 letzter Satz: Fällig wird der Beitrag mit der Auszahlung der ausländischen Rente (Datum der Auszahlung).
* Welche Leistungen das Gehaltsgesetz oder das Pensionsgesetz als Bezug, Zulage oder Nebengebühr ansehen.
* § 19 Abs 2 (nach § 4 einbezogene Versicherte) außer der Verweisung auf Abs 1 Z 1 und 2.
* Richtlinien des Dachverbands zur sozialen Schutzbedürftigkeit (§ 20b Abs 4 Satz 1).
* Die Aufteilung der ausländischen Rentenbeiträge nach Bestandteilen (§ 22b Abs 2 Satz 1 bis 3) als Verwaltungsaufgabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 bis 24b B-KUVG (Beitragsgrundlage, Beitragssatz je Personenkreis, Zuschläge, Einzahlung, Abzug, Erstattung) | `bkuvg_saetze_kreise`, `bkuvg_zusatzbeitrag_einbehalt`, `bkuvg_karenz_beitraege`, `bkuvg_erstattung_35`, `bkuvg_faelligkeit_15`

namespace AustrianLawLean.BKUVG.BeitraegeKrankenversicherung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.BKUVG.Pflichtversicherung
open AustrianLawLean.BKUVG.Beitraege

/-- § 18: Die Mittel der Krankenversicherung werden durch Beiträge der Dienstgeber und Dienstnehmer aufgebracht, soweit sie nicht durch sonstige Einnahmen gedeckt sind.
    @key p18/t1 -/
def beitragsbedarf (aufwendungen sonstigeEinnahmen : Nat) : Nat := aufwendungen - sonstigeEinnahmen

/-! ## § 20b Abs 1 und 3 (Zusatzbeitrag für Angehörige)
    @nicht-modelliert p20b/abs1/satz1: Satz und Befreiungen rechnet `BKUVG.Angehoerige` (`BKUVG.Angehoerige.zusatzbeitrag` und `BKUVG.Angehoerige.zusatzbeitragPflichtig`), hier nur Einzahlung und Verzicht
    @nicht-modelliert p20b/abs1/satz2: Satz und Befreiungen rechnet `BKUVG.Angehoerige` (`BKUVG.Angehoerige.zusatzbeitrag` und `BKUVG.Angehoerige.zusatzbeitragPflichtig`), hier nur Einzahlung und Verzicht
    @nicht-modelliert p20b/abs3/satz1: Satz und Befreiungen rechnet `BKUVG.Angehoerige` (`BKUVG.Angehoerige.zusatzbeitrag` und `BKUVG.Angehoerige.zusatzbeitragPflichtig`), hier nur Einzahlung und Verzicht
    @nicht-modelliert p20b/abs3/z1: Satz und Befreiungen rechnet `BKUVG.Angehoerige` (`BKUVG.Angehoerige.zusatzbeitrag` und `BKUVG.Angehoerige.zusatzbeitragPflichtig`), hier nur Einzahlung und Verzicht
    @nicht-modelliert p20b/abs3/z2: Satz und Befreiungen rechnet `BKUVG.Angehoerige` (`BKUVG.Angehoerige.zusatzbeitrag` und `BKUVG.Angehoerige.zusatzbeitragPflichtig`), hier nur Einzahlung und Verzicht
    @nicht-modelliert p20b/abs3/z3/satz1: Satz und Befreiungen rechnet `BKUVG.Angehoerige` (`BKUVG.Angehoerige.zusatzbeitrag` und `BKUVG.Angehoerige.zusatzbeitragPflichtig`), hier nur Einzahlung und Verzicht
    @nicht-modelliert p20b/abs3/z3/satz2: Satz und Befreiungen rechnet `BKUVG.Angehoerige` (`BKUVG.Angehoerige.zusatzbeitrag` und `BKUVG.Angehoerige.zusatzbeitragPflichtig`), hier nur Einzahlung und Verzicht
-/

/-! ## § 19 Abs 2 (nicht gerechnet)
    @nicht-modelliert p19/abs2/satz1: Verordnung-Einbezogene (§ 4): Beitragsgrundlage nach Abs 1 Z 2 sinngemäß, nicht gerechnet
    @nicht-modelliert p19/abs2/satz2: Empfänger von Pensionsleistungen: § 73 ASVG auf die Pension, nicht gerechnet
    @nicht-modelliert p19/abs2/z1: Abs 1 Z 2 sinngemäß, Bestandteile nach Z 2 außer Betracht
    @nicht-modelliert p19/abs2/z2: § 73 ASVG auf den Pensionsbestandteil anzuwenden
-/

/-! ## Beitragsgrundlage (§ 19) -/

/-- Woraus die Beitragsgrundlage der Gruppe besteht (§ 19 Abs 1). -/
inductive Grundlagenart where
  /-- Gehalt und die weiteren Bestandteile der Z 1. -/
  | bezug
  /-- Die Pensionsleistungen (Z 2). -/
  | pensionsleistung
  /-- Der Monatsanteil der Entschädigung (Z 3). -/
  | entschaedigung
  /-- Die in Z 12 bezeichneten Leistungen (Z 4). -/
  | leistungen
  /-- Entgelt nach § 49 ASVG samt Vergütungen für sonstige Tätigkeiten (Z 5). -/
  | entgeltUndVerguetungen
  /-- Ausbildungsbeitrag (Z 6). -/
  | ausbildungsbeitrag
  /-- Entgelt nach § 49 ASVG (Z 7). -/
  | entgelt49
  /-- Beitrag nach § 3a Abs 5 Lehrbeauftragtengesetz (Z 8). -/
  | lehrbeauftragtenbeitrag
  /-- § 19 Abs 1 nennt die Gruppe nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 19 Abs 1: Grundlagenart je Tatbestand.
    @key p19/abs1/satz1 @key p19/abs1/z1 @key p19/abs1/z2 @key p19/abs1/z3 @key p19/abs1/z4 @key p19/abs1/z5 @key p19/abs1/z6
    @key p19/abs1/z7 @key p19/abs1/z8 -/
def grundlagenart (nr : Nr) : Grundlagenart :=
  if [.z 1, .z 2, .z 3, .z 4, .z 5, .z14a].contains nr then .bezug
  else if [.z 7, .z14b, .z34c, .z 36].contains nr then .pensionsleistung
  else if [.z 8, .z 9, .z 10, .z 11, .z 16].contains nr then .entschaedigung
  else if nr == .z 12 then .leistungen
  else if nr == .z 17 then .entgeltUndVerguetungen
  else if nr == .z 19 then .ausbildungsbeitrag
  else if [.z 21, .z 22, .z 25, .z 26, .z 27, .z 28, .z 31, .z 32, .z 33, .z34ab, .z 35, .z 37, .z 38, .z 39, .abs6].contains nr then .entgelt49
  else if nr == .z 23 then .lehrbeauftragtenbeitrag
  else .nichtGeregelt

/-- Die Bestandteile, die § 19 Abs 1 Z 1 und § 26 Abs 1 Z 1 unterscheiden. -/
inductive Bestandteil where
  /-- Gehalt oder sonstiger monatlicher Bezug. -/
  | gehalt
  /-- Haushaltszulage, Kinderzulage, Kinderzuschuss. -/
  | haushaltsUndKinderzulage
  /-- Ruhegenussfähige Zulagen. -/
  | ruhegenussfaehigeZulage
  /-- Zulagen, die Anspruch auf eine Zulage zum Ruhegenuss begründen. -/
  | anspruchsbegruendendeZulage
  /-- Anspruchsbegründende Nebengebühren im Sinne des Pensionsgesetzes 1965. -/
  | anspruchsbegruendendeNebengebuehr
  /-- Teuerungszulagen. -/
  | teuerungszulage
  /-- Vergütungen für Nebentätigkeit nach § 25 GehG oder gleichartig und für andere Tätigkeiten, zu denen der Dienstgeber herangezogen hat. -/
  | nebentaetigkeit
  /-- Finanzielle Zuwendungen einer ausgegliederten Einrichtung an zugewiesene Bedienstete. -/
  | zuwendungEinrichtung
  /-- Sonstiges. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 19 Abs 1 Z 1 lit a bis g: Zählt der Bestandteil zur Beitragsgrundlage der Krankenversicherung?
    @key p19/abs1/z1/lita @key p19/abs1/z1/litb @key p19/abs1/z1/litc @key p19/abs1/z1/litd @key p19/abs1/z1/lite
    @key p19/abs1/z1/litf @key p19/abs1/z1/litg -/
def zaehltKv : Bestandteil → Bool
  | .gehalt | .haushaltsUndKinderzulage | .ruhegenussfaehigeZulage | .anspruchsbegruendendeZulage | .teuerungszulage
  | .nebentaetigkeit | .zuwendungEinrichtung => true
  | .anspruchsbegruendendeNebengebuehr | .sonstiges => false

/-- Summe der zählenden Bestandteile in Cent. -/
def bezugsgrundlage (bestandteile : List (Bestandteil × Nat)) : Nat :=
  (bestandteile.filter (fun b => zaehltKv b.1)).foldl (fun s b => s + b.2) 0

/-- § 19 Abs 3: Gehalt nicht in Monatsbeträgen: ein Zwölftel des Jahresbezuges.
    @key p19/abs3 -/
def grundlageJahresbezug (jahresbezug : Nat) : Nat := jahresbezug / 12

/-- § 19 Abs 4: Grundlage in den Fällen des § 7 Abs 2 Z 1 bis 3: die letzte Grundlage vor der Beurlaubung, erhöht um den Hundertsatz (in Zehntelprozent) der Änderung des Referenzbetrags.
    @key p19/abs4 -/
def grundlageKarenz (letzte zehntelProzent : Nat) : Nat := (2 * letzte * (1000 + zehntelProzent) + 1000) / 2000

/-- § 19 Abs 5: Bei Kürzung, Entfall oder Verzicht zählt die letzte Beitragsgrundlage vor der Herabsetzung.
    @key p19/abs5 -/
def grundlageNachKuerzung (gekuerzt : Bool) (aktuell vorher : Nat) : Nat := if gekuerzt then vorher else aktuell

/-- § 19 Abs 6: Gekappt auf die Höchstbeitragsgrundlage je Monat (30 Tage).
    @key p19/abs6/satz1 @key p19/abs6/satz2 @key p19/abs6/satz3 -/
def kappen (hbg grundlage : Nat) : Nat := min grundlage hbg

/-- § 19 Abs 7 (und § 21 Abs 1 Satz 4): Bei mehrfacher Versicherung wird jede Grundlage gesondert bis zur Höchstbeitragsgrundlage berücksichtigt.
    @key p19/abs7 @key p21/abs1/satz4 -/
def mehrfachGrundlagen (hbg : Nat) (grundlagen : List Nat) : List Nat := grundlagen.map (kappen hbg)

/-- § 19 Abs 8: Selbstversicherte nach § 7a: der Betrag nach § 5 Abs 2 ASVG.
    @key p19/abs8/satz1 @nicht-modelliert p19/abs8/satz2: Anmerkung des RIS mit den Höchstbeitragsgrundlagen der Jahre 2023 bis 2026, keine Regel -/
def grundlageSelbstversichert2027 : Nat := AustrianLawLean.ASVG.Pflichtversicherung.grenze2027

/-! ## Geringfügige Tätigkeit (§§ 19a, 20d) -/

/-- § 19a Abs 1 und 2: die monatliche Beitragsgrundlage: Jahresentgelt ohne Sonderzahlungen geteilt durch die Monate der Ausübung; `none` bei keinem Monat.
    @key p19a/abs1/satz1 @key p19a/abs1/satz2 @key p19a/abs2/satz1 @key p19a/abs2/satz2 -/
def grundlageGeringfuegig (jahresentgelt monate : Nat) : Option Nat := if monate = 0 then none else some (jahresentgelt / monate)

/-- § 19a Abs 3: Weist die Person bis 30. Juni des Folgejahres die tatsächlichen Monatsgrundlagen nach, sind diese maßgeblich.
    @key p19a/abs3 -/
def nachweisMassgeblich (beitragsjahr : Nat) (nachgewiesenAm : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung ⟨beitragsjahr + 1, 6, 30⟩ nachgewiesenAm

/-- § 20d Abs 1 und 2: Pauschalbeitrag 4,00 % der Grundlage nach § 19a, nur soweit alle Grundlagen zusammen die Höchstbeitragsgrundlage nicht überschreiten.
    @key p20d/abs1/satz1 @key p20d/abs1/satz2 @key p20d/abs2 -/
def pauschalbeitrag (hbg uebrige geringfuegig : Nat) : Nat := (2 * (min geringfuegig (hbg - uebrige)) * 4000 + 100000) / 200000

/-- § 20d Abs 3: Für diese Ziffern gilt Abschnitt Ib des Neunten Teiles des ASVG.
    @key p20d/abs3 -/
def pauschalbeitragNachAsvg (nr : Nr) : Bool :=
  [.z 25, .z 26, .z 27, .z 28, .z 31, .z 32, .z 33, .z34ab, .z 35, .z 37].contains nr

/-! ## Beitragssatz je Personenkreis (§ 20) und Zuschläge -/

/-- § 20 Abs 1 bis 1d: Die Beitragsart. `vaeb2019`: am 31. Dezember 2019 Bediensteter der Versicherungsanstalt für Eisenbahnen und Bergbau (nur Z 5 und 22).
    `none`: der Beitrag richtet sich nach § 30b (Pensionisten: § 73 ASVG) oder nach den Dienstnehmern (Abs 1d).
    @key p20/abs1 @key p20/abs1a @key p20/abs1b @key p20/abs1c 
    @nicht-modelliert p20/abs1d: freie Dienstnehmer folgen den entsprechenden Dienstnehmern; mit deren Ziffer aufrufen
    @nicht-modelliert p22/abs1d: Aufteilung wie bei den entsprechenden Dienstnehmern; mit deren Ziffer aufrufen -/
def beitragsart (nr : Nr) (vaeb2019 : Bool) : Option Beitragsart :=
  if [.z 18, .z 29, .z 30, .abs6].contains nr then none
  else if [.z 25, .z 26, .z 27, .z 28, .z 31, .z 32, .z 33, .z 37].contains nr || (nr == .z 22 && vaeb2019) then some .abs1a
  else if [.z34ab, .z34c, .z 35, .z 36].contains nr || (nr == .z 5 && vaeb2019) then some .abs1b
  else if nr == .z 38 then some .abs1c
  else some .allgemein

/-- § 20 Abs 2 und 2a: Zusätzlicher Beitragssatz in Hunderttausendsteln (1,9 % oder 1,25 %).
    @key p20/abs2 @key p20/abs2a -/
def zusatzsatz (nr : Nr) : Nat :=
  if [.z 7, .z 12, .z14b].contains nr then 1900 else if [.z34c, .z 36].contains nr then 1250 else 0

/-- § 20 Abs 3 Satz 1 und 2: Selbstversicherungsbeitrag je Monat in Cent; 2027 nach BGBl. II Nr. 386/2026 24,74 Euro.
    @key p20/abs3/satz1 @key p20/abs3/satz2 @nicht-modelliert p20/abs3/satz3: Anmerkung des RIS mit den Jahresbeträgen bis 2026, keine Regel -/
def selbstversicherungBeitrag (tag : Datum) : Option Nat :=
  if tag.jahr = 2027 then some selbstversicherung2027 else if tag.jahr = 2026 then some selbstversicherung2026
  else if tag.jahr = 2025 then some selbstversicherung2025 else none

/-- § 21 Abs 2: Der Pauschalbeitrag nach § 20d ist auch von den Sonderzahlungen zu leisten (bis zum Doppelten der Jänner-Höchstbeitragsgrundlage).
    @key p21/abs2 @key p21/abs1/satz1 @key p21/abs1/satz2 @key p21/abs1/satz3 -/
def pauschalbeitragSonderzahlung (hbgJaenner summe : Nat) : Nat := (2 * sonderzahlungsGrundlage hbgJaenner summe * 4000 + 100000) / 200000

/-! ## Zusatzbeitrag für Angehörige (§ 20b Abs 2 bis 4) -/

/-- § 20b Abs 2 Satz 2 und 4: Wer zahlt den Zusatzbeitrag an die Versicherungsanstalt? -/
inductive Einzahlung where
  /-- Die versicherte Person zahlt selbst. -/
  | selbst
  /-- Vom Bezug, Ruhe- oder Versorgungsbezug oder von der Pension einbehalten und überwiesen. -/
  | einbehalt
  deriving DecidableEq, Repr

/-- § 20b Abs 2 Satz 2 und 4: Ohne Antrag zahlt die versicherte Person selbst; auf Antrag wird bei Z 1, 2, 7 bis 12, 14 lit b, 17 und 18 einbehalten.
    @key p20b/abs2/satz2 @key p20b/abs2/satz4
    @nicht-modelliert p20b/abs2/satz1: Beitragsvorschriften gelten auch für den Zusatzbeitrag, mit den Funktionen des § 23 zu rechnen
    @nicht-modelliert p20b/abs2/satz3: Eintreibung nach § 64 ASVG -/
def zusatzEinzahlung (nr : Nr) (antrag : Bool) : Einzahlung :=
  if antrag && [.z 1, .z 2, .z 7, .z 8, .z 9, .z 10, .z 11, .z 12, .z14b, .z 17, .z 18].contains nr then .einbehalt else .selbst

/-- § 20b Abs 4 Satz 2: Besondere soziale Schutzbedürftigkeit liegt jedenfalls vor, wenn das Nettoeinkommen den Richtsatz des § 293 Abs 1 lit a sublit aa ASVG nicht übersteigt.
    Sonst nach den Richtlinien offen.
    @key p20b/abs4/satz2 @nicht-modelliert p20b/abs4/satz1: Absehen oder Herabsetzen nach Richtlinien des Dachverbands -/
def schutzbeduerftig (netto richtsatz : Nat) : Wertung := if netto ≤ richtsatz then ja else offen

/-! ## Aufteilung der Beitragslast bei Karenz und Kürzung (§ 22 Abs 2 und 4) -/

/-- Der Karenzfall nach § 7 Abs 2. -/
inductive Karenzfall where
  /-- Z 1: bis ein Monat. -/
  | kurz
  /-- Z 2: Elternkarenz. -/
  | eltern
  /-- Z 3: auf Antrag. -/
  | antrag
  deriving DecidableEq, Repr

/-- Wer den Beitrag trägt. -/
inductive Traeger where
  /-- Versicherte Person allein. -/
  | versicherter
  /-- Dienstgeber allein. -/
  | dienstgeber
  deriving DecidableEq, Repr

/-- § 22 Abs 2 Satz 1.
    @key p22/abs2/satz1 @nicht-modelliert p22/abs2/satz2: Anmerkung zum aufgehobenen Abs 3 -/
def karenzTraeger : Karenzfall → Traeger
  | .kurz | .antrag => .versicherter
  | .eltern => .dienstgeber

/-- § 22 Abs 4: Bei Kürzung oder Entfall der Bezüge trägt der Dienstgeber den Beitrag auf den Unterschied allein, nicht bei Teilzeit. Ergebnis: dieser Beitrag in Cent.
    @key p22/abs4/satz1 @key p22/abs4/satz2 @nicht-modelliert p22/abs4/satz3: Anmerkung zum aufgehobenen Abs 5 -/
def beitragDienstgeberUnterschied (teilzeit : Bool) (satz vorher bezug : Nat) : Nat :=
  if teilzeit then 0 else (2 * (vorher - bezug) * satz + 100000) / 200000

/-! ## Präsenzdienst (§ 22a) -/

/-- § 22a Abs 1 und 3: Während des Präsenz- oder Ausbildungsdienstes ruht die Beitragspflicht, nicht bei Teilversicherten nach § 8 Abs 1 Z 1 lit e ASVG.
    @key p22a/abs1 @key p22a/abs3 -/
def beitragRuhtPraesenz (praesenzdienst teilversichertLitE : Bool) : Bool := praesenzdienst && !teilversichertLitE

/-- § 22a Abs 2: Der Bund zahlt je Angehörigem den Betrag des § 56a Abs 2 ASVG (Cent je Monat, Betrag und Zusatzbetrag).
    @key p22a/abs2 -/
def praesenzPauschale (jahr : Nat) : Option (Nat × Nat) := ASVG.Faelligkeit58.praesenzPauschaleMonat jahr

/-! ## Ausländische Renten (§ 22b) -/

/-- § 22b Abs 1: Ist von der ausländischen Rente der Dienstnehmeranteil zu zahlen?
    @key p22b/abs1/satz1 @key p22b/abs1/strich1 @key p22b/abs1/strich2 @key p22b/abs1/strich3 @key p22b/abs1/s1/satz1 
    @nicht-modelliert p22b/abs1/s1/satz2: fällig mit der Auszahlung der Rente, keine Rechnung -/
def auslandsrentePflicht (e : ASVG.BeitraegeFreiwillig76.Erfassung) (anspruchKv : Bool) : Bool :=
  ASVG.BeitraegeFreiwillig76.auslandsrentenBeitragspflicht e anspruchKv

/-- § 22b Abs 2 Satz 5: Zuständig bei Zusammentreffen mit Ruhegenuss oder Pension. -/
inductive Stelle where
  /-- Versicherungsanstalt. -/
  | bvaeb
  /-- Pensionsversicherungsanstalt. -/
  | pva
  /-- Der Träger mit der höheren Leistung. -/
  | hoehereLeistung
  deriving DecidableEq, Repr

/-- § 22b Abs 2 Satz 3 und 5: Bei einer Pension nach dem ASVG ist die Pensionsversicherungsanstalt zuständig, auch neben einer Hinterbliebenenpension
    („die Versicherungsanstalt bzw. die Pensionsversicherungsanstalt“); bei einem Ruhegenuss die Versicherungsanstalt.
    @key p22b/abs2/satz3 @key p22b/abs2/satz5
    @nicht-modelliert p22b/abs2/satz1: Ermittlungspflicht der Anstalt
    @nicht-modelliert p22b/abs2/satz2: Feststellung und Mitteilung an die auszahlende Stelle
    @nicht-modelliert p22b/abs2/satz4: Bescheid auf Antrag nach §§ 409 ff ASVG, Verfahrensverweis -/
def zustaendig (ruhegenussMitEigenpensionAndererVersicherung pensionsbezieherAsvg : Bool) : Stelle :=
  if ruhegenussMitEigenpensionAndererVersicherung then .hoehereLeistung
  else if pensionsbezieherAsvg then .pva
  else .bvaeb

/-- § 22b Abs 4: Restbetrag, wenn der Beitrag die inländische Pensionsleistung übersteigt (außer Verordnung 1408/71); `none`: Satz sagt nichts.
    @key p22b/abs3 @key p22b/abs4 -/
def restbetrag (beitrag pension : Nat) (e : ASVG.BeitraegeFreiwillig76.Erfassung) : Option Nat :=
  ASVG.BeitraegeFreiwillig76.restVorschreibung beitrag pension e

/-- § 22b Abs 5 Satz 1 bis 3: Ohne inländische Pension schreibt die Anstalt vor, mindestens einmal jährlich.
    @key p22b/abs5/satz1 @key p22b/abs5/satz2 @nicht-modelliert p22b/abs5/satz3: Verweisung auf die Beitragsvorschriften -/
def vorschreibungAbstand (hatInlandspension : Bool) (monate : Nat) : Bool :=
  ASVG.BeitraegeFreiwillig76.vorschreibungZulaessig hatInlandspension monate

/-! ## Einzahlung und Abzug (§§ 23, 24) -/

/-- § 23 Abs 1 Satz 1 und 2: Bis wann die Beiträge für den Monat (Zahlungsmonat) einzuzahlen sind. Bei vereinbarter Zahlung für geringfügige Verhältnisse der 15. Jänner des Folgejahres.
    @key p23/abs1/satz1 @key p23/abs1/satz2 -/
def faellig (jahr monat : Nat) (geringfuegigVereinbart : Bool) : Datum :=
  if geringfuegigVereinbart then ⟨jahr + 1, 1, 15⟩ else ⟨jahr, monat, 15⟩

/-- § 23 Abs 1 Satz 1 zweiter Fall: Sonderbeiträge binnen 14 Tagen nach Fälligwerden der Sonderzahlungen.
    @key p23/abs1/satz1 -/
def faelligSonder (sonderzahlung : Datum) : Datum := sonderzahlung.plusTage 14

/-- § 23 Abs 2 Satz 1: Beiträge nach § 20d binnen 14 Tagen nach Vorschreibung.
    @key p23/abs2/satz1 @key p23/abs2/satz2 -/
def faelligPauschal (vorschreibung : Datum) : Datum := vorschreibung.plusTage 14

/-- § 23 Abs 1 Satz 3: Verzugszinsen (§ 59 Abs 1 ASVG) bei nicht rechtzeitiger Einzahlung.
    @key p23/abs1/satz3 @nicht-modelliert p23/abs1/satz4: Die Anstalt handelt bei Beiträgen für Dritte als deren Vertreter
    @nicht-modelliert p23/abs1/satz5: Dasselbe für Zuschläge und Gebühren -/
def verzugszinsen (faelligAm eingezahlt : Datum) : Wertung := nicht (rechtzeitigMitOderOhneVerschiebung faelligAm eingezahlt)

/-- § 23 Abs 3: Ob Bezieher ausländischer Renten Beiträge selbst schulden und einzahlen: ohne inländische Pension den ganzen Beitrag (§ 22b Abs 5),
    sonst nur den Restbetrag nach § 22b Abs 4; im Übrigen behält die auszahlende Stelle ein (§ 22b Abs 3).
    @key p23/abs3 -/
def schuldetAuslandsrenteSelbst (hatInlandspension : Bool) (beitrag pension : Nat) (e : ASVG.BeitraegeFreiwillig76.Erfassung) : Bool :=
  !hatInlandspension || decide (0 < (restbetrag beitrag pension e).getD 0)

/-- § 24 Satz 1 bis 3: Wer trägt einen nicht einbringlichen Versichertenanteil, wer führt ihn ab?
    @key p24/t1/satz1 @key p24/t1/satz2 @key p24/t1/satz3 -/
def abfuhr (europaabgeordneter einbringlich : Bool) : Traeger :=
  if !einbringlich then .dienstgeber else if europaabgeordneter then .versicherter else .dienstgeber

/-- § 24 Satz 4: Bei nachträglicher Entrichtung ohne Verschulden des Dienstgebers höchstens zwei Monatsbeiträge je Bezugszahlung.
    @key p24/t1/satz4 -/
def hoechstabzug (ohneVerschuldenNachtraeglich : Bool) (monatsbeitrag offen : Nat) : Nat :=
  if ohneVerschuldenNachtraeglich then min offen (2 * monatsbeitrag) else offen

/-! ## Erstattung (§ 24b) -/

/-- § 24b Abs 1 und 2: Erstattung in der Höhe, in der die versicherte Person die Beiträge trägt. `monate`: Kalendermonate der Pflichtversicherung, Doppelte zählen einmal; `satz`: Versichertenanteil in Hunderttausendsteln.
    `none`, wenn die Höchstbeitragsgrundlage für das Jahr nicht vorliegt.
    @key p24b/abs1 @key p24b/abs2 -/
def erstattung (jahr summe satz : Nat) (monate : List Nat) : Option Nat :=
  (ASVG.Rueckforderung69.ueberschreitung jahr summe monate).map (fun u => (2 * u * satz + 100000) / 200000)

/-- § 24b Abs 3: Bis 30. Juni des Jahres nach der gänzlichen Entrichtung; erstmals 30. Juni 2020.
    @key p24b/abs3 -/
def erstattungsfristEnde (jahrDerEntrichtung : Nat) : Option Datum := ASVG.Rueckforderung69.erstattungsfrist jahrDerEntrichtung

/-- § 24b Abs 4: Aufteilung nach dem Verhältnis der Beitragsgrundlagen (Anteil dieses Trägers; abgerundet).
    @key p24b/abs4/satz1 @key p24b/abs4/satz2 -/
def anteilTraeger (betrag grundlageDieses grundlageAlle : Nat) : Nat := if grundlageAlle = 0 then 0 else betrag * grundlageDieses / grundlageAlle

/-! ## Beispiele -/

/-- Befund: Die Beitragsart hängt am Personenkreis; Pensionisten nach Z 18, 29 und 30 fallen unter § 73 ASVG. -/
theorem bkuvg_saetze_kreise :
    beitragsart (.z 1) false = some .allgemein ∧ beitragsart (.z 17) false = some .allgemein ∧
    beitragsart (.z 25) false = some .abs1a ∧ beitragsart (.z 22) true = some .abs1a ∧ beitragsart (.z 22) false = some .allgemein ∧
    beitragsart (.z 5) true = some .abs1b ∧ beitragsart (.z 5) false = some .allgemein ∧ beitragsart .z34ab false = some .abs1b ∧
    beitragsart (.z 38) false = some .abs1c ∧ beitragsart (.z 18) false = none ∧ beitragsart .abs6 false = none ∧
    zusatzsatz (.z 7) = 1900 ∧ zusatzsatz (.z 12) = 1900 ∧ zusatzsatz .z14b = 1900 ∧ zusatzsatz .z34c = 1250 ∧ zusatzsatz (.z 36) = 1250 ∧
    zusatzsatz (.z 1) = 0 := by decide

/-- Beispiele zur Grundlage je Gruppe. -/
theorem bkuvg_grundlagenarten :
    grundlagenart (.z 1) = .bezug ∧ grundlagenart (.z 7) = .pensionsleistung ∧ grundlagenart (.z 8) = .entschaedigung ∧
    grundlagenart (.z 12) = .leistungen ∧ grundlagenart (.z 17) = .entgeltUndVerguetungen ∧ grundlagenart (.z 19) = .ausbildungsbeitrag ∧
    grundlagenart (.z 25) = .entgelt49 ∧ grundlagenart (.z 23) = .lehrbeauftragtenbeitrag ∧ grundlagenart (.z 18) = .nichtGeregelt ∧
    grundlagenart (.z 13) = .nichtGeregelt ∧
    bezugsgrundlage [(.gehalt, 300000), (.haushaltsUndKinderzulage, 2000), (.anspruchsbegruendendeNebengebuehr, 5000), (.sonstiges, 700)] = 302000 ∧
    grundlageJahresbezug 4200000 = 350000 ∧ grundlageKarenz 300000 34 = 310200 ∧ grundlageNachKuerzung true 100000 300000 = 300000 ∧
    grundlageNachKuerzung false 100000 300000 = 100000 ∧ mehrfachGrundlagen 741000 [800000, 100000] = [741000, 100000] ∧
    grundlageSelbstversichert2027 = 55110 ∧ beitragsbedarf 1000 400 = 600 := by decide

/-- Beispiele zur geringfügigen Tätigkeit. -/
theorem bkuvg_geringfuegige_beitraege :
    grundlageGeringfuegig 360000 6 = some 60000 ∧ grundlageGeringfuegig 360000 0 = none ∧
    pauschalbeitrag 741000 0 60000 = 2400 ∧ pauschalbeitrag 741000 721000 60000 = 800 ∧ pauschalbeitrag 741000 800000 60000 = 0 ∧
    pauschalbeitragNachAsvg (.z 25) = true ∧ pauschalbeitragNachAsvg (.z 17) = false ∧
    pauschalbeitragSonderzahlung 741000 1600000 = 59280 ∧
    nachweisMassgeblich 2026 ⟨2027, 6, 30⟩ = ja ∧ nachweisMassgeblich 2026 ⟨2027, 8, 1⟩ = nein := by decide +kernel

/-- Befund: Der Zusatzbeitrag wird nur auf Antrag und nur bei den genannten Gruppen einbehalten. -/
theorem bkuvg_zusatzbeitrag_einbehalt :
    zusatzEinzahlung (.z 1) true = .einbehalt ∧ zusatzEinzahlung (.z 1) false = .selbst ∧ zusatzEinzahlung (.z 17) true = .einbehalt ∧
    zusatzEinzahlung (.z 25) true = .selbst ∧
    schutzbeduerftig 100000 100000 = ja ∧ schutzbeduerftig 100001 100000 = offen := by decide

/-- Befund: Bei Karenzurlaub bis zu einem Monat oder auf Antrag trägt die versicherte Person alles, bei Elternkarenz der Dienstgeber. -/
theorem bkuvg_karenz_beitraege :
    karenzTraeger .kurz = .versicherter ∧ karenzTraeger .antrag = .versicherter ∧ karenzTraeger .eltern = .dienstgeber ∧
    beitragDienstgeberUnterschied false 7635 400000 300000 = 7635 ∧ beitragDienstgeberUnterschied true 7635 400000 300000 = 0 ∧
    beitragRuhtPraesenz true false = true ∧ beitragRuhtPraesenz true true = false ∧ beitragRuhtPraesenz false false = false := by decide

/-- Beispiele zur ausländischen Rente. -/
theorem bkuvg_auslandsrente :
    auslandsrentePflicht .verordnung883 true = true ∧ auslandsrentePflicht .keine true = false ∧
    auslandsrentePflicht .abkommenMitKv false = false ∧ zustaendig true true = .hoehereLeistung ∧ zustaendig true false = .hoehereLeistung ∧
    zustaendig false true = .pva ∧ zustaendig false false = .bvaeb ∧ restbetrag 500 300 .verordnung883 = some 200 ∧
    restbetrag 500 300 .verordnung1408 = none ∧ vorschreibungAbstand false 12 = true ∧ vorschreibungAbstand false 13 = false ∧
    vorschreibungAbstand true 1 = false ∧ schuldetAuslandsrenteSelbst false 500 0 .verordnung883 = true ∧
    schuldetAuslandsrenteSelbst true 500 300 .verordnung883 = true ∧ schuldetAuslandsrenteSelbst true 501 500 .verordnung883 = true ∧
    schuldetAuslandsrenteSelbst true 500 500 .verordnung883 = false ∧
    schuldetAuslandsrenteSelbst true 500 300 .verordnung1408 = false := by decide +kernel

/-- Befund: Beiträge bis zum 15., Sonder- und Pauschalbeiträge binnen 14 Tagen; der 15. Mai 2027 ist ein Samstag und der 17. Mai Pfingstmontag, Zinsen sind bis 18. Mai offen. -/
theorem bkuvg_faelligkeit_15 :
    faellig 2027 3 false = ⟨2027, 3, 15⟩ ∧ faellig 2027 3 true = ⟨2028, 1, 15⟩ ∧ faelligSonder ⟨2027, 6, 1⟩ = ⟨2027, 6, 15⟩ ∧
    faelligPauschal ⟨2027, 6, 1⟩ = ⟨2027, 6, 15⟩ ∧ verzugszinsen ⟨2027, 5, 15⟩ ⟨2027, 5, 15⟩ = nein ∧
    verzugszinsen ⟨2027, 5, 15⟩ ⟨2027, 5, 18⟩ = offen ∧ verzugszinsen ⟨2027, 5, 15⟩ ⟨2027, 5, 19⟩ = ja ∧
    abfuhr false true = .dienstgeber ∧ abfuhr true true = .versicherter ∧ abfuhr true false = .dienstgeber ∧
    hoechstabzug true 10000 50000 = 20000 ∧ hoechstabzug true 10000 15000 = 15000 ∧ hoechstabzug false 10000 50000 = 50000 := by decide +kernel

/-- Befund: Wer im Jahr 2027 mehr als je Pflichtmonat 35 Tages-Höchstbeitragsgrundlagen (8 645 Euro) an Grundlagen hat, bekommt den Anteil auf den Überschuss zurück. -/
theorem bkuvg_erstattung_35 :
    erstattung 2027 900000 4100 [1] = some 1456 ∧ erstattung 2027 864500 4100 [1] = some 0 ∧
    erstattung 2027 800000 4100 [1] = some 0 ∧ erstattung 2027 1800000 4100 [1, 2] = some 2911 ∧
    erstattung 2027 900000 4100 [1, 1] = some 1456 ∧ erstattung 2028 900000 4100 [1] = none ∧
    erstattungsfristEnde 2027 = some ⟨2028, 6, 30⟩ ∧ erstattungsfristEnde 2018 = none ∧
    anteilTraeger 1000 3 4 = 750 ∧ anteilTraeger 1000 1 0 = 0 ∧
    selbstversicherungBeitrag ⟨2027, 1, 1⟩ = some 2474 ∧ selbstversicherungBeitrag ⟨2026, 12, 31⟩ = some 2365 ∧
    selbstversicherungBeitrag ⟨2028, 1, 1⟩ = none ∧ praesenzPauschale 2000 = ASVG.Faelligkeit58.praesenzPauschaleMonat 2000 := by decide +kernel

/-- Tabelle je Ziffer: Grundlagenart und Beitragsart (ohne und mit Überleitung aus der VAEB 2019). -/
theorem bkuvg_tabelle_beitragsgrundlage :
    musterNr.map grundlagenart =
      [AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.bezug, AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.bezug,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.bezug, AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.bezug,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.bezug, AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.pensionsleistung,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entschaedigung,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entschaedigung,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entschaedigung,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entschaedigung,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.leistungen,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entschaedigung,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entgeltUndVerguetungen,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.ausbildungsbeitrag,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entgelt49, AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entgelt49,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.lehrbeauftragtenbeitrag,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entgelt49, AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entgelt49,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entgelt49, AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entgelt49,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entgelt49, AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entgelt49,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entgelt49,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entgelt49,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.pensionsleistung,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entgelt49, AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entgelt49,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entgelt49,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.nichtGeregelt, AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.bezug,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.pensionsleistung,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entgelt49,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.pensionsleistung,
      AustrianLawLean.BKUVG.BeitraegeKrankenversicherung.Grundlagenart.entgelt49] ∧
    musterNr.map (beitragsart · false) =
      [some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), none, some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1a),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1a), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1a),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1a), none, none, some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1a),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1a), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1a),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1b),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1b), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1a),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1c), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1b), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1b), none] ∧
    musterNr.map (beitragsart · true) =
      [some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1b), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), none, some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1a), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1a),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1a), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1a),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1a), none, none, some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1a),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1a), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1a),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1b),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1b), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1a),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1c), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.allgemein),
      some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1b), some (AustrianLawLean.BKUVG.Beitraege.Beitragsart.abs1b), none] := by decide

/-- Wem der Zusatzbeitrag auf Antrag einbehalten wird und wer den Pauschalbeitrag nach ASVG hat. -/
theorem bkuvg_tabelle_einbehalt :
    musterNr.filter (fun n => zusatzEinzahlung n true == .einbehalt) =
      [AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 1, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 2, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 7,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 8, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 9, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 10,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 11, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 12,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 17, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 18,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z14b] ∧
    musterNr.filter pauschalbeitragNachAsvg =
      [AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 25, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 26,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 27, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 28,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 31, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 32,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 33, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 35,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 37, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z34ab] := by decide

/-- Rundung und Grenztage: große Beträge zeigen den Satz auf den Cent, die Nachweisfrist endet am 30. Juni 2028 (Freitag). -/
theorem bkuvg_zahlen_beitraege :
    pauschalbeitrag (2 * 1000000000000) 0 1000000000000 = 40000000000 ∧
    pauschalbeitragSonderzahlung 1000000000000 1000000000000 = 40000000000 ∧
    beitragDienstgeberUnterschied false 3535 1000000000000 0 = 35350000000 ∧
    erstattung 2027 1000000864500 4100 [1] = some 41000000000 ∧ erstattung 2027 865000 4100 [1] = some 21 ∧
    beitragDienstgeberUnterschied false 3535 10000 0 = 354 ∧ grundlageKarenz 500 1 = 501 ∧
    anteilTraeger 100 1 3 = 33 ∧ anteilTraeger 100 1 1 = 100 ∧ anteilTraeger 100 1 0 = 0 ∧
    grundlageKarenz 1000000000000 34 = 1034000000000 ∧
    selbstversicherungBeitrag ⟨2025, 7, 1⟩ = some 2204 ∧ selbstversicherungBeitrag ⟨2024, 7, 1⟩ = none ∧
    nachweisMassgeblich 2027 ⟨2028, 6, 30⟩ = AustrianLawLean.Grundlagen.Wertung.Wertung.ja ∧
    nachweisMassgeblich 2027 ⟨2028, 7, 1⟩ = AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by decide +kernel

end AustrianLawLean.BKUVG.BeitraegeKrankenversicherung
