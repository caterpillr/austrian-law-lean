import AustrianLawLean.MSchG.Mutterschutz
import AustrianLawLean.MSchG.BefristungEntgelt10
import AustrianLawLean.Grundlagen.Datum

/-!
# Landarbeitsgesetz 2021: Mutterschutz, Beschäftigungsverbote und verbotene Arbeiten (§§ 169 bis 175 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 169 (`NOR40232788`), § 170 (`NOR40262524`), § 171 (`NOR40232790`), § 172 (`NOR40232791`), § 173 (`NOR40232792`), § 174 (`NOR40232793`), § 175 (`NOR40232794`).

Zitate:
* **§ 172 Abs 1 Satz 3 LAG** (gekürzt): Die Schutzfrist nach der Entbindung verlängert sich um die Verkürzung der Achtwochenfrist, „höchstens jedoch auf 16 Wochen“.
* **§ 174 Abs 1 LAG:** „Werdende und stillende Mütter dürfen in der Zeit von 19 Uhr bis 5 Uhr nicht beschäftigt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS (Justiz), Abfragen „LAG §N“ zu den Paragraphen dieses Moduls am 1. Jänner 2027: keine Treffer. Das heißt nur, dass unter dieser Norm nichts anderes verzeichnet ist; VwGH und VfGH wurden nicht abgefragt. Entscheidungen zum MSchG sind Entscheidungen zu einem anderen Gesetz.

## Vergleich mit dem MSchG

| LAG | MSchG | Ergebnis |
|---|---|---|
| § 170 Abs 1, 2 | § 3 Abs 1 bis 3 | gleich (Zeugnis der Amtsärztin für nicht genannte Indikationen in beiden Gesetzen) |
| § 170 Abs 3 | § 3 Abs 4, 5 | Das LAG verlangt den Hinweis auf den Beginn der Achtwochenfrist, nennt aber keine Mitteilung des Entbindungstermins ohne Verlangen |
| § 170 Abs 4 | § 3 Abs 6 | Meldung an die Land- und Forstwirtschaftsinspektion mit Name, Alter, Tätigkeit |
| § 171 | § 4 | weitgehend gleich (auch das Holzschälen); **abweichend**: Pflege seuchenkranker Tiere nur im LAG; beim Stehen verbietet das LAG nach der 20. Woche ständiges Stehen, das MSchG mehr als vier Stunden; bei Maschinen reicht im LAG jede hohe Beanspruchung, das MSchG nennt die Beanspruchung der Füße |
| § 172 | § 5 | gleich in der Dauer, `MSchG.Mutterschutz.schutzfristNachWochen` |
| § 174 Abs 1 | § 6 Abs 1, 2 | Nachtruhe 19 bis 5 Uhr ohne Ausnahmen (MSchG 20 bis 6 Uhr mit Ausnahmen): **abweichend**, `lag_nachtarbeitVerboten` |
| § 174 Abs 2 | § 7 Abs 1, 2 | nur zwei Ausnahmen (Almausschank und Buschenschank; bisherige Wochenendarbeit): **abweichend** |
| § 174 Abs 3 | § 8 | keine Überstunden, höchstens 9 Stunden und 40 Stunden |

## Annahmen und Lesarten

1. Lasten: „mehr als“ ist streng; genau 5 kg sind noch erlaubt.
2. § 170 Abs 2a gilt seit dem auf die Kundmachung von BGBl. I Nr. 64/2024 folgenden Tag, 5. Juli 2024 (§ 430 Abs 12); früher ist die Antwort offen.
3. Die Fristen vor und nach der Geburt rechnen in ganzen Wochen.
4. § 170 Abs 3 Satz 2: Ob ein früherer Hinweis als „innerhalb der vierten Woche“ genügt, sagt das Gesetz nicht (offen). Eine Folge der Versäumung nennt es auch nicht.
5. Die einzelnen Verbote des § 171 sind Beispiele („insbesondere“). Ergibt eine Funktion, dass ein Beispiel nicht zutrifft, kann die Arbeit trotzdem nach Abs 1 Satz 1 verboten sein.
6. § 171 Abs 1 Z 6: Vor der 20. Schwangerschaftswoche hängt das Verbot der Akkordarbeit an der Überforderung (Eingabe).

