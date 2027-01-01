import AustrianLawLean.FAGG.Verbraucherkauf
import AustrianLawLean.Grundlagen.Wertung

/-!
# FAGG: Informationspflichten vor und nach dem Vertrag (§§ 4, 4a, 5 bis 7 und 10)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0, Fern- und Auswärtsgeschäfte-Gesetz (FAGG, Gesetzesnummer `20008847`): § 4 (`NOR40279253`), § 4a (`NOR40245440`), § 5 (`NOR40162331`), § 6 (`NOR40162332`),
§ 7 (`NOR40245431`), § 10 (`NOR40245432`), § 20 (`NOR40279262`).

Ergänzend gelesen, nicht modelliert: Anhang I (Muster-Widerrufsbelehrung und Muster-Widerrufsformular, Geltung ab 1. Oktober 2026); Anhang II und III liegen im RIS nur als PDF vor.

Zitate:
* **§ 4 Abs 3 FAGG:** „Die Informationen nach Abs. 1 Z 8, 9 und 10 können mittels der Muster-Widerrufsbelehrung gemäß Anhang I Teil A erteilt werden.“
* **§ 4 Abs 4 FAGG:** „Die dem Verbraucher nach Abs. 1 erteilten Informationen sind Vertragsbestandteil. Änderungen sind nur dann wirksam, wenn sie von den Vertragsparteien ausdrücklich vereinbart wurden.“
* **§ 4 Abs 5 FAGG:** „so hat der Verbraucher die zusätzlichen und sonstigen Kosten nicht zu tragen.“
* **§ 6 Abs 1 FAGG:** „… das vom Verbraucher zu zahlende Entgelt den Betrag von 200 Euro nicht übersteigt und beide Vertragsteile ihre vertraglichen Verpflichtungen sofort erfüllen“.
* **§ 10 FAGG:** „… muss der Unternehmer den Verbraucher dazu auffordern, ihm ein ausdrücklich auf diese vorzeitige Vertragserfüllung gerichtetes Verlangen – im Fall eines außerhalb von Geschäftsräumen geschlossenen Vertrags auf einem dauerhaften Datenträger – zu erklären“.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gelesen am 1. Jänner 2027 (RIS Justiz, alle Rechtssätze zu § 4 und § 10).
* OGH RS0132748 (`ECLI:AT:OGH0002:2019:RS0132748`): Beim Auswärtsgeschäft ist zusätzlich zur schriftlichen Belehrung das Muster-Widerrufsformular zur Verfügung zu stellen, »widrigenfalls sich die Widerrufsfrist um zwölf Monate verlängert« (soweit es den Unternehmer nicht ausnahmsweise unverhältnismäßig belastet). Das Modell verlangt das Formular in `z8Erfuellt` (Wortlaut „unter Zurverfügungstellung“); die Ausnahme der unverhältnismäßigen Last rechnet es nicht.
* OGH RS0133783 und RS0133784 (`ECLI:AT:OGH0002:2021:RS0133783`, `ECLI:AT:OGH0002:2021:RS0133784`): Was zum Gesamtpreis gehört und wie Monats- und Jahreskosten zusammenzurechnen sind (Z 4, 5). Nicht gerechnet.
* OGH RS0133074 (`ECLI:AT:OGH0002:2019:RS0133074`): Informationen dürfen hinter einem aufklappbaren Text stehen, wenn deutlich auf den Ort hingewiesen wird (§ 7 Abs 1). Nicht gerechnet: Das ist eine Wertung (klarUndVerstaendlich).
* OGH RS0131795 (`ECLI:AT:OGH0002:2017:RS0131795`): Verlangt der Verbraucher von sich aus die vorzeitige Erfüllung, treten die Wirkungen auch ohne Aufforderung ein; RS0131796: ein angekreuztes Kästchen genügt. `aufforderungNoetig` rechnet nur die Pflicht des Unternehmers.

## Spannungen

