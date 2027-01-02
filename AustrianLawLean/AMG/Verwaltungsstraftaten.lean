import AustrianLawLean.AMG.Strafen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Arzneimittel: alle Verwaltungsübertretungen (§§ 83, 84 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 83 (`NOR40256854`), § 84 (`NOR40259699`), § 84a (`NOR40143558`).

Jede Ziffer einzeln; die Strafrahmen sind die aus `AMG.Strafen` (7 500 und 25 000 Euro, im Wiederholungsfall 14 000 und 50 000 Euro).

Zitate:
* **§ 83 Abs 1 Schlussteil:** „macht sich, wenn die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, einer Verwaltungsübertretung schuldig und ist mit
  Geldstrafe bis zu 7 500 Euro, im Wiederholungsfalle bis zu 14 000 Euro zu bestrafen.“ **§ 84 Abs 1 Schlussteil:** „Geldstrafe bis zu 25 000 Euro, im Wiederholungsfalle bis zu 50 000 Euro“.
* **§ 84 Abs 3:** Verfall im Straferkenntnis nach den dort genannten Ziffern; „Auf den Verfall kann auch selbständig erkannt werden, wenn keine bestimmte Person verfolgt oder bestraft werden kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit „AMG §N“ und „AMG 1983 §N“ bei Justiz, VwGH und VfGH, nur in den Rechtssätzen (nicht in den Entscheidungstexten). Für § 84a keine Treffer. Zu §§ 83 und 84 nennt RIS viele Rechtssätze zu früheren Fassungen (die Ziffern haben sich seither verschoben); gelesen wurden die ersten zehn je Suche, und davon sind diese hier bedeutsam:

* VwGH 20.11.2013, 2012/10/0237 (ECLI:AT:VWGH:2013:2012100237.X01): Verstöße nach § 83 Abs 1 Z 2 und § 84 Abs 1 Z 3 sind Ungehorsamsdelikte (§ 5 Abs 1 Satz 2 VStG); der Beschuldigte muss glaubhaft machen, dass ihn kein Verschulden trifft.
* VwGH 20.11.2013, 2012/10/0237 (ECLI:AT:VWGH:2013:2012100237.X02): Da es keine Mindeststrafe gibt, kommt die außerordentliche Milderung nach § 20 VStG nicht in Betracht.
* VwGH 18.5.1992, 92/10/0019 (ECLI:AT:VWGH:1992:1992100019.X01 und X02): § 83 Z 6 ist nur erfüllt, wenn Tatbestandsteile der verwiesenen Normen verwirklicht sind; „Abgabe“ schließt dort das Bereithalten zum Verkauf nicht ein.
* VwGH 2004/10/0181 (ECLI:AT:VWGH:2008:2004100181.X02): Eine Rechtsauskunft schließt das Verschulden nur aus, wenn sie von der für den Bereich zuständigen Behörde stammt.

Das Modell rechnet nur Tatbestand, Rahmen und Verfall; Verschulden und Milderung rechnet es nicht.

## Spannungen

### § 56: Zwei Strafrahmen für dieselbe Pflicht

**Art:** Wortlaut. **Wortlaut:** § 83 Abs 1 Z 4a straft die Verletzung der Pflichten „nach § 56“ bis 7 500 Euro, § 84 Abs 1 Z 21 die der Pflichten „nach § 56 Abs. 1“ bis 25 000 Euro. **Rechtsprechung:** keine gelesen.
**Modell:** Bei einem Verstoß gegen Abs 1 ist offen, welcher Rahmen gilt.

### § 83 Abs 1 Z 2 verweist auf § 16b

**Art:** Wortlaut. **Wortlaut:** „entgegen den §§ 16 bis 16b“; das Gesetz enthält zwischen § 16a und § 16c keinen § 16b (§ 94f Abs 4 spricht von § 16b in der Fassung vor 2009). **Rechtsprechung:** keine gelesen.
**Modell:** Der Rahmen gilt für die Verstöße gegen §§ 16 und 16a.

## Annahmen

* **Mitteilungspflicht nach § 24 bei Zulassungen:** § 83 Abs 1 Z 4 nennt nur Bewilligung nach § 7a und Registrierung. Für Inhaber einer Zulassung ist offen, ob ein anderer Tatbestand greift (etwa § 84 Abs 1 Z 12).
* **Vorbereitung:** Abs 2 nennt nur den Versuch; Vorbereitungshandlungen sind offen.
* **Wiederholung:** Wann sie vorliegt, sagt das Gesetz nicht (Eingabe).

## Nicht modelliert

* @nicht-modelliert p84a/t1: Übermittlung der Anzeigendurchschrift durch die Zollbehörden an das Bundesamt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 83, 84 AMG: alle Ziffern mit Strafrahmen, Verfall, Versuch | `amg_strafrahmen_je_paragraph`, `amg_verfall_nur_genannte_ziffern`

namespace AustrianLawLean.AMG.Verwaltungsstraftaten

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung

/-- Die Tatbestände des § 83 Abs 1. -/
inductive Ziffer83 where
  /-- § 83 Abs 1 Z 1: Arzneispezialität entgegen § 15 oder der Verordnung nach § 15 Abs 6 in Verkehr gebracht (Fachinformation). -/
  | unzulaessigeFachinformation
  /-- § 83 Abs 1 Z 1a: als Antragsteller des Parallelimports die Anzeige an Zulassungsinhaber oder Registrierungsinhaber unterlassen (§ 10c Abs 5). -/
  | parallelimportAnzeige
  /-- § 83 Abs 1 Z 2: entgegen §§ 16 bis 16b oder einer Verordnung nach § 16 Abs 5, § 16a Abs 4 oder § 26 Abs 7 in Verkehr gebracht. -/
  | gebrauchsinformation
  /-- § 83 Abs 1 Z 3: entgegen § 17, § 17a oder einer Verordnung nach § 17 Abs 5 oder 9 in Verkehr gebracht. -/
  | kennzeichnung
  /-- § 83 Abs 1 Z 4: als Inhaber einer Bewilligung nach § 7a oder einer Registrierung die Mitteilungspflicht nach § 24 Abs 1, 2, 5 oder 7 verletzt. -/
  | mitteilung24
  /-- § 83 Abs 1 Z 4a: als Zulassungs- oder Registrierungsinhaber den Pflichten nach § 56 nicht nachgekommen. -/
  | informationsbeauftragter
  /-- § 83 Abs 1 Z 5: Arzneimittel entgegen §§ 57, 58, 59, § 59a Abs 5 oder 6 oder der Verordnungen dazu abgegeben. -/
  | abgabeEntgegen
  /-- § 83 Abs 1 Z 5a: Arzneispezialitäten entgegen § 59a Abs 1 bis 3 im Fernabsatz angeboten. -/
  | fernabsatz
  /-- § 83 Abs 1 Z 6: entgegen § 61 abgegeben. -/
  | abgabe61
  /-- § 83 Abs 1 Z 7: als Beschäftigter einen Umstand nach § 71 Abs 1 Z 1 bis 3 nicht unverzüglich gemeldet. -/
  | krankmeldung
  /-- § 83 Abs 1 Z 8: Personen beschäftigt, die nicht nach § 71 Abs 3 belehrt wurden. -/
  | belehrung
  /-- § 83 Abs 1 Z 9: als Bewilligungsinhaber die Meldepflicht nach § 65 Abs 3 verletzt. -/
  | bewilligungMeldung
  /-- § 83 Abs 1 Z 10: als sachkundige Person ohne Qualifikation tätig. -/
  | sachkundigeOhneQualifikation
  /-- § 83 Abs 1 Z 11: als sachkundige Person Pflichten aus der Betriebsordnung verletzt. -/
  | sachkundigePflichten
  /-- § 83 Abs 1 Z 12: als Pharmareferent ohne Voraussetzungen des § 72 oder vorsätzlich entgegen §§ 73, 74 tätig. -/
  | pharmareferent
  /-- § 83 Abs 1 Z 13: als Zulassungs-, Registrierungs- oder Parallelimportinhaber die Pflichten des IX. Abschnitts oder § 94h nicht erfüllt. -/
  | pharmakovigilanzPflichten
  /-- § 83 Abs 1 Z 14: die Meldepflicht nach §§ 75g, 75n oder 75q verletzt. -/
  | meldepflichtNebenwirkung
  /-- § 83 Abs 1 Z 15: als Arzneimittelvermittler ohne Voraussetzungen des § 71a Abs 1 oder gegen die Verordnung tätig. -/
  | arzneimittelvermittler
  /-- § 83 Abs 1 Z 16: als Arzneimittelvermittler die Registrierung nach § 94i Abs 5 versäumt. -/
  | altvermittler
  deriving DecidableEq, Repr

/-- Die Tatbestände des § 84 Abs 1. -/
inductive Ziffer84 where
  /-- § 84 Abs 1 Z 1: Arzneimittel mit schädlichen Wirkungen (§ 3) in Verkehr gebracht. -/
  | schaedlich
  /-- § 84 Abs 1 Z 2: Arzneimittel oder Wirkstoffe entgegen § 4 Abs 1 und 2 oder Verboten des § 4 Abs 3 hergestellt oder in Verkehr gebracht. -/
  | qualitaet
  /-- § 84 Abs 1 Z 3: einer Verordnung nach § 5 Abs 1 zuwidergehandelt. -/
  | verordnung5
  /-- § 84 Abs 1 Z 4: den Verboten des § 6 zuwidergehandelt. -/
  | irrefuehrung
  /-- § 84 Abs 1 Z 5: ohne oder nicht entsprechend Zulassung (§ 7) oder Bewilligung (§ 7a) abgegeben oder bereitgehalten, oder Auflagen nicht erfüllt. -/
  | ohneZulassung
  /-- § 84 Abs 1 Z 6: ohne EU-Zulassung abgegeben. -/
  | ohneEUZulassung
  /-- § 84 Abs 1 Z 6a: Pflichten nach der Verordnung (EG) Nr. 1901/2006 nicht oder nicht rechtzeitig erfüllt. -/
  | kinderarzneimittel
  /-- § 84 Abs 1 Z 7: homöopathische Spezialität ohne Registrierung abgegeben. -/
  | homoeopathikumUnregistriert
  /-- § 84 Abs 1 Z 7a: apothekeneigene Spezialität ohne Registrierung abgegeben. -/
  | apothekeneigenUnregistriert
  /-- § 84 Abs 1 Z 8: traditionelle pflanzliche Spezialität ohne Registrierung abgegeben. -/
  | pflanzlichUnregistriert
  /-- § 84 Abs 1 Z 9: ohne oder nicht entsprechend Parallelimportgenehmigung abgegeben, oder Auflagen nicht erfüllt. -/
  | parallelimport
  /-- § 84 Abs 1 Z 10: als Inhaber die Meldepflicht nach § 21 verletzt. -/
  | meldepflicht21
  /-- § 84 Abs 1 Z 12: Arzneimittel mit nicht akzeptierten Änderungen (Verordnung (EG) Nr. 1234/2008) abgegeben. -/
  | nichtAkzeptierteAenderung
  /-- § 84 Abs 1 Z 13: als Inhaber die Pflichten nach § 24b nicht erfüllt. -/
  | dokumentation
  /-- § 84 Abs 1 Z 14: die Verpflichtung nach § 24 Abs 8 nicht erfüllt. -/
  | paragraph24abs8
  /-- § 84 Abs 1 Z 15: die Pflichten nach § 25a nicht erfüllt. -/
  | abverkauf
  /-- § 84 Abs 1 Z 16: nicht freigegebene Charge in Verkehr gebracht. -/
  | charge
  /-- § 84 Abs 1 Z 17: Import von außerhalb des EWR entgegen § 26a in Verkehr gebracht. -/
  | einfuhr26a
  /-- § 84 Abs 1 Z 18: Vorgaben der Verordnung (EU) Nr. 536/2014 oder des III. Abschnitts verletzt. -/
  | klinischePruefung
  /-- § 84 Abs 1 Z 19: Werbung entgegen §§ 50 bis 55b. -/
  | werbung
  /-- § 84 Abs 1 Z 20: entgegen § 55a Prämien oder Vorteile gefordert, versprochen oder angenommen. -/
  | vorteile55a
  /-- § 84 Abs 1 Z 20a: entgegen § 55b Naturalrabatte gefordert oder angenommen. -/
  | naturalrabatt55b
  /-- § 84 Abs 1 Z 21: als Inhaber die Pflichten nach § 56 Abs 1 nicht erfüllt. -/
  | paragraph56abs1
  /-- § 84 Abs 1 Z 22: Betreten, Überprüfung oder Einsicht nach § 56a verwehrt. -/
  | betreten56a
  /-- § 84 Abs 1 Z 23: Maßnahmen einer Verordnung nach § 57a Abs 2 oder 3 nicht befolgt. -/
  | bevorratung57a
  /-- § 84 Abs 1 Z 24: Betrieb entgegen der Betriebsordnung geführt oder Auflagen nicht erfüllt. -/
  | betriebsordnung
  /-- § 84 Abs 1 Z 25: Betrieb ohne Bewilligung geführt oder Bewilligung überschritten. -/
  | ohneBewilligung
  /-- § 84 Abs 1 Z 25a: als Transportbeauftragter Pflichten der Betriebsordnung verletzt. -/
  | transport
  /-- § 84 Abs 1 Z 26: Kontrollorganen Betreten, Proben oder Einsicht verwehrt oder Anordnungen nicht befolgt. -/
  | kontrolleVerwehrt
  /-- § 84 Abs 1 Z 27: einer Verfügung nach § 69 Abs 1 Z 1 zuwidergehandelt. -/
  | verfuegung69
  /-- § 84 Abs 1 Z 28: eine Person ohne nachweisbare Ausbildung betraut. -/
  | unqualifiziertBetraut
  /-- § 84 Abs 1 Z 29: eine Person entgegen § 71 Abs 1 beschäftigt. -/
  | krankBeschaeftigt
  /-- § 84 Abs 1 Z 30: nicht untersuchte Personen nach § 71 Abs 1 beschäftigt. -/
  | ununtersucht
  /-- § 84 Abs 1 Z 31: eine Person beauftragt, entgegen §§ 72 bis 74 als Pharmareferent zu arbeiten. -/
  | beauftragtReferent
  /-- § 84 Abs 1 Z 32: den Verfügungen nach § 77 oder § 78 zuwidergehandelt. -/
  | verfuegung77
  /-- § 84 Abs 1 Z 33: Versorgungspflichten aus einer Verordnung nach § 94d Abs 2 nicht erfüllt. -/
  | krisenVerpflichtung
  /-- § 84 Abs 1 Z 34: sonstigen Anordnungen in Verordnungen zuwidergehandelt. -/
  | sonstigeAnordnung
  deriving DecidableEq, Repr

/-- Tatbestand aus § 83 oder § 84. -/
inductive Tat where
  | p83 (z : Ziffer83)
  | p84 (z : Ziffer84)
  deriving DecidableEq, Repr

/-- §§ 83 und 84: Höchste Geldstrafe in Cent, beim ersten Mal und im Wiederholungsfall.
    * @key p83/abs1/z1
    * @key p83/abs1/z1a
    * @key p83/abs1/z2
    * @key p83/abs1/z3
    * @key p83/abs1/z4
    * @key p83/abs1/z4a
    * @key p83/abs1/z5
    * @key p83/abs1/z5a
    * @key p83/abs1/z6
    * @key p83/abs1/z7
    * @key p83/abs1/z8
    * @key p83/abs1/z9
    * @key p83/abs1/z10
    * @key p83/abs1/z11
    * @key p83/abs1/z12
    * @key p83/abs1/z13/satz1
    * @key p83/abs1/z14
    * @key p83/abs1/z15
    * @key p83/abs1/z16
    * @key p83/abs1/z13/satz2
    * @key p84/abs1/z1
    * @key p84/abs1/z2
    * @key p84/abs1/z3
    * @key p84/abs1/z4
    * @key p84/abs1/z5
    * @key p84/abs1/z6
    * @key p84/abs1/z6a
    * @key p84/abs1/z7
    * @key p84/abs1/z7a
    * @key p84/abs1/z8
    * @key p84/abs1/z9
    * @key p84/abs1/z10
    * @key p84/abs1/z12
    * @key p84/abs1/z13
    * @key p84/abs1/z14
    * @key p84/abs1/z15
    * @key p84/abs1/z16
    * @key p84/abs1/z17
    * @key p84/abs1/z18/satz1
    * @key p84/abs1/z19
    * @key p84/abs1/z20
    * @key p84/abs1/z20a
    * @key p84/abs1/z21
    * @key p84/abs1/z22
    * @key p84/abs1/z23
    * @key p84/abs1/z24
    * @key p84/abs1/z25
    * @key p84/abs1/z25a
    * @key p84/abs1/z26
    * @key p84/abs1/z27
    * @key p84/abs1/z28
    * @key p84/abs1/z29
    * @key p84/abs1/z30
    * @key p84/abs1/z31
    * @key p84/abs1/z32
    * @key p84/abs1/z33
    * @key p84/abs1/z34
    * @key p84/abs1/z18/satz2
    * @key p83/abs1/satz1
    * @key p84/abs1/satz1 -/
def hoechstbetragCent (t : Tat) (wiederholung : Bool) : Nat :=
  let r := match t with
    | .p83 _ => AMG.Strafen.rahmen83
    | .p84 _ => AMG.Strafen.rahmen84 false
  if wiederholung then r.wiederholung else r.hoechstens

/-- § 83 Abs 1 und § 84 Abs 1: Nur wenn die Tat nicht in die Zuständigkeit der Gerichte fällt, besteht eine Verwaltungsübertretung; dann mit dem Rahmen. -/
def verwaltungsstrafeCent (t : Tat) (gerichtlichStrafbar wiederholung : Bool) : Option Nat :=
  if gerichtlichStrafbar then none else some (hoechstbetragCent t wiederholung)

/-- § 84 Abs 3 Satz 1: Kann der Verfall der Arzneimittel ausgesprochen werden?
    * @key p84/abs3/satz1 -/
def verfallMoeglich : Tat → Bool
  | .p83 _ => false
  | .p84 z => [Ziffer84.schaedlich, Ziffer84.qualitaet, Ziffer84.verordnung5, Ziffer84.ohneZulassung, Ziffer84.ohneEUZulassung, Ziffer84.homoeopathikumUnregistriert, Ziffer84.apothekeneigenUnregistriert, Ziffer84.pflanzlichUnregistriert, Ziffer84.parallelimport, Ziffer84.charge, Ziffer84.einfuhr26a, Ziffer84.verfuegung77].contains z

/-- § 84 Abs 3 Satz 2: Selbständiger Verfall, wenn niemand verfolgt oder bestraft werden kann. Nur für die Ziffern des Satzes 1. Kann jemand verfolgt werden, gibt es
    den Verfall nur im Straferkenntnis (`verfallMoeglich`).
    * @key p84/abs3/satz2 -/
def selbstaendigerVerfall (t : Tat) (personVerfolgbar : Bool) : Wertung :=
  if !verfallMoeglich t then .nein else if personVerfolgbar then .nein else .ja

/-- Wie weit die Tat gediehen ist. -/
inductive Stufe where
  | vollendet
  | versuch
  | vorbereitung
  deriving DecidableEq, Repr

/-- § 83 Abs 2 und § 84 Abs 2: Ist die Stufe strafbar?
    * @key p83/abs2
    * @key p84/abs2 -/
def stufeStrafbar : Stufe → Wertung
  | .vollendet | .versuch => .ja
  | .vorbereitung => .offen

/-- § 83 Abs 1 Z 12: Ist ein Verhalten des Pharmareferenten strafbar? Ohne die Voraussetzungen des § 72 immer, ein Verstoß gegen §§ 73 oder 74 nur bei Vorsatz. -/
def pharmareferentStrafbar (ohneVoraussetzungen verstoss73oder74 vorsaetzlich : Bool) : Bool := ohneVoraussetzungen || (verstoss73oder74 && vorsaetzlich)

/-- § 56: Welcher Höchstbetrag (Cent) gilt bei einer Verletzung? Für Absatz 1 nennen § 83 Abs 1 Z 4a und § 84 Abs 1 Z 21 verschiedene Rahmen (Spannung). -/
def hoechstbetrag56Cent (verletztAbsatz1 : Bool) : Option Nat := if verletztAbsatz1 then none else some (hoechstbetragCent (.p83 .informationsbeauftragter) false)

/-- § 83 Abs 1 Z 4: Wird die Verletzung der Mitteilungspflicht nach § 24 Abs 1, 2, 5 oder 7 nach dieser Ziffer gestraft? Nur Inhaber einer Bewilligung nach § 7a oder einer Registrierung. -/
def mitteilungNachZ4 (bewilligung7a registrierung : Bool) : Wertung := if bewilligung7a || registrierung then .ja else .offen

/-- Die Rahmen beider Paragraphen, beim ersten Mal und im Wiederholungsfall. -/
theorem amg_strafrahmen_je_paragraph (a : Ziffer83) (b : Ziffer84) :
    hoechstbetragCent (.p83 a) false = 750000 ∧ hoechstbetragCent (.p83 a) true = 1400000 ∧
    hoechstbetragCent (.p84 b) false = 2500000 ∧ hoechstbetragCent (.p84 b) true = 5000000 ∧
    verfallMoeglich (.p83 a) = false := by
  refine ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Verfall nur bei den Ziffern des § 84 Abs 3: 12 von 37 Ziffern. -/
theorem amg_verfall_nur_genannte_ziffern :
    ([.schaedlich, .qualitaet, .verordnung5, .irrefuehrung, .ohneZulassung, .ohneEUZulassung, .kinderarzneimittel, .homoeopathikumUnregistriert, .apothekeneigenUnregistriert, .pflanzlichUnregistriert, .parallelimport, .meldepflicht21, .nichtAkzeptierteAenderung, .dokumentation, .paragraph24abs8, .abverkauf, .charge, .einfuhr26a, .klinischePruefung, .werbung, .vorteile55a, .naturalrabatt55b, .paragraph56abs1, .betreten56a, .bevorratung57a, .betriebsordnung, .ohneBewilligung, .transport, .kontrolleVerwehrt, .verfuegung69, .unqualifiziertBetraut, .krankBeschaeftigt, .ununtersucht, .beauftragtReferent, .verfuegung77, .krisenVerpflichtung, .sonstigeAnordnung] : List Ziffer84).filter (fun z => verfallMoeglich (.p84 z)) =
      [.schaedlich, .qualitaet, .verordnung5, .ohneZulassung, .ohneEUZulassung, .homoeopathikumUnregistriert, .apothekeneigenUnregistriert, .pflanzlichUnregistriert, .parallelimport, .charge, .einfuhr26a, .verfuegung77] ∧
    selbstaendigerVerfall (.p84 .werbung) false = .nein ∧ selbstaendigerVerfall (.p84 .schaedlich) false = .ja ∧
    selbstaendigerVerfall (.p84 .schaedlich) true = .nein ∧ selbstaendigerVerfall (.p83 .kennzeichnung) false = .nein := by decide

/-- Die frühere Auswahl (`AMG.Strafen`) gibt dieselben Rahmen wie diese vollständige Liste. -/
theorem amg_auswahl_stimmt_ueberein (w : Bool) :
    ∀ p ∈ ([(AMG.Strafen.Tatbestand.parallelimportAnzeigeUnterlassen, Tat.p83 .parallelimportAnzeige), (.kennzeichnungMangelhaft, .p83 .kennzeichnung),
      (.abgabeEntgegenParagraph59, .p83 .abgabeEntgegen), (.fernabsatzOhneAnzeige, .p83 .fernabsatz), (.schaedlichesArzneimittel, .p84 .schaedlich),
      (.ohneZulassungAbgeben, .p84 .ohneZulassung), (.parallelimportOhneGenehmigung, .p84 .parallelimport), (.werbungUnzulaessig, .p84 .werbung),
      (.vorteilFordernOderAnnehmen, .p84 .vorteile55a)] : List (AMG.Strafen.Tatbestand × Tat)),
    AMG.Strafen.strafbarkeit p.1 false w = .verwaltungsstrafe (hoechstbetragCent p.2 w) (verfallMoeglich p.2) := by
  cases w <;> decide

/-- Kleinere Regeln. -/
theorem amg_straf_einzelheiten :
    verwaltungsstrafeCent (.p84 .werbung) false false = some 2500000 ∧ verwaltungsstrafeCent (.p84 .werbung) true false = none ∧
    stufeStrafbar .vollendet = .ja ∧ stufeStrafbar .versuch = .ja ∧ stufeStrafbar .vorbereitung = .offen ∧
    pharmareferentStrafbar true false false = true ∧ pharmareferentStrafbar false true false = false ∧ pharmareferentStrafbar false true true = true ∧
    pharmareferentStrafbar false false true = false ∧ hoechstbetrag56Cent true = none ∧ hoechstbetrag56Cent false = some 750000 ∧
    mitteilungNachZ4 true false = .ja ∧ mitteilungNachZ4 false true = .ja ∧ mitteilungNachZ4 false false = .offen := by decide

end AustrianLawLean.AMG.Verwaltungsstraftaten