## Nicht modelliert

* `@nicht-modelliert 20011524/p170/abs2/satz2: Verordnungsermächtigung.`
* `@nicht-modelliert 20011524/p170/abs2/z1: Verordnungsinhalt.`
* `@nicht-modelliert 20011524/p170/abs2/z2: Verordnungsinhalt.`
* `@nicht-modelliert 20011524/p170/abs2/z3: Verordnungsinhalt.`
* `@nicht-modelliert 20011524/p170/abs3/satz1: Mitteilung der Schwangerschaft, Pflicht ohne genannte Folge.`
* `@nicht-modelliert 20011524/p170/abs3/satz3: Ärztliche Bescheinigung auf Verlangen.`
* `@nicht-modelliert 20011524/p170/abs3/satz4: Kosten eines weiteren verlangten Nachweises trägt der Betrieb.`
* `@nicht-modelliert 20011524/p171/abs1/satz1: Ob eine Arbeit schwer oder schädlich ist, ist eine Tatfrage.`
* `@nicht-modelliert 20011524/p173/abs1: Mitteilung, dass gestillt wird.`
* `@nicht-modelliert 20011524/p173/abs2/satz1: Ob eine Arbeit beim Stillen schädlich ist, ist eine Tatfrage.`
* `@nicht-modelliert 20011524/p173/abs4: Mitteilung, dass nicht mehr gestillt wird.`
* `@nicht-modelliert 20011524/p171/abs3: Entscheidungsbefugnis im Zweifel.`
* `@nicht-modelliert 20011524/p171/abs1/z2: Gefahr der Berufserkrankung ist eine Tatfrage.`
* `@nicht-modelliert 20011524/p171/abs1/z3: Aufzählung der Stoffe ist eine Tatfrage.`
* `@nicht-modelliert 20011524/p171/abs1/z4: Beanspruchung ist eine Tatfrage.`
* `@nicht-modelliert 20011524/p171/abs1/z10: Verweis auf biologische Arbeitsstoffe.`
* `@nicht-modelliert 20011524/p172/abs4: Maßnahmen der Bezirksverwaltungsbehörde sind Ermessen.`
* `@nicht-modelliert 20011524/p173/abs3: Entscheidungsbefugnis im Zweifel.`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 169 bis 175 LAG (Beschäftigungsverbote, verbotene Arbeiten, Nacht und Sonntag) | `lag_nachtarbeitVerboten`, `lag_lasten_grenzen`, `lag_schutzfrist_grenzen`

namespace AustrianLawLean.LAG.Mutterschutz

open Grundlagen Grundlagen.Wertung

/-- Was bei einer Gefährdung zu tun ist. -/
inductive Massnahme
  | arbeitsbedingungenAendern
  | andererArbeitsplatz
  | freistellung
  | keine
  deriving DecidableEq, Repr

/-- § 169: Reihenfolge der Maßnahmen bei einer festgestellten Gefahr.
    @key 20011524/p169/abs1, 20011524/p169/abs2/satz1, 20011524/p169/abs2/satz2 -/
def lag_gefaehrdungMassnahme (gefahr aenderungMoeglichUndZumutbar geeigneterArbeitsplatz : Bool) : Massnahme :=
  if !gefahr then .keine
  else if aenderungMoeglichUndZumutbar then .arbeitsbedingungenAendern
  else if geeigneterArbeitsplatz then .andererArbeitsplatz
  else .freistellung

/-- § 170 Abs 1 und 2: Beschäftigungsverbot vor der Geburt (letzte acht Wochen oder Facharztzeugnis).
    @key 20011524/p170/abs1/satz1, 20011524/p170/abs1/satz2, 20011524/p170/abs2/satz1, 20011524/p170/abs2/s1 -/
def lag_verbotVorGeburt (wochenBisEntbindung : Nat) (zeugnis : Bool) : Bool :=
  AustrianLawLean.MSchG.Mutterschutz.beschaeftigungsverbotVorGeburt wochenBisEntbindung zeugnis