**Wortlaut und Anhang.** § 4 Abs 3 lässt die Informationen nach Z 8 bis 10 durch die Muster-Belehrung erfüllen; Z 8 verlangt zugleich das Muster-Widerrufsformular. Das Modell hält beides getrennt: Die Belehrung erfüllt die Informationen, das Formular ist eigens zur Verfügung zu stellen.

**Vertragsbestätigung (§ 7 Abs 3).** „sofern er diese Informationen dem Verbraucher nicht schon vor Vertragsabschluss auf einem dauerhaften Datenträger bereitgestellt hat“ lässt sich auf die ganze Bestätigung oder nur auf ihren Inhalt beziehen. Das Modell bezieht es auf den Inhalt: Die Bestätigung des Vertrags selbst ist immer zu geben. So auch Art 8 Abs 7 der Richtlinie 2011/83/EU, der den Vorbehalt nur beim Inhalt macht (Lesart; keine Entscheidung gelesen).

## Annahmen

* Welche Angabe ‚gegebenenfalls‘ zutrifft, ist Eingabe; fehlt sie, ist das Ergebnis offen.
* Die neuen Fassungen einzelner Ziffern gelten ab dem in § 20 Abs 5 und 6 genannten Tag (Z 7, 12 bis 12d, 20 und 21 für Verträge nach dem 26. September 2026; Z 8 für Verträge nach dem 30. September 2026). Für frühere Verträge wird offen ausgegeben. Für die übrigen Ziffern gilt die Fassung für Verträge ab dem 20. Juli 2022 (RIS-Geltungsbeginn; § 20 Abs 4 stellt auf Verträge nach der Kundmachung ab).
* Die angemessene Frist nach Vertragsschluss ist eine Wertung, daneben steht die Grenze: Die Vertragsbestätigung muss „spätestens … mit der Lieferung“ oder „vor dem Beginn der Dienstleistungserbringung“ vorliegen.

## Nicht modelliert