/-- Liegt die Entbindung früher oder später als im Zeugnis? In ganzen Wochen. -/
inductive Abweichung
  | keine
  | frueher (wochen : Nat)
  | spaeter (wochen : Nat)
  deriving DecidableEq, Repr

/-- § 170 Abs 1 Satz 3: Länge der Achtwochenfrist in Wochen, wenn die Entbindung früher oder später als im Zeugnis liegt.
    @key 20011524/p170/abs1/satz3 -/
def lag_achtwochenfristWochen : Abweichung → Nat
  | .keine => AustrianLawLean.MSchG.Mutterschutz.fristVorWochen 0
  | .frueher w => AustrianLawLean.MSchG.Mutterschutz.fristVorWochen w
  | .spaeter w => AustrianLawLean.MSchG.Mutterschutz.fristVorWochenSpaeter w

/-- § 170 Abs 2a: Ab wann gilt das Verbot nach Abs 2, wenn das Arbeitsverhältnis bei Vorlage des Zeugnisses karenziert ist? Erst nach Ende der Karenz (`karenzEnde`: ihr letzter Tag). `none` für Vorlagen vor dem 5. Juli 2024 (offen).
    @key 20011524/p170/abs2a -/
def lag_zeugnisVerbotAb (vorlage : Datum) (karenzEnde : Option Datum) : Option Datum :=
  if Datum.lt vorlage ⟨2024, 7, 5⟩ then none
  else match karenzEnde with
    | some e => if Datum.le vorlage e then some e.folgetag else some vorlage
    | none => some vorlage

/-- § 170 Abs 3 Satz 2: Wurde in der vierten Woche vor Beginn der Achtwochenfrist auf diesen hingewiesen? `tageVorBeginn` sind die Tage zwischen Hinweis und Beginn (28 bis 22 ist die vierte Woche davor). Ein früherer Hinweis ist offen (Annahme 4).
    @key 20011524/p170/abs3/satz2 -/
def lag_hinweisRechtzeitig (tageVorBeginn : Nat) : Wertung :=
  if 28 < tageVorBeginn then .offen else .ofBool (decide (22 ≤ tageVorBeginn))

/-- § 170 Abs 4: Ist die Meldung an die Inspektion vollständig?
    @key 20011524/p170/abs4/satz1, 20011524/p170/abs4/satz2 -/
def lag_inspektionsmeldungVollstaendig (name alter taetigkeit : Bool) : Bool := name && alter && taetigkeit

/-- § 170 Abs 5: Entgeltfortzahlung für notwendige Vorsorgeuntersuchungen außerhalb der möglichen Zeit.
    @key 20011524/p170/abs5 -/
def lag_vorsorgeEntgelt (notwendigSchwangerschaftsbedingt ausserhalbUnmoeglich ausserhalbUnzumutbar : Bool) : Bool :=
  AustrianLawLean.MSchG.BefristungEntgelt10.vorsorgeEntgelt notwendigSchwangerschaftsbedingt ausserhalbUnmoeglich ausserhalbUnzumutbar

/-- § 171 Abs 1 Z 1: Ist das Heben oder Bewegen ohne Hilfsmittel verboten? `bewegen` heißt Bewegen oder Befördern statt Heben.
    @key 20011524/p171/abs1/satz2, 20011524/p171/abs1/z1 -/
def lag_lastVerboten (bewegen regelmaessig : Bool) (kg : Nat) : Bool :=
  let grenze := if bewegen then (if regelmaessig then 8 else 15) else (if regelmaessig then 5 else 10)
  decide (grenze < kg)

/-- § 171 Abs 1 Z 6: Akkord- und leistungsbezogene Arbeit: nach der 20. Woche immer, vorher bei Überforderung verboten.
    @key 20011524/p171/abs1/z6 -/
def lag_akkordVerboten (schwangerschaftswoche : Nat) (uebersteigtKraefte : Bool) : Bool :=
  decide (20 < schwangerschaftswoche) || uebersteigtKraefte

/-- § 171 Abs 1 Z 7: Überwiegendes Stehen ist ohne Sitzgelegenheit verboten; nach der 20. Woche ist ständiges Stehen auch mit Sitzgelegenheit verboten.
    @key 20011524/p171/abs1/z7 -/
def lag_stehenVerboten (schwangerschaftswoche : Nat) (ueberwiegendStehend staendigStehend sitzgelegenheit : Bool) : Bool :=
  (ueberwiegendStehend && !sitzgelegenheit) || (decide (20 < schwangerschaftswoche) && staendigStehend)

/-- § 171 Abs 1 Z 9: Ständiges Sitzen ohne Gelegenheit zu Unterbrechungen.
    @key 20011524/p171/abs1/z9 -/
def lag_sitzenVerboten (staendigSitzend unterbrechungen : Bool) : Bool := staendigSitzend && !unterbrechungen

/-- § 171 Abs 1 Z 5, 8, 11 und Abs 2: Holzschälen mit Handmessern, Pflege seuchenkranker Tiere, Arbeit auf Beförderungsmitteln, besondere Unfallgefahren sind immer verboten.
    @key 20011524/p171/abs1/z5, 20011524/p171/abs1/z8, 20011524/p171/abs1/z11, 20011524/p171/abs2 -/
def lag_immerVerboten (holzSchaelen seuchenTierpflege befoerderungsmittel besondereUnfallgefahr : Bool) : Bool :=
  holzSchaelen || seuchenTierpflege || befoerderungsmittel || besondereUnfallgefahr

/-- § 171 Abs 4: Strecken, Erschütterungen, Gerüche und psychische Belastungen sind erst verboten, wenn die Inspektion so entscheidet.
    @key 20011524/p171/abs4/satz1, 20011524/p171/abs4/z1, 20011524/p171/abs4/z2, 20011524/p171/abs4/z3, 20011524/p171/abs4/s1 -/
def lag_belastungVerboten (liegtVor inspektionEntschieden : Bool) : Bool := liegtVor && inspektionEntschieden

/-- § 171 Abs 5: Nichtraucherinnen dürfen dem Tabakrauch nicht ausgesetzt werden, soweit die Art des Betriebes es gestattet.
    @key 20011524/p171/abs5/satz1, 20011524/p171/abs5/satz2 -/
def lag_tabakrauchVerboten (rauchtSelbst betriebGestattetSchutz : Bool) : Bool := !rauchtSelbst && betriebGestattetSchutz

/-- § 172 Abs 1: Schutzfrist nach der Entbindung in Wochen.
    @key 20011524/p172/abs1/satz1, 20011524/p172/abs1/satz2, 20011524/p172/abs1/satz3 -/
def lag_schutzfristNachWochen (besonders : Bool) (verkuerzung : Nat) : Nat :=
  AustrianLawLean.MSchG.Mutterschutz.schutzfristNachWochen besonders verkuerzung

/-- § 172 Abs 1 und Abs 2 Satz 1: Ist die Beschäftigung nach der Entbindung noch ganz verboten? Bis zum Ablauf der Schutzfrist und danach, solange die Arbeitnehmerin arbeitsunfähig ist.
    @key 20011524/p172/abs2/satz1 -/
def lag_verbotNachGeburt (wochenSeitEntbindung : Nat) (besonders : Bool) (verkuerzung : Nat) (arbeitsunfaehig : Bool) : Bool :=
  decide (wochenSeitEntbindung < lag_schutzfristNachWochen besonders verkuerzung) || arbeitsunfaehig

/-- § 172 Abs 2 Satz 2 und 3: Geht der Entgeltanspruch wegen Säumnis verloren, solange sie dauert? Wenn die Arbeitsunfähigkeit nicht ohne Verzug mitgeteilt oder eine verlangte Bestätigung nicht vorgelegt wird. Ob überhaupt Entgelt gebührt, sagt der Absatz nicht.
    @key 20011524/p172/abs2/satz2, 20011524/p172/abs2/satz3 -/
def lag_entgeltverlustWegenSaeumnis (mitgeteilt bestaetigungVerlangt bestaetigungVorgelegt : Bool) : Bool :=
  !mitgeteilt || (bestaetigungVerlangt && !bestaetigungVorgelegt)