Inhalt und Gestaltung der Anhänge I bis III (Muster-Texte, harmonisierte Mitteilung und Kennzeichnung), die Informationspflichten anderer Gesetze (§ 4 Abs 6) und die Bestimmung, was „klar und verständlich“ ist. Für Finanzdienstleistungen gilt § 18a (`FAGG.Finanzdienstleistungen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 4a, 5 bis 7 und 10 FAGG: Informationspflichten, Kostenfolge, Form der Bereitstellung, Handwerker, Bestätigung, vorzeitiger Beginn | `fagg_kostenfolge`, `fagg_handwerker_grenze`, `fagg_paragraf_zehn`

set_option autoImplicit false

namespace AustrianLawLean.FAGG.Information

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ## § 4: Die Angaben -/

/-- Die Angaben des § 4 Abs 1. -/
inductive Angabe where
  | z1 | z2 | z3a | z3b | z3c | z4 | z4a | z5 | z6 | z7 | z8 | z9 | z10 | z11 | z12 | z12a | z12b | z12c | z12d
  | z13 | z14 | z15 | z16 | z17 | z18 | z19 | z20 | z21
  deriving DecidableEq, Repr

/-- Ohne Bedingung zu erteilen (Z 1, 2, 4, 7). -/
def immerGeschuldet : Angabe → Bool
  | .z1 | .z2 | .z4 | .z7 => true
  | _ => false

/-- Der Tag, ab dem die geltende Fassung der Ziffer anzuwenden ist (§ 20 Abs 4 bis 6). -/
def fassungAb : Angabe → Datum
  | .z7 | .z12 | .z12a | .z12b | .z12c | .z12d | .z20 | .z21 => ⟨2026, 9, 27⟩
  | .z8 => ⟨2026, 10, 1⟩
  | _ => ⟨2022, 7, 20⟩

/-- § 4 Abs 1: Muss die Angabe erteilt werden? `zutrifft` gibt an, ob die Bedingung der Ziffer im Fall vorliegt (etwa Abonnement, Rücktrittsrecht, Ware). Für Verträge vor dem Anwendungstag der Fassung offen.
    * @key 20008847/p4/abs1/satz1
    * @key 20008847/p4/abs1/z1
    * @key 20008847/p4/abs1/z2
    * @key 20008847/p4/abs1/z3/satz1
    * @key 20008847/p4/abs1/z3/lita
    * @key 20008847/p4/abs1/z3/litb
    * @key 20008847/p4/abs1/z3/litc
    * @key 20008847/p4/abs1/z4
    * @key 20008847/p4/abs1/z4a
    * @key 20008847/p4/abs1/z5
    * @key 20008847/p4/abs1/z6
    * @key 20008847/p4/abs1/z7
    * @key 20008847/p4/abs1/z9
    * @key 20008847/p4/abs1/z10
    * @key 20008847/p4/abs1/z11
    * @key 20008847/p4/abs1/z12
    * @key 20008847/p4/abs1/z12a
    * @key 20008847/p4/abs1/z12b
    * @key 20008847/p4/abs1/z12c
    * @key 20008847/p4/abs1/z12d
    * @key 20008847/p4/abs1/z13
    * @key 20008847/p4/abs1/z14
    * @key 20008847/p4/abs1/z15
    * @key 20008847/p4/abs1/z16
    * @key 20008847/p4/abs1/z17
    * @key 20008847/p4/abs1/z18
    * @key 20008847/p4/abs1/z19
    * @key 20008847/p4/abs1/z20
    * @key 20008847/p4/abs1/z21 -/
def angabeGeschuldet (a : Angabe) (vertrag : Datum) (zutrifft : Option Bool) : Wertung :=
  if vertrag.lt (fassungAb a) then .offen
  else if immerGeschuldet a then .ja
  else match zutrifft with
    | some b => Wertung.ofBool b
    | none => .offen

/-- Zeitpunkt: vor der Bindung des Verbrauchers.
    @key 20008847/p4/abs1/satz1 -/
def rechtzeitigVorBindung (informiertTag bindungTag : Nat) : Bool := decide (informiertTag ≤ bindungTag)

/-- § 4 Abs 1 Z 8: Ist die Belehrung über das Rücktrittsrecht erfüllt? Bedingungen, Fristen und Vorgangsweise, dazu das Muster-Widerrufsformular; ist die Rücktrittsfunktion geschuldet, auch die Angaben dazu.
    Vgl. OGH RS0132748. @key 20008847/p4/abs1/z8 -/
def z8Erfuellt (bedingungenFristenVorgang formularBereitgestellt funktionGeschuldet funktionsAngaben : Bool) : Bool :=
  bedingungenFristenVorgang && formularBereitgestellt && (!funktionGeschuldet || funktionsAngaben)

/-- § 4 Abs 2: Bei öffentlicher Versteigerung dürfen die Angaben des Versteigerers statt Z 2 und 3 stehen.
    @key 20008847/p4/abs2 -/
def durchVersteigererErsetzbar (oeffentlicheVersteigerung : Bool) (a : Angabe) : Bool :=
  oeffentlicheVersteigerung && (a == .z2 || a == .z3a || a == .z3b || a == .z3c)

/-- § 4 Abs 3: Gilt die Pflicht durch die zutreffend ausgefüllt übermittelte Muster-Widerrufsbelehrung als erfüllt? Sonst sagt Abs 3 nichts (`none`; andere Wege sind möglich).
    * @key 20008847/p4/abs3/satz1
    * @key 20008847/p4/abs3/satz2 -/
def erfuelltDurchMusterbelehrung (a : Angabe) (zutreffendUebermittelt : Bool) : Option Bool :=
  if (a == .z8 || a == .z9 || a == .z10) && zutreffendUebermittelt then some true else none

/-- § 4 Abs 4: Eine Änderung der erteilten Informationen ist nur mit ausdrücklicher Vereinbarung wirksam; mit ihr allein folgt nichts Weiteres (`none`).
    * @key 20008847/p4/abs4/satz1
    * @key 20008847/p4/abs4/satz2 -/
def aenderungWirksam (ausdruecklichVereinbart : Bool) : Option Bool :=
  if ausdruecklichVereinbart then none else some false

/-- § 4 Abs 5: Muss der Verbraucher zusätzliche und sonstige Kosten (Z 4) oder Rücksendekosten (Z 9) tragen? Ohne die Information nicht; mit ihr sagt Abs 5 nichts (`none`).
    @key 20008847/p4/abs5 -/
def kostenZuTragen (informiert : Bool) : Option Bool :=
  if informiert then none else some false

/-! ## § 4a: Online-Marktplatz -/

/-- Die Angaben des § 4a Abs 1 (Anbieter des Marktplatzes). -/
inductive Marktangabe where
  | ranking | unternehmerEigenschaft | keinVerbraucherschutz | pflichtenTeilung | vergleichsAnbieter | eigenerWeiterverkauf | fremderWeiterverkauf
  deriving DecidableEq, Repr

/-- § 4a Abs 1: Ist die Angabe geschuldet? `dritterUnternehmer` bezieht sich auf den Anbieter der Ware; `vergleich`, `selbstTickets`, `dritterTickets` sind die Bedingungen der Z 5 bis 7, `teilung` die der Z 4.
    * @key 20008847/p4a/abs1/satz1
    * @key 20008847/p4a/abs1/z1
    * @key 20008847/p4a/abs1/z2
    * @key 20008847/p4a/abs1/z3
    * @key 20008847/p4a/abs1/z4
    * @key 20008847/p4a/abs1/z5
    * @key 20008847/p4a/abs1/z6
    * @key 20008847/p4a/abs1/z7 -/
def marktangabeGeschuldet (dritterUnternehmer teilung vergleich selbstTickets dritterTickets : Bool) : Marktangabe → Bool
  | .ranking | .unternehmerEigenschaft => true
  | .keinVerbraucherschutz => !dritterUnternehmer
  | .pflichtenTeilung => teilung
  | .vergleichsAnbieter => vergleich
  | .eigenerWeiterverkauf => selbstTickets
  | .fremderWeiterverkauf => dritterTickets

/-- § 4a Abs 2: Wie oft muss der Marktplatz sagen, mit wem der Vertrag geschlossen wird? Bei ausschließlich Verträgen mit Dritten einmal, sonst zweimal (frühestmöglich und unmittelbar vor der Erklärung).
    * @key 20008847/p4a/abs2/satz1
    * @key 20008847/p4a/abs2/satz2 -/
def vertragspartnerHinweise (ausschliesslichDritte : Bool) : Nat :=
  if ausschliesslichDritte then 1 else 2

/-! ## §§ 5 bis 7: Form und Bestätigung -/

/-- Auf Papier oder, mit Zustimmung, auf einem anderen dauerhaften Datenträger. -/
def papierOderZugestimmt (papier dauerhaft zustimmung : Bool) : Bool := papier || (dauerhaft && zustimmung)

/-- § 5 Abs 1: Sind die Angaben beim Auswärtsgeschäft richtig bereitgestellt?
    * @key 20008847/p5/abs1/satz1
    * @key 20008847/p5/abs1/satz2 -/
def form5 (papier dauerhaft zustimmung lesbarKlarVerstaendlich : Bool) : Bool :=
  papierOderZugestimmt papier dauerhaft zustimmung && lesbarKlarVerstaendlich

/-- § 5 Abs 2: Ausfertigung oder Bestätigung des Vertrags; bei digitalen Inhalten nach § 18 Abs 1 Z 11 mit Bestätigung der Zustimmung und Kenntnisnahme.
    * @key 20008847/p5/abs2/satz1
    * @key 20008847/p5/abs2/satz2 -/
def ausfertigungErfuellt (papier dauerhaft zustimmung digitalerInhaltMitZustimmung bestaetigtZustimmungUndKenntnis : Bool) : Bool :=
  papierOderZugestimmt papier dauerhaft zustimmung && (!digitalerInhaltMitZustimmung || bestaetigtZustimmungUndKenntnis)

/-- § 6 Abs 1: Vereinfachte Information beim Handwerker. Reparatur- oder Instandhaltungsarbeit außerhalb von Geschäftsräumen, Kommen ausdrücklich verlangt, Entgelt höchstens 200 Euro, beide erfüllen sofort.
    @key 20008847/p6/abs1 -/
def handwerkerVereinfacht (ausserhalbGeschaeftsraeume reparaturOderInstandhaltung kommenVerlangt : Bool) (entgeltCent : Nat) (beideSofort : Bool) : Bool :=
  ausserhalbGeschaeftsraeume && reparaturOderInstandhaltung && kommenVerlangt && decide (entgeltCent ≤ 20000) && beideSofort

/-- Wie eine Angabe beim vereinfachten Handwerkervertrag zu geben ist. -/
inductive HandwerkerForm where
  /-- Auf Papier oder mit Zustimmung auf anderem dauerhaften Datenträger, samt Preisangabe und Kostenvoranschlag. -/
  | datentraeger
  /-- Zu erteilen; vom Datenträger darf abgesehen werden, wenn der Verbraucher ausdrücklich einverstanden ist. -/
  | erteilen
  /-- Nur in der Ausfertigung oder Bestätigung nach § 5 Abs 2. -/
  | erstInBestaetigung
  deriving DecidableEq, Repr

/-- § 6 Abs 2: Z 2 und 3 lit a und c (nicht lit b) auf Datenträger; Z 1, 8 und 11 zu erteilen; alles andere erst in der Ausfertigung, die alle Angaben des § 4 Abs 1 enthält.
    Z 4 steht für die Höhe des Preises oder die Art der Preisberechnung, die samt Kostenvoranschlag auf Datenträger zu geben ist; die übrigen Angaben der Z 4 (Zusatzkosten) unterscheidet das Modell nicht.
    * @key 20008847/p6/abs2/satz1
    * @key 20008847/p6/abs2/satz2
    * @key 20008847/p6/abs2/satz3 -/
def handwerkerForm : Angabe → HandwerkerForm
  | .z2 | .z3a | .z3c | .z4 => .datentraeger
  | .z1 | .z8 | .z11 => .erteilen
  | _ => .erstInBestaetigung

/-- § 7 Abs 1: Bereitstellung im Fernabsatz, angepasst an das Mittel, klar und verständlich; auf dauerhaftem Datenträger auch lesbar.
    * @key 20008847/p7/abs1/satz1
    * @key 20008847/p7/abs1/satz2 -/
def form7 (angepasstKlarVerstaendlich aufDatentraeger lesbar : Bool) : Bool :=
  angepasstKlarVerstaendlich && (!aufDatentraeger || lesbar)

/-- § 7 Abs 2: Muss die Angabe bei begrenztem Raum oder begrenzter Zeit vor dem Vertrag über dieses Mittel selbst gegeben werden? Z 1, 2, 4, 5, 8 (ohne Muster-Formular) und 14; die anderen (auch das Formular) auf geeignete Weise.
    * @key 20008847/p7/abs2/satz1
    * @key 20008847/p7/abs2/satz2 -/
def beiBegrenztemMittelDirekt : Angabe → Bool
  | .z1 | .z2 | .z4 | .z5 | .z8 | .z14 => true
  | _ => false

/-- § 7 Abs 3: Rechtzeitigkeit der Vertragsbestätigung auf dauerhaftem Datenträger. `angemessen` ist die Wertung zur Frist nach Vertragsschluss; bei Waren spätestens mit der Lieferung, bei Dienstleistungen vor Beginn.
    Die Zeitpunkte liegen auf derselben Zeitachse (fein genug, um am selben Tag früher und später zu unterscheiden). Die Bestätigung ist immer zu geben, auch wenn die Informationen schon vorher auf dauerhaftem Datenträger da waren (siehe Spannungen).
    @key 20008847/p7/abs3/satz1 -/
def bestaetigung7 (ware : Bool) (angemessen : Wertung) (bestaetigungZeit stichZeit : Nat) : Wertung :=
  if (if ware then decide (bestaetigungZeit ≤ stichZeit) else decide (bestaetigungZeit < stichZeit)) then angemessen
  else .nein

/-- § 7 Abs 3: Inhalt der Bestätigung: alle Angaben des § 4 Abs 1, außer sie waren schon vor Vertragsabschluss auf dauerhaftem Datenträger da; bei digitalen Inhalten (§ 18 Abs 1 Z 11) auch Zustimmung und Kenntnisnahme.
    * @key 20008847/p7/abs3/satz1
    * @key 20008847/p7/abs3/satz2 -/
def bestaetigungsinhalt7 (schonDauerhaft angabenEnthalten digitalerInhaltMitZustimmung bestaetigtZustimmungUndKenntnis : Bool) : Bool :=
  (schonDauerhaft || angabenEnthalten) && (!digitalerInhaltMitZustimmung || bestaetigtZustimmungUndKenntnis)

/-! ## § 10: Beginn vor Ablauf der Rücktrittsfrist -/

/-- Gegenstand des Vertrags für § 10. -/
inductive Leistung where
  | dienstleistung
  /-- Wasser, Gas oder Strom ohne begrenzte Menge, oder Fernwärme. -/
  | versorgung
  | andere
  deriving DecidableEq, Repr

/-- § 10: Muss der Unternehmer den Verbraucher zu einem ausdrücklichen Verlangen auffordern und die Bestätigung über den Rechtsverlust verlangen?
    @key 20008847/p10/t1 -/
def aufforderungNoetig (fernOderAuswaerts zahlungspflicht : Bool) (l : Leistung) (verbraucherWuenschtBeginnVorFrist : Bool) : Bool :=
  fernOderAuswaerts && zahlungspflicht && l != .andere && verbraucherWuenschtBeginnVorFrist

/-- § 10: Ist das Verlangen in der verlangten Form erklärt und der Rechtsverlust bestätigt? Ausdrücklich; beim Vertrag außerhalb von Geschäftsräumen auf dauerhaftem Datenträger; dazu die Kenntnisnahme.
    @key 20008847/p10/t1 -/
def verlangenErfuellt (ausserhalbGeschaeftsraeume ausdruecklich aufDatentraeger rechtsverlustBestaetigt : Bool) : Bool :=
  ausdruecklich && (!ausserhalbGeschaeftsraeume || aufDatentraeger) && rechtsverlustBestaetigt

/-! @nicht-modelliert 20008847/p4/abs6: Vorbehalt anderer Informationspflichten; er ändert keine Rechtsfolge dieses Gesetzes. -/

/-- § 4 Abs 5: Ohne Information keine Kosten; mit ihr sagt das Gesetz dazu nichts. Passt zur Rücksendung nach § 15 Abs 2. -/
theorem fagg_kostenfolge :
    kostenZuTragen false = some false ∧ kostenZuTragen true = none ∧
    (∀ k : Verbraucherkauf.FernabsatzKauf, k.ueberRuecksendekostenBelehrt = false →
      Verbraucherkauf.verbraucherTraegtRuecksendekosten k false = false) := by
  refine ⟨rfl, rfl, fun k h => ?_⟩
  simp [Verbraucherkauf.verbraucherTraegtRuecksendekosten, h]

/-- § 6 Abs 1: 200 Euro noch vereinfacht, 200,01 Euro nicht; jede andere Voraussetzung zählt. -/
theorem fagg_handwerker_grenze :
    handwerkerVereinfacht true true true 20000 true = true ∧ handwerkerVereinfacht true true true 20001 true = false ∧
    handwerkerVereinfacht false true true 100 true = false ∧ handwerkerVereinfacht true false true 100 true = false ∧
    handwerkerVereinfacht true true false 100 true = false ∧ handwerkerVereinfacht true true true 100 false = false ∧
    handwerkerForm .z3a = .datentraeger ∧ handwerkerForm .z3c = .datentraeger ∧ handwerkerForm .z2 = .datentraeger ∧
    handwerkerForm .z3b = .erstInBestaetigung ∧ handwerkerForm .z1 = .erteilen ∧ handwerkerForm .z8 = .erteilen ∧ handwerkerForm .z11 = .erteilen ∧
    handwerkerForm .z4 = .datentraeger ∧ handwerkerForm .z5 = .erstInBestaetigung := by
  decide

/-- § 10: Alle vier Bedingungen. -/
theorem fagg_paragraf_zehn :
    aufforderungNoetig true true .dienstleistung true = true ∧ aufforderungNoetig true true .versorgung true = true ∧
    aufforderungNoetig false true .dienstleistung true = false ∧ aufforderungNoetig true false .dienstleistung true = false ∧
    aufforderungNoetig true true .andere true = false ∧ aufforderungNoetig true true .dienstleistung false = false ∧
    verlangenErfuellt false true false true = true ∧ verlangenErfuellt true true true true = true ∧ verlangenErfuellt true true false true = false ∧
    verlangenErfuellt false false true true = false ∧ verlangenErfuellt false true true false = false := by
  decide

/-- § 4 Abs 1: Grenztage der Fassungen. Z 12 gilt ab dem 27. September 2026, Z 8 ab dem 1. Oktober 2026, die übrigen ab dem 20. Juli 2022; davor offen. -/
theorem fagg_fassungstage :
    angabeGeschuldet .z12 ⟨2026, 9, 26⟩ (some true) = .offen ∧ angabeGeschuldet .z12 ⟨2026, 9, 27⟩ (some true) = .ja ∧
    angabeGeschuldet .z8 ⟨2026, 9, 30⟩ (some true) = .offen ∧ angabeGeschuldet .z8 ⟨2026, 10, 1⟩ (some true) = .ja ∧
    angabeGeschuldet .z1 ⟨2022, 7, 19⟩ none = .offen ∧ angabeGeschuldet .z1 ⟨2022, 7, 20⟩ none = .ja ∧
    angabeGeschuldet .z5 ⟨2027, 1, 1⟩ (some false) = .nein ∧ angabeGeschuldet .z5 ⟨2027, 1, 1⟩ none = .offen ∧
    angabeGeschuldet .z5 ⟨2027, 1, 1⟩ (some true) = .ja ∧ angabeGeschuldet .z7 ⟨2026, 9, 27⟩ none = .ja ∧ angabeGeschuldet .z7 ⟨2026, 9, 26⟩ none = .offen ∧
    angabeGeschuldet .z20 ⟨2026, 9, 26⟩ (some false) = .offen ∧ angabeGeschuldet .z20 ⟨2026, 9, 27⟩ (some false) = .nein := by
  decide

/-- Belehrung, Muster, Versteigerung, Änderung, Marktplatz und Bestätigungen: je beide Seiten. -/
theorem fagg_informationen_beispiele :
    z8Erfuellt true true false false = true ∧ z8Erfuellt false true false false = false ∧ z8Erfuellt true false false false = false ∧
    z8Erfuellt true true true false = false ∧ z8Erfuellt true true true true = true ∧
    rechtzeitigVorBindung 10 10 = true ∧ rechtzeitigVorBindung 11 10 = false ∧
    durchVersteigererErsetzbar true .z2 = true ∧ durchVersteigererErsetzbar true .z3c = true ∧ durchVersteigererErsetzbar true .z3a = true ∧ durchVersteigererErsetzbar true .z3b = true ∧
    durchVersteigererErsetzbar true .z4 = false ∧ durchVersteigererErsetzbar false .z2 = false ∧
    erfuelltDurchMusterbelehrung .z8 true = some true ∧ erfuelltDurchMusterbelehrung .z9 true = some true ∧ erfuelltDurchMusterbelehrung .z10 true = some true ∧
    erfuelltDurchMusterbelehrung .z11 true = none ∧ erfuelltDurchMusterbelehrung .z8 false = none ∧
    aenderungWirksam false = some false ∧ aenderungWirksam true = none ∧
    marktangabeGeschuldet false false false false false .keinVerbraucherschutz = true ∧ marktangabeGeschuldet true false false false false .keinVerbraucherschutz = false ∧
    marktangabeGeschuldet true true false false false .pflichtenTeilung = true ∧ marktangabeGeschuldet true false true false false .vergleichsAnbieter = true ∧
    marktangabeGeschuldet true false false true false .eigenerWeiterverkauf = true ∧ marktangabeGeschuldet true false false false true .fremderWeiterverkauf = true ∧
    marktangabeGeschuldet true false false false false .ranking = true ∧ marktangabeGeschuldet true false false false false .unternehmerEigenschaft = true ∧
    marktangabeGeschuldet true false false false false .pflichtenTeilung = false ∧ marktangabeGeschuldet true false false false false .fremderWeiterverkauf = false ∧
    vertragspartnerHinweise true = 1 ∧ vertragspartnerHinweise false = 2 := by
  decide

/-- §§ 5 und 7: Form und Bestätigung. -/
theorem fagg_form_beispiele :
    form5 true false false true = true ∧ form5 false true true true = true ∧ form5 false true false true = false ∧ form5 true false false false = false ∧ form5 false false true true = false ∧
    ausfertigungErfuellt true false false false false = true ∧ ausfertigungErfuellt true false false true false = false ∧ ausfertigungErfuellt true false false true true = true ∧
    ausfertigungErfuellt false true false false false = false ∧
    form7 true false false = true ∧ form7 true true false = false ∧ form7 true true true = true ∧ form7 false false true = false ∧
    beiBegrenztemMittelDirekt .z8 = true ∧ beiBegrenztemMittelDirekt .z14 = true ∧ beiBegrenztemMittelDirekt .z1 = true ∧ beiBegrenztemMittelDirekt .z2 = true ∧
    beiBegrenztemMittelDirekt .z4 = true ∧ beiBegrenztemMittelDirekt .z5 = true ∧ beiBegrenztemMittelDirekt .z9 = false ∧
    bestaetigung7 true .ja 10 10 = .ja ∧ bestaetigung7 true .ja 11 10 = .nein ∧
    bestaetigung7 false .ja 9 10 = .ja ∧ bestaetigung7 false .ja 10 10 = .nein ∧ bestaetigung7 true .offen 10 10 = .offen ∧
    bestaetigungsinhalt7 true false false false = true ∧ bestaetigungsinhalt7 false true false false = true ∧ bestaetigungsinhalt7 false false false false = false ∧
    bestaetigungsinhalt7 false true true false = false ∧ bestaetigungsinhalt7 false true true true = true := by
  decide

/-- § 5 Abs 2: Ein anderer dauerhafter Datenträger zählt nur mit Zustimmung. -/
theorem fagg_ausfertigung_datentraeger :
    ausfertigungErfuellt false true true false false = true ∧ ausfertigungErfuellt false true false false false = false ∧
    ausfertigungErfuellt false false true false false = false := by
  decide

/-! Mutationsprüfung (`tools/mutiere.py`, 1. Jänner 2027): keine Überlebenden nach `fagg_ausfertigung_datentraeger`. -/

end AustrianLawLean.FAGG.Information