/-- Die Arbeiten des § 171 Abs 1 in der Reihenfolge seiner Ziffern 1 bis 11. -/
inductive VerboteneArbeit
  | lasten
  | berufserkrankung
  | gefaehrlicheStoffe
  | maschinen
  | holzSchaelen
  | akkord
  | stehen
  | tierseuchen
  | sitzen
  | biologischeArbeitsstoffe
  | befoerderungsmittel
  deriving DecidableEq, Repr

/-- § 172 Abs 3: Ist diese Arbeit bis zum Ablauf von zwölf Wochen nach der Entbindung verboten? Genannt sind § 171 Abs 1 Z 1, 2, 3, 5, 6 und 7. Das volle Verbot nach Abs 1 (`lag_verbotNachGeburt`) geht vor.
    @key 20011524/p172/abs3 -/
def lag_nachEntbindungVerboten (wochenSeitEntbindung : Nat) (a : VerboteneArbeit) : Bool :=
  decide (wochenSeitEntbindung < 12) &&
    [VerboteneArbeit.lasten, .berufserkrankung, .gefaehrlicheStoffe, .holzSchaelen, .akkord, .stehen].contains a

/-- § 173 Abs 2: Ist diese Arbeit für eine stillende Mutter verboten? Genannt sind § 171 Abs 1 Z 1, 2, 3, 6 und 8, aber nur als Beispiele; für andere Arbeiten kommt es auf die Schädlichkeit an (`offen`).
    @key 20011524/p173/abs2/satz2 -/
def lag_stillendeVerboten (stillt : Bool) (a : VerboteneArbeit) : Wertung :=
  if !stillt then .nein
  else if [VerboteneArbeit.lasten, .berufserkrankung, .gefaehrlicheStoffe, .akkord, .tierseuchen].contains a then .ja
  else .offen

/-- § 174 Abs 1: Werdende und stillende Mütter: Arbeit zwischen 19 und 5 Uhr (`minute` seit Mitternacht) ist verboten.
    @key 20011524/p174/abs1 -/
def lag_nachtarbeitVerboten (minute : Nat) : Bool := decide (1140 ≤ minute) || decide (minute < 300)

/-- § 174 Abs 2: Darf eine werdende oder stillende Mutter an Sonn- oder Feiertagen beschäftigt werden? Nur im Almausschank und in der Buschenschank (§ 164 Abs 1 Z 2) oder, wenn schon vor der Meldung ausschließlich an solchen Tagen und am Samstag gearbeitet wurde, im bisherigen Ausmaß.
    @key 20011524/p174/abs2/satz1, 20011524/p174/abs2/satz2, 20011524/p174/abs2/z1, 20011524/p174/abs2/z2 -/
def lag_sonntagsarbeitZulaessig (almOderBuschenschank nurWochenendeVorher imBisherigenAusmass : Bool) : Bool :=
  almOderBuschenschank || (nurWochenendeVorher && imBisherigenAusmass)

/-- § 174 Abs 3: Ist die Arbeit der Dauer nach unzulässig? Keine Überstunden, höchstens neun Stunden täglich und 40 wöchentlich.
    @key 20011524/p174/abs3/satz1, 20011524/p174/abs3/satz2 -/
def lag_arbeitsdauerUnzulaessig (ueberstunden : Bool) (tagStunden wochenStunden : Nat) : Bool :=
  ueberstunden || decide (9 < tagStunden) || decide (40 < wochenStunden)

/-- § 175: Muss eine Möglichkeit zum Hinlegen bestehen? Nicht außerhalb von Betriebsgebäuden und ortsgebundenen Anlagen.
    @key 20011524/p175/abs1, 20011524/p175/abs2 -/
def lag_ruhemoeglichkeitErforderlich (schwangerOderStillend ausserhalbDerGebaeude : Bool) : Bool :=
  schwangerOderStillend && !ausserhalbDerGebaeude

/-- **Lasten:** genau an der Grenze erlaubt, darüber verboten. -/
theorem lag_lasten_grenzen :
    lag_lastVerboten false true 5 = false ∧ lag_lastVerboten false true 6 = true ∧ lag_lastVerboten false false 10 = false ∧
      lag_lastVerboten false false 11 = true ∧ lag_lastVerboten true true 8 = false ∧ lag_lastVerboten true true 9 = true ∧
      lag_lastVerboten true false 15 = false ∧ lag_lastVerboten true false 16 = true := by decide

/-- **Nacht, Sonntag, Dauer:** 19 Uhr ist schon verboten, 5 Uhr wieder erlaubt. -/
theorem lag_nacht_grenzen :
    lag_nachtarbeitVerboten 1139 = false ∧ lag_nachtarbeitVerboten 1140 = true ∧ lag_nachtarbeitVerboten 299 = true ∧
      lag_nachtarbeitVerboten 300 = false ∧ lag_arbeitsdauerUnzulaessig false 9 40 = false ∧
      lag_arbeitsdauerUnzulaessig false 10 30 = true ∧ lag_arbeitsdauerUnzulaessig false 8 41 = true ∧
      lag_arbeitsdauerUnzulaessig true 5 20 = true ∧ lag_sonntagsarbeitZulaessig true false false = true ∧
      lag_sonntagsarbeitZulaessig false true true = true ∧ lag_sonntagsarbeitZulaessig false true false = false ∧
      lag_sonntagsarbeitZulaessig false false true = false := by decide

/-- **Schutzfrist:** acht, zwölf oder höchstens sechzehn Wochen. -/
theorem lag_schutzfrist_grenzen :
    lag_schutzfristNachWochen false 0 = 8 ∧ lag_schutzfristNachWochen true 0 = 12 ∧ lag_schutzfristNachWochen true 6 = 16 ∧
      lag_schutzfristNachWochen false 2 = 10 ∧ lag_achtwochenfristWochen (.frueher 3) = 5 ∧ lag_achtwochenfristWochen (.spaeter 2) = 10 ∧
      lag_achtwochenfristWochen .keine = 8 ∧
      lag_nachEntbindungVerboten 11 .stehen = true ∧ lag_nachEntbindungVerboten 12 .stehen = false ∧
      lag_verbotNachGeburt 7 false 0 false = true ∧ lag_verbotNachGeburt 8 false 0 false = false ∧
      lag_verbotNachGeburt 8 false 0 true = true ∧ lag_verbotNachGeburt 11 true 0 false = true := by decide

/-- **Stehen, Akkord, Sitzen, Belastung:** nach der 20. Woche strenger; Hinweis in der vierten Woche vor der Achtwochenfrist. -/
theorem lag_arbeitsverbote_grenzen :
    lag_akkordVerboten 21 false = true ∧ lag_akkordVerboten 20 false = false ∧ lag_akkordVerboten 5 true = true ∧
      lag_stehenVerboten 20 false true true = false ∧ lag_stehenVerboten 21 false true true = true ∧
      lag_stehenVerboten 10 true false false = true ∧ lag_stehenVerboten 10 true false true = false ∧
      lag_sitzenVerboten true false = true ∧ lag_sitzenVerboten true true = false ∧
      lag_belastungVerboten true false = false ∧ lag_belastungVerboten true true = true ∧
      lag_tabakrauchVerboten true true = false ∧ lag_tabakrauchVerboten false true = true ∧
      lag_immerVerboten false false false false = false ∧ lag_immerVerboten false true false false = true ∧
      lag_hinweisRechtzeitig 28 = .ja ∧ lag_hinweisRechtzeitig 22 = .ja ∧ lag_hinweisRechtzeitig 29 = .offen ∧
      lag_hinweisRechtzeitig 21 = .nein := by decide

/-- **Karenz und Zeugnis:** Das Verbot beginnt erst nach dem Ende der Karenz; vor dem 5. Juli 2024 offen. -/
theorem lag_zeugnis_karenz :
    lag_zeugnisVerbotAb ⟨2026, 3, 1⟩ (some ⟨2026, 8, 31⟩) = some ⟨2026, 9, 1⟩ ∧
      lag_zeugnisVerbotAb ⟨2026, 3, 1⟩ (some ⟨2026, 2, 28⟩) = some ⟨2026, 3, 1⟩ ∧
      lag_zeugnisVerbotAb ⟨2024, 7, 4⟩ none = none ∧ lag_zeugnisVerbotAb ⟨2024, 7, 5⟩ none = some ⟨2024, 7, 5⟩ := by
  decide +kernel

/-- Die Stufen bei Gefährdung: ändern, versetzen, freistellen. -/
theorem lag_gefaehrdung_stufen :
    lag_gefaehrdungMassnahme false true true = .keine ∧
      lag_gefaehrdungMassnahme true true true = .arbeitsbedingungenAendern ∧
      lag_gefaehrdungMassnahme true false true = .andererArbeitsplatz ∧
      lag_gefaehrdungMassnahme true false false = .freistellung := by decide

/-- Fristen vor der Geburt: Zeugnis und Vorlage am letzten Tag der Karenz. -/
theorem lag_vor_geburt_grenzen :
    lag_verbotVorGeburt 10 true = true ∧ lag_verbotVorGeburt 10 false = false ∧
      lag_zeugnisVerbotAb ⟨2025, 1, 10⟩ (some ⟨2025, 1, 10⟩) = some ⟨2025, 1, 11⟩ := by decide

/-- Meldung, Vorsorgeentgelt, Arbeitsunfähigkeit und Ruhemöglichkeit an Fällen. -/
theorem lag_meldung_und_entgelt :
    lag_inspektionsmeldungVollstaendig true true true = true ∧
      lag_inspektionsmeldungVollstaendig false true true = false ∧
      lag_inspektionsmeldungVollstaendig true false true = false ∧
      lag_inspektionsmeldungVollstaendig true true false = false ∧
      lag_vorsorgeEntgelt true true false = true ∧ lag_vorsorgeEntgelt true false true = true ∧
      lag_vorsorgeEntgelt false true true = false ∧ lag_vorsorgeEntgelt true false false = false ∧
      lag_entgeltverlustWegenSaeumnis true false false = false ∧ lag_entgeltverlustWegenSaeumnis false false false = true ∧
      lag_entgeltverlustWegenSaeumnis true true false = true ∧ lag_entgeltverlustWegenSaeumnis true true true = false ∧
      lag_ruhemoeglichkeitErforderlich true false = true ∧ lag_ruhemoeglichkeitErforderlich false false = false ∧
      lag_ruhemoeglichkeitErforderlich true true = false := by decide

/-- Die immer verbotenen Arbeiten und die Arbeiten, die nach der Entbindung und beim Stillen verboten bleiben. -/
theorem lag_verbotene_ziffern :
    lag_immerVerboten true false false false = true ∧ lag_immerVerboten false true false false = true ∧
      lag_immerVerboten false false true false = true ∧ lag_immerVerboten false false false true = true ∧
      lag_immerVerboten false false false false = false ∧
      [VerboteneArbeit.lasten, .berufserkrankung, .gefaehrlicheStoffe, .maschinen, .holzSchaelen, .akkord, .stehen, .tierseuchen, .sitzen,
        .biologischeArbeitsstoffe, .befoerderungsmittel].filter (lag_nachEntbindungVerboten 11) =
          [.lasten, .berufserkrankung, .gefaehrlicheStoffe, .holzSchaelen, .akkord, .stehen] ∧
      [VerboteneArbeit.lasten, .berufserkrankung, .gefaehrlicheStoffe, .maschinen, .holzSchaelen, .akkord, .stehen, .tierseuchen, .sitzen,
        .biologischeArbeitsstoffe, .befoerderungsmittel].filter (fun a => lag_stillendeVerboten true a == .ja) =
          [.lasten, .berufserkrankung, .gefaehrlicheStoffe, .akkord, .tierseuchen] ∧
      lag_stillendeVerboten true .holzSchaelen = .offen ∧ lag_stillendeVerboten false .lasten = .nein := by decide

end AustrianLawLean.LAG.Mutterschutz
