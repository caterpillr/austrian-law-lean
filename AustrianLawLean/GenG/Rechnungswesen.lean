import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.UGB.RechnungslegungFristen
import AustrianLawLean.UGB.OffenlegungJahresabschluss
import AustrianLawLean.UGB.UebergangNachhaltigkeitsbericht
import AustrianLawLean.GenG.Genossenschaft
import AustrianLawLean.PSG.Aenderung
import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel

/-!
# Rechnungswesen der Genossenschaft: Abschluss, Berichte, Prüfung und Offenlegung (§ 22 GenG)

Fassung: RIS, Genossenschaftsgesetz (Gesetzesnummer `10001680`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 22 (`NOR40275603`), § 94o (`NOR40275605`).

* **Jede Genossenschaft** braucht ein Rechnungswesen und muss in den ersten fünf Monaten den Abschluss und einen Bericht für das vergangene Jahr aufstellen.
* **Ab 40 Beschäftigten,** gezählt zum 1. Jänner nach § 24 Abs 2, kommen dazu: ein internes Kontrollsystem und Berichte des Vorstands an den Aufsichtsrat, einmal im Jahr, jedes Quartal und bei wichtigem Anlass (dann an den Vorsitzenden).
* **Größere Genossenschaften** und solche von öffentlichem Interesse stellen den Abschluss nach strengeren Regeln des UGB auf, die auch für die GmbH gelten, lassen ihn prüfen und reichen ihn beim Firmenbuch ein.
* **Geprüft wird vom Revisor**, nicht von einem frei gewählten Abschlussprüfer.
* **Einen Nachhaltigkeitsbericht** schulden nur große Kreditgenossenschaften mit mehr als 500 Beschäftigten.

Zum Vergleich mit früher dienen § 22 (`NOR40098047`, `NOR40181431`).

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu § 22 (Justiz, VwGH): kein Rechtssatz, der eine Regel dieses Moduls betrifft.

**Materialien** (Auslegungshilfe): ErläutRV 467 BlgNR XXIII. GP zu § 22 (URÄG 2008).

## Befunde

* **Ein freiwilliger Aufsichtsrat bekommt keine Pflichtberichte** (`geng_berichte`): Die Berichtspflichten hängen an den 40 Beschäftigten und nicht daran, ob es einen Aufsichtsrat gibt. Nach den Erläuterungen ist das Absicht, damit niemand seinen freiwilligen Aufsichtsrat abschafft.
* **40 Beschäftigte bringen Berichte, aber noch keine Bilanz nach den strengeren Regeln** (`geng_groesse`): Dafür müssen zwei von drei Größenmerkmalen überschritten sein.

## Spannungen

### Muss der Sonderbericht schriftlich sein?
**Art:** Materialien

**Wortlaut:** Nach § 22 Abs 3 Satz 4 GenG ist nur der Jahresbericht „schriftlich zu erstatten“ (`NOR40275603`).

**Materialien:** ErläutRV 467 BlgNR XXIII. GP, S. 40, zu § 22 GenG: Berichte im Quartal können mündlich sein, »während der Jahresbericht und der Sonderbericht schriftlich zu erstatten sind«. So stand es auch im Text der Regierungsvorlage, nicht aber im beschlossenen Gesetz.

**Modell:** `schriftlich` antwortet beim Sonderbericht mit `offen` (`geng_berichte`).

## Auslegung

* **§ 22 Abs 2:** Fällt der letzte Tag der fünf Monate auf einen freien Tag, ist der nächste Werktag noch rechtzeitig, wie sonst im Zivilrecht. Am Karfreitag bleibt es offen.
* **§ 22 Abs 2:** Von der Prüfung durch den Aufsichtsrat spricht das Gesetz nur, „falls ein solcher besteht“. Ohne Aufsichtsrat geht der Abschluss an die Generalversammlung.
* **§ 22 Abs 3:** Über die Finanzlage ist nur zu berichten, wenn sie im Jahresabschluss steht. Nach den Erläuterungen ist das bei Genossenschaften unter der Größe des Abs 4 nicht so.
* **§ 22 Abs 4:** Das Gesetz sagt nicht, ob ein Jahr zählt oder zwei. Nach § 221 Abs 4 UGB wirken erst die zwei Stichtage davor. Das Modell sieht sich deshalb drei Stichtage an, den laufenden und die zwei davor: Sind die Merkmale an allen überschritten, `ja`, an keinem, `nein`, sonst `offen`.
* **§ 22 Abs 4 Satz 3:** Bei Kreditgenossenschaften ist der Umsatz nach § 189a Z 5 UGB zu ermitteln; das Modell nimmt ihn als Eingabe.

## Zeitlicher Bereich

Abs 1 bis 3 gelten seit 1. Oktober 2008 gleich, davor kein Ergebnis. Abs 4 bis 7 sind in der Fassung seit 19. Februar 2026 gerechnet (§ 94o Abs 1), davor kein Ergebnis, mit zwei Ausnahmen:
Die Größe wird schon für Abschlussstichtage ab 31. Dezember 2024 geprüft, weil sie vorher gleich geregelt war und die Beträge des § 221 UGB seit Geschäftsjahren ab 2024 gelten (`ergaenzendeRegeln`). Die neun Monate der Offenlegung sind ab dem Stichtag 31. Oktober 2022 gerechnet, nach dem Ende der Sonderregel für die Pandemie.
Vor der Novelle brachte das öffentliche Interesse allein noch nicht die strengeren Regeln. Liegt der Stichtag vor dem 19. Februar 2026 und liefen die fünf Monate an diesem Tag noch, bleibt das `offen`.
Wegen der Pandemie durfte der Vorstand die fünf Monate zeitweise um bis zu vier Monate überschreiten, wenn er den Abschluss nicht rechtzeitig aufstellen konnte (§ 3a des Gesellschaftsrechtlichen COVID-19-Gesetzes). Betroffen sind Bilanzstichtage vom 14. Oktober 2019 (die fünf Monate endeten am Samstag, 14. März 2020, und liefen bis Montag) bis 30. Oktober 2022.
Für diese Zeit antwortet das Modell nach Ablauf der fünf Monate vier Monate lang mit `offen`, bei Bilanzstichtagen nach dem 30. Juni 2022 längstens bis 31. März 2023 (§ 4 Abs 3 desselben Gesetzes, `abschlussRechtzeitig`).
Ohne Datum rechnen `ort`, `pruefer`, `konzernpruefer`, `verordnungGilt` und `strengeAusschlussgruende`: Sie geben nur den heutigen Text wieder und sagen nichts über die Zeit vor dem 19. Februar 2026.

## Nicht modelliert

* @nicht-modelliert p22/abs5/satz2: Verweis auf das Arbeitsverfassungsgesetz (Konzernabschluss an den Betriebsrat).
* @nicht-modelliert p22/abs5/satz3: Fortsetzung dieses Verweises.
* @nicht-modelliert p94o/abs1/satz2: Übergang der Verweise nach § 908 UGB (siehe `UGB.UebergangNachhaltigkeitsbericht`).
* @nicht-modelliert p94o/abs2: Übergang zu den Strafen des § 87 (gerechnet in `GenG.Strafen`).
* Was ein Rechnungswesen oder ein Kontrollsystem im Einzelnen können muss, und die Regeln des UGB selbst (Verzeichnis `UGB`).
* Bestellung und Aufgaben des Revisors (GenRevG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22 und 94o GenG (Rechnungswesen, Kontrollsystem, Abschluss in fünf Monaten, Berichte an den Aufsichtsrat, größere Genossenschaften, Konzern, Revisor als Prüfer, Offenlegung, öffentliches Interesse) | `geng_kontrollsystem`, `geng_abschluss_frist`, `geng_abschluss_pandemie`, `geng_bericht_inhalt`, `geng_berichte`, `geng_groesse`, `geng_nachhaltigkeit`, `geng_konzern`, `geng_offenlegung`, `geng_eu_pruefung`

namespace AustrianLawLean.GenG.Rechnungswesen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.PSG.Aenderung (erlaubtWenn)
open AustrianLawLean.GenG.Genossenschaft (aufsichtsratspflicht)
open AustrianLawLean.UGB.Rechnungslegung (Merkmale zaehlKlein zaehlMittel)
open AustrianLawLean.UGB.RechnungslegungFristen (monateAbBeginn rechtzeitigBis)

/-- Ein Ergebnis nur für die Zeit ab dem Tag `ab`. -/
def seit {α : Type} (ab : Datum) (tag : KalenderTag) (a : α) : Option α := if Datum.lt tag.1 ab then none else some a

/-- Beginn der Fassung von § 22 Abs 1 bis 3. -/
def abs1bis3Ab : Datum := ⟨2008, 10, 1⟩

/-- Beginn der Fassung von § 22 Abs 4 bis 7: der Tag nach der Kundmachung des Nachhaltigkeitsberichtsgesetzes.
    * @key p94o/abs1/satz1 -/
def abs4bis7Ab : Datum := UGB.UebergangNachhaltigkeitsbericht.inkrafttreten

/-! ## Rechnungswesen und Kontrollsystem (Abs 1) -/

/-- Was der Vorstand einrichten muss. -/
inductive Einrichtung where
  | rechnungswesen
  | internesKontrollsystem
  deriving DecidableEq, Repr

/-- **§ 22 Abs 1:** Muss es das geben? `festgestellt` ist die Zahl der Arbeitnehmer bei der letzten Feststellung nach § 24 Abs 2. Hat sie 40 ergeben, ändert es drei Jahre lang nichts, wenn die Zahl sinkt.
    * @key p22/abs1/satz1
    * @key p22/abs1/satz2 -/
def einzurichten (tag : KalenderTag) (e : Einrichtung) (festgestellt : Nat) : Option Ausgang :=
  seit abs1bis3Ab tag (match e with
    | .rechnungswesen => .besteht
    | .internesKontrollsystem => folgeWenn (ofBool (aufsichtsratspflicht festgestellt)))

/-! ## Abschluss und Bericht (Abs 2, Abs 4 Satz 2) -/

/-- Fiel das vergangene Geschäftsjahr in die Zeit, für die § 3a des Gesellschaftsrechtlichen COVID-19-Gesetzes eine längere Frist zuließ? `beginn` ist der erste Tag des laufenden Geschäftsjahrs. -/
def pandemieStichtag (beginn : KalenderTag) : Bool := Datum.le ⟨2019, 10, 15⟩ beginn.1 && Datum.le beginn.1 ⟨2022, 10, 31⟩

/-- Konnte die Sonderregel der Pandemie bei einer Vorlage am Tag `vorlage` noch helfen? Bis neun Monate nach dem Bilanzstichtag, längstens bis 31. März 2023. Das Gesetz nennt diese Grenze nur für Stichtage nach dem 30. Juni 2022; bei früheren enden die neun Monate nie später. -/
def pandemieHilftNoch (beginn : KalenderTag) (vorlage : Datum) : Bool :=
  decide (rechtzeitigBis (monateAbBeginn beginn.1 9) vorlage ≠ .nein) && Datum.le vorlage ⟨2023, 3, 31⟩

/-- **§ 22 Abs 2 Satz 1:** Liegen Abschluss und Bericht für das vergangene Geschäftsjahr am Tag `vorlage` noch rechtzeitig vor? `beginn` ist der erste Tag des laufenden Geschäftsjahrs.
    * @key p22/abs2/satz1 -/
def abschlussRechtzeitig (beginn vorlage : KalenderTag) : Option Wertung :=
  seit abs1bis3Ab beginn (
    let frist := rechtzeitigBis (monateAbBeginn beginn.1 5) vorlage.1
    if frist = .nein ∧ pandemieStichtag beginn = true ∧ pandemieHilftNoch beginn vorlage.1 = true then .offen else frist)

/-- Worüber der Bericht Auskunft geben muss. -/
inductive Angabe where
  | geschaeftsverlauf
  | lageDesUnternehmens
  | mitgliederstand
  | geschaeftsanteile
  /-- Haftsummen und geleistete Beträge, die auf die Anteile entfallen. -/
  | haftsummenUndEinzahlungen
  /-- Wie der Zweck der Genossenschaft erfüllt wurde. -/
  | erfuellungDesZwecks
  deriving DecidableEq, Repr

/-- Alle Angaben, die der Bericht enthalten muss.
    * @key p22/abs2/satz1
    * @key p22/abs2/satz2 -/
def pflichtangaben : List Angabe := [.geschaeftsverlauf, .lageDesUnternehmens, .mitgliederstand, .geschaeftsanteile, .haftsummenUndEinzahlungen, .erfuellungDesZwecks]

/-- Welche Angaben fehlen im Bericht? -/
def fehlendeAngaben (vorhanden : List Angabe) : List Angabe := pflichtangaben.filter fun a => !vorhanden.contains a

/-- Wo eine Angabe steht. -/
inductive Ort where
  | bericht
  | lagebericht
  | anhang
  deriving DecidableEq, Repr

/-- **§ 22 Abs 4 Satz 2:** Wo steht die Angabe? Bei größeren Genossenschaften (Abs 4) kommen Geschäftsverlauf und Lage in den Lagebericht, alles andere in den Anhang.
    * @key p22/abs4/satz2 -/
def ort (groessere : Bool) (a : Angabe) : Ort :=
  if !groessere then .bericht else match a with
    | .geschaeftsverlauf => .lagebericht
    | .lageDesUnternehmens => .lagebericht
    | _ => .anhang

/-- Wer den Abschluss als Nächstes bekommt.
    * @key p22/abs2/satz1 -/
inductive Naechster where
  /-- Zur Prüfung und Weiterleitung an die Generalversammlung. -/
  | aufsichtsrat
  | generalversammlung
  deriving DecidableEq, Repr

/-- **§ 22 Abs 2 Satz 1:** Wem legt der Vorstand Abschluss und Bericht vor? -/
def vorlageAn (aufsichtsratBesteht : Bool) : Naechster := if aufsichtsratBesteht then .aufsichtsrat else .generalversammlung

/-! ## Berichte an den Aufsichtsrat (Abs 3) -/

/-- Die Berichte des Vorstands. -/
inductive Bericht where
  /-- Einmal im Jahr: künftige Geschäftspolitik und Vorschaurechnung. -/
  | jahresbericht
  /-- Mindestens vierteljährlich: Gang der Geschäfte und Lage im Vergleich zur Vorschau. -/
  | quartalsbericht
  /-- Unverzüglich bei wichtigem Anlass, an den Vorsitzenden des Aufsichtsrats. -/
  | wichtigerAnlass
  /-- Unverzüglich über Umstände, die für Rentabilität oder Liquidität erheblich sind, an den Aufsichtsrat. -/
  | sonderbericht
  deriving DecidableEq, Repr

/-- An wen ein Bericht geht. -/
inductive Empfaenger where
  | aufsichtsrat
  | vorsitzenderDesAufsichtsrats
  deriving DecidableEq, Repr

/-- **§ 22 Abs 3:** An wen geht der Bericht?
    * @key p22/abs3/satz3 -/
def empfaenger : Bericht → Empfaenger
  | .wichtigerAnlass => .vorsitzenderDesAufsichtsrats
  | .jahresbericht | .quartalsbericht | .sonderbericht => .aufsichtsrat

/-- **§ 22 Abs 3:** Schuldet der Vorstand diesen Bericht? `festgestellt` ist die Zahl der Arbeitnehmer bei der letzten Feststellung nach § 24 Abs 2, `anlass`: Es liegt ein wichtiger Anlass oder ein erheblicher Umstand vor, je nachdem, um welchen Bericht es geht.
    * @key p22/abs3/satz1
    * @key p22/abs3/satz2
    * @key p22/abs3/satz3 -/
def geschuldet (tag : KalenderTag) (b : Bericht) (festgestellt : Nat) (anlass : Wertung) : Option Ausgang :=
  seit abs1bis3Ab tag (if !aufsichtsratspflicht festgestellt then .nichtGeregelt else match b with
    | .wichtigerAnlass | .sonderbericht => folgeWenn anlass
    | .jahresbericht | .quartalsbericht => .besteht)

/-- **§ 22 Abs 3 Satz 4:** Muss der Bericht schriftlich sein? Den Jahresbericht muss der Vorstand auf Verlangen auch mündlich erläutern.
    * @key p22/abs3/satz4 -/
def schriftlich : Bericht → Ausgang
  | .jahresbericht => .besteht
  | .quartalsbericht => .nichtGeregelt
  | .wichtigerAnlass => .offen
  | .sonderbericht => .offen

/-- **§ 22 Abs 3 Satz 1:** Muss die Vorschaurechnung auch die künftige Finanzlage zeigen? Nur, wenn der Jahresabschluss sie enthält.
    * @key p22/abs3/satz1 -/
def finanzlageInVorschau (imJahresabschluss : Bool) : Ausgang := folgeWenn (ofBool imJahresabschluss)

/-! ## Größere Genossenschaften (Abs 4 bis 7) -/

/-- **§ 22 Abs 4 Satz 1:** Gelten für die Genossenschaft die ergänzenden Vorschriften des UGB (§§ 221 ff)? Zwei der drei Merkmale des § 221 Abs 1 UGB müssen überschritten sein,
    oder die Genossenschaft ist von öffentlichem Interesse (§ 189a Z 1 lit a oder d UGB; seit 19. Februar 2026). Vor dem Stichtag 31. Dezember 2024 kein Ergebnis.
    * @key p22/abs4/satz1 -/
def ergaenzendeRegeln (abschlussstichtag : KalenderTag) (vorvorjahr vorjahr jahr : Merkmale) (oeffentlichesInteresse : Bool) : Option Wertung :=
  let ueber (m : Merkmale) : Bool := decide (2 ≤ zaehlKlein m)
  let nachGroesse : Wertung := if ueber vorvorjahr = ueber jahr ∧ ueber vorjahr = ueber jahr then ofBool (ueber jahr) else .offen
  let nachInteresse : Wertung :=
    if !oeffentlichesInteresse then .nein
    else if Datum.le abs4bis7Ab abschlussstichtag.1 then .ja
    else if Datum.lt (abschlussstichtag.1.plusMonate 5) abs4bis7Ab then .nein else .offen
  seit ⟨2024, 12, 31⟩ abschlussstichtag (oder nachGroesse nachInteresse)

/-- **§ 22 Abs 4 Satz 3:** Kommt für die Genossenschaft ein Nachhaltigkeitsbericht in Frage? Nur für Kreditgenossenschaften, die zwei der drei Merkmale des § 221 Abs 2 UGB überschreiten und im Jahresdurchschnitt mehr als 500 Arbeitnehmer haben.
    * @key p22/abs4/satz3 -/
def nachhaltigkeitsbericht (tag : KalenderTag) (kreditgenossenschaft : Bool) (m : Merkmale) : Option Ausgang :=
  seit abs4bis7Ab tag (if kreditgenossenschaft && decide (2 ≤ zaehlMittel m) && decide (500 < m.arbeitnehmer) then .besteht else .ausgeschlossen)

/-- **§ 22 Abs 5 Satz 1:** Muss die Genossenschaft als Mutterunternehmen die Konzernregeln der §§ 244 bis 267c UGB anwenden? Befreiungen nach diesen Regeln, etwa für kleine Konzerne, sind hier nicht gerechnet.
    * @key p22/abs5/satz1 -/
def konzernregeln (tag : KalenderTag) (sitzImInland : Bool) (einheitlicheLeitung rechteNach244 : Wertung) : Option Ausgang :=
  seit abs4bis7Ab tag (folgeWenn (oder (und (ofBool sitzImInland) einheitlicheLeitung) (und (ofBool sitzImInland) rechteNach244)))

/-- **§ 22 Abs 5 Satz 1:** Kommt ein Nachhaltigkeitsbericht für den Konzern in Frage (§ 267a UGB)?
    * @key p22/abs5/satz1 -/
def konzernNachhaltigkeitsbericht (tag : KalenderTag) (kreditgenossenschaft grosseGruppe : Bool) (beschaeftigteImKonzern : Nat) : Option Ausgang :=
  seit abs4bis7Ab tag (if kreditgenossenschaft && grosseGruppe && decide (500 < beschaeftigteImKonzern) then .besteht else .ausgeschlossen)

/-- Wer prüft. -/
inductive Pruefer where
  /-- Der nach §§ 2 und 3 GenRevG für die Genossenschaft bestellte Revisor. -/
  | revisor
  /-- Ein anderer Revisor, den der Revisionsverband oder das Gericht für den Konzern bestellt hat. -/
  | andererRevisor
  deriving DecidableEq, Repr

/-- **§ 22 Abs 6 Satz 1:** Wer prüft den Jahresabschluss einer größeren Genossenschaft?
    * @key p22/abs6/satz1 -/
def pruefer : Pruefer := .revisor

/-- **§ 22 Abs 6 Satz 2:** Wer prüft den Konzernabschluss?
    * @key p22/abs6/satz2 -/
def konzernpruefer (andererBestellt : Bool) : Pruefer := if andererBestellt then .andererRevisor else .revisor

/-- **§ 22 Abs 6a mit § 277 Abs 1 UGB:** Ist der Abschluss rechtzeitig beim Firmenbuch? Größere Genossenschaften und Mutterunternehmen (Abs 4 und 5) haben neun Monate nach dem Abschlussstichtag Zeit. Für andere sagt Abs 6a nichts: `nichtGeregelt`. Vor dem Stichtag 31. Oktober 2022 kein Ergebnis.
    * @key p22/abs6a -/
def offenlegungRechtzeitig (groessere : Bool) (abschlussstichtag einreichung : KalenderTag) : Option Ausgang :=
  seit ⟨2022, 10, 31⟩ abschlussstichtag (if groessere then erlaubtWenn (UGB.OffenlegungJahresabschluss.einreichungRechtzeitig abschlussstichtag.1 einreichung.1) else .nichtGeregelt)

/-- **§ 22 Abs 6a mit § 94o Abs 1 Z 1:** Gilt für die Zwangsstrafe schon der neue § 284 UGB? Nur für Unterlagen mit einem Abschlussstichtag nach dem 31. März 2026.
    * @key p94o/abs1/satz3
    * @key p94o/abs1/z1/satz1
    * @key p94o/abs1/z1/satz2 -/
def neueZwangsstrafe (abschlussstichtag : KalenderTag) : Bool := UGB.UebergangNachhaltigkeitsbericht.zwangsstrafeNeu abschlussstichtag.1

/-- **§ 94o Abs 1 Z 2:** Kann ein falscher oder unvollständiger Nachhaltigkeitsbericht bestraft werden? In den ersten drei Jahren nur, wenn Genossenschaft und Vertreter eine rechtskräftige Aufforderung des Gerichts nicht befolgen.
    * @key p94o/abs1/z2 -/
def nachhaltigkeitStrafbar (geschaeftsjahrDerAnwendung : Nat) (aufforderungNichtBefolgt : Wertung) : Wertung :=
  UGB.UebergangNachhaltigkeitsbericht.zwangsstrafeInhaltZulaessig geschaeftsjahrDerAnwendung aufforderungNichtBefolgt

/-- Eine Stelle der EU-Verordnung über die Abschlussprüfung; `lit` 1 steht für lit a, 6 für lit f, 16 für lit p. -/
structure Verordnungsstelle where
  artikel : Nat
  absatz : Nat
  lit : Nat
  deriving DecidableEq, Repr

/-- **§ 22 Abs 7 Satz 1 und 2:** Gilt diese Stelle der Verordnung (EU) Nr. 537/2014 für die Prüfung einer Genossenschaft von öffentlichem Interesse? Nur Art 10 und Teile von Art 11; sonst gelten §§ 268 bis 277 UGB.
    * @key p22/abs7/satz1
    * @key p22/abs7/satz2 -/
def verordnungGilt (s : Verordnungsstelle) : Bool :=
  s.artikel == 10 || (s.artikel == 11 && (s.absatz == 1 || (s.absatz == 2 && decide (6 ≤ s.lit) && decide (s.lit ≤ 16)) || (decide (3 ≤ s.absatz) && decide (s.absatz ≤ 5))))

/-- **§ 22 Abs 7 Satz 3:** Gelten die strengeren Ausschlussgründe für Prüfer (§ 271a Abs 1 bis 4 UGB)? Bei Genossenschaften von öffentlichem Interesse immer, gleich wie groß sie sind. Für andere sagt Abs 7 nichts.
    * @key p22/abs7/satz3 -/
def strengeAusschlussgruende (oeffentlichesInteresse : Bool) : Ausgang := folgeWenn (ofBool oeffentlichesInteresse)

/-! ## Sätze -/

/-- **§ 22 Abs 1:** Ein Rechnungswesen braucht jede Genossenschaft, ein Kontrollsystem ab 40 Beschäftigten. -/
theorem geng_kontrollsystem :
    einzurichten (kt 2026 3 2) .rechnungswesen 0 = some .besteht ∧ einzurichten (kt 2026 3 2) .internesKontrollsystem 39 = some .nichtGeregelt ∧ einzurichten (kt 2026 3 2) .internesKontrollsystem 40 = some .besteht ∧
    einzurichten (kt 2008 9 30) .internesKontrollsystem 40 = none ∧ einzurichten (kt 2008 10 1) .internesKontrollsystem 40 = some .besteht := by
  decide

/-- **§ 22 Abs 2:** Beginnt das Geschäftsjahr am 1. Jänner 2026, endet die Frist am 31. Mai. Das ist ein Sonntag, also genügt noch Montag, der 1. Juni. 2027 ist der 31. Mai ein Montag. -/
theorem geng_abschluss_frist :
    abschlussRechtzeitig (kt 2026 1 1) (kt 2026 6 1) = some .ja ∧ abschlussRechtzeitig (kt 2026 1 1) (kt 2026 6 2) = some .nein ∧
    abschlussRechtzeitig (kt 2027 1 1) (kt 2027 5 31) = some .ja ∧ abschlussRechtzeitig (kt 2027 1 1) (kt 2027 6 1) = some .nein ∧
    abschlussRechtzeitig (kt 2025 10 1) (kt 2026 3 2) = some .ja ∧ abschlussRechtzeitig (kt 2025 10 1) (kt 2026 3 3) = some .nein ∧
    abschlussRechtzeitig (kt 2008 9 30) (kt 2008 10 2) = none ∧ abschlussRechtzeitig (kt 2008 10 1) (kt 2008 10 2) = some .ja := by
  decide +kernel

/-- **Pandemie:** Für Geschäftsjahre, die zwischen 15. Oktober 2019 und 31. Oktober 2022 begannen, bleibt die Zeit vom sechsten bis neunten Monat offen, am Schluss aber längstens bis 31. März 2023. -/
theorem geng_abschluss_pandemie :
    abschlussRechtzeitig (kt 2020 1 1) (kt 2020 5 29) = some .ja ∧ abschlussRechtzeitig (kt 2020 1 1) (kt 2020 6 3) = some .offen ∧ abschlussRechtzeitig (kt 2020 1 1) (kt 2020 9 30) = some .offen ∧
    abschlussRechtzeitig (kt 2020 1 1) (kt 2020 10 1) = some .nein ∧
    abschlussRechtzeitig (kt 2022 10 1) (kt 2023 3 31) = some .offen ∧ abschlussRechtzeitig (kt 2022 10 1) (kt 2023 4 3) = some .nein ∧ abschlussRechtzeitig (kt 2022 10 1) (kt 2023 5 15) = some .nein ∧
    abschlussRechtzeitig (kt 2022 7 1) (kt 2023 4 3) = some .nein ∧ pandemieHilftNoch (kt 2022 7 1) ⟨2023, 3, 31⟩ = true ∧ pandemieHilftNoch (kt 2022 8 1) ⟨2023, 3, 31⟩ = true ∧ pandemieHilftNoch (kt 2022 7 2) ⟨2023, 4, 3⟩ = false ∧ pandemieHilftNoch (kt 2022 8 1) ⟨2023, 4, 1⟩ = false ∧
    pandemieStichtag (kt 2019 10 14) = false ∧ pandemieStichtag (kt 2019 10 15) = true ∧ pandemieStichtag (kt 2022 10 31) = true ∧ pandemieStichtag (kt 2022 11 1) = false := by
  decide +kernel

/-- Die Liste enthält jede Angabe des § 22 Abs 2 genau einmal. -/
theorem geng_pflichtangaben_vollstaendig : (∀ a : Angabe, a ∈ pflichtangaben) ∧ pflichtangaben.length = 6 := by
  refine ⟨?_, by decide⟩
  intro a
  cases a <;> decide

/-- **§ 22 Abs 2 und 4:** Der Bericht muss auch sagen, ob die Genossenschaft ihren Zweck erfüllt hat. Größere Genossenschaften teilen die Angaben auf Lagebericht und Anhang auf. -/
theorem geng_bericht_inhalt :
    fehlendeAngaben [] = pflichtangaben ∧ fehlendeAngaben [.geschaeftsverlauf, .lageDesUnternehmens, .mitgliederstand, .geschaeftsanteile, .haftsummenUndEinzahlungen] = [.erfuellungDesZwecks] ∧ fehlendeAngaben pflichtangaben = [] ∧
    pflichtangaben.map (ort true) = [.lagebericht, .lagebericht, .anhang, .anhang, .anhang, .anhang] ∧ pflichtangaben.map (ort false) = List.replicate 6 .bericht ∧
    vorlageAn true = .aufsichtsrat ∧ vorlageAn false = .generalversammlung := by
  decide

/-- **§ 22 Abs 3:** Pflichtberichte gibt es nur ab 40 Beschäftigten, auch wenn eine kleinere Genossenschaft freiwillig einen Aufsichtsrat hat. -/
theorem geng_berichte :
    geschuldet (kt 2026 3 2) .jahresbericht 40 .nein = some .besteht ∧ geschuldet (kt 2026 3 2) .jahresbericht 39 .nein = some .nichtGeregelt ∧ geschuldet (kt 2026 3 2) .quartalsbericht 40 .nein = some .besteht ∧
    geschuldet (kt 2026 3 2) .sonderbericht 40 .ja = some .besteht ∧ geschuldet (kt 2026 3 2) .sonderbericht 40 .nein = some .nichtGeregelt ∧ geschuldet (kt 2026 3 2) .sonderbericht 39 .ja = some .nichtGeregelt ∧
    geschuldet (kt 2026 3 2) .wichtigerAnlass 40 .ja = some .besteht ∧ geschuldet (kt 2026 3 2) .wichtigerAnlass 40 .nein = some .nichtGeregelt ∧ schriftlich .wichtigerAnlass = .offen ∧
    [Bericht.jahresbericht, .quartalsbericht, .wichtigerAnlass, .sonderbericht].map empfaenger = [.aufsichtsrat, .aufsichtsrat, .vorsitzenderDesAufsichtsrats, .aufsichtsrat] ∧
    geschuldet (kt 2008 9 30) .jahresbericht 40 .nein = none ∧ geschuldet (kt 2026 2 18) .jahresbericht 40 .nein = some .besteht ∧
    schriftlich .jahresbericht = .besteht ∧ schriftlich .quartalsbericht = .nichtGeregelt ∧ schriftlich .sonderbericht = .offen ∧ finanzlageInVorschau true = .besteht ∧ finanzlageInVorschau false = .nichtGeregelt := by
  decide

/-- Bilanzsumme und Umsatz in Euro, dazu die Arbeitnehmer. -/
def merkmale (bilanzsumme umsatz arbeitnehmer : Nat) : Merkmale := { bilanzsumme := bilanzsumme, umsatz := umsatz, arbeitnehmer := arbeitnehmer }

/-- **§ 22 Abs 4:** 45 Beschäftigte allein genügen nicht. Mit 7 Millionen Euro Bilanzsumme und 13 Millionen Euro Umsatz an drei Stichtagen hintereinander gelten die strengeren Regeln; mit genau 6,25 Millionen und 12,5 Millionen nicht. -/
theorem geng_groesse :
    ergaenzendeRegeln (kt 2026 12 31) (merkmale 3000000 5000000 45) (merkmale 3000000 5000000 45) (merkmale 3000000 5000000 45) false = some .nein ∧
    ergaenzendeRegeln (kt 2026 12 31) (merkmale 7000000 13000000 45) (merkmale 7000000 13000000 45) (merkmale 7000000 13000000 45) false = some .ja ∧
    ergaenzendeRegeln (kt 2026 12 31) (merkmale 6250000 12500000 51) (merkmale 6250000 12500000 51) (merkmale 6250000 12500000 51) false = some .nein ∧
    ergaenzendeRegeln (kt 2026 12 31) (merkmale 3000000 5000000 45) (merkmale 3000000 5000000 45) (merkmale 7000000 13000000 45) false = some .offen ∧
    ergaenzendeRegeln (kt 2026 12 31) (merkmale 3000000 5000000 45) (merkmale 7000000 13000000 45) (merkmale 7000000 13000000 45) false = some .offen ∧
    ergaenzendeRegeln (kt 2026 12 31) (merkmale 7000000 13000000 45) (merkmale 3000000 5000000 45) (merkmale 3000000 5000000 45) false = some .offen ∧
    ergaenzendeRegeln (kt 2026 12 31) (merkmale 7000000 13000000 45) (merkmale 3000000 5000000 45) (merkmale 7000000 13000000 45) false = some .offen ∧
    ergaenzendeRegeln (kt 2026 12 31) (merkmale 1 1 1) (merkmale 1 1 1) (merkmale 1 1 1) true = some .ja ∧
    ergaenzendeRegeln (kt 2026 2 18) (merkmale 1 1 1) (merkmale 1 1 1) (merkmale 1 1 1) true = some .offen ∧ ergaenzendeRegeln (kt 2026 2 19) (merkmale 1 1 1) (merkmale 1 1 1) (merkmale 1 1 1) true = some .ja ∧
    ergaenzendeRegeln (kt 2025 9 19) (merkmale 1 1 1) (merkmale 1 1 1) (merkmale 1 1 1) true = some .offen ∧ ergaenzendeRegeln (kt 2025 9 18) (merkmale 1 1 1) (merkmale 1 1 1) (merkmale 1 1 1) true = some .nein ∧
    ergaenzendeRegeln (kt 2025 12 31) (merkmale 7000000 13000000 45) (merkmale 7000000 13000000 45) (merkmale 7000000 13000000 45) false = some .ja ∧
    ergaenzendeRegeln (kt 2024 12 30) (merkmale 7000000 13000000 45) (merkmale 7000000 13000000 45) (merkmale 7000000 13000000 45) false = none ∧ ergaenzendeRegeln (kt 2024 12 31) (merkmale 7000000 13000000 45) (merkmale 7000000 13000000 45) (merkmale 7000000 13000000 45) false = some .ja := by
  decide

/-- **§ 22 Abs 4 Satz 3 und Abs 5:** Ein Nachhaltigkeitsbericht kommt nur für große Kreditgenossenschaften mit mehr als 500 Beschäftigten in Frage. -/
theorem geng_nachhaltigkeit :
    nachhaltigkeitsbericht (kt 2026 12 31) true (merkmale 30000000 1 501) = some .besteht ∧ nachhaltigkeitsbericht (kt 2026 12 31) true (merkmale 30000000 60000000 500) = some .ausgeschlossen ∧
    nachhaltigkeitsbericht (kt 2026 12 31) true (merkmale 25000000 50000000 501) = some .ausgeschlossen ∧ nachhaltigkeitsbericht (kt 2026 12 31) false (merkmale 30000000 60000000 501) = some .ausgeschlossen ∧
    nachhaltigkeitsbericht (kt 2026 2 18) true (merkmale 30000000 60000000 501) = none ∧
    konzernNachhaltigkeitsbericht (kt 2026 12 31) true true 501 = some .besteht ∧ konzernNachhaltigkeitsbericht (kt 2026 2 18) true true 501 = none ∧ konzernNachhaltigkeitsbericht (kt 2026 12 31) true true 500 = some .ausgeschlossen ∧
    konzernNachhaltigkeitsbericht (kt 2026 12 31) false true 501 = some .ausgeschlossen ∧ konzernNachhaltigkeitsbericht (kt 2026 12 31) true false 501 = some .ausgeschlossen := by
  decide

/-- **§ 22 Abs 5 und 6:** Leitet eine Genossenschaft mit Sitz im Inland andere Unternehmen, gelten die Konzernregeln des UGB. Auch den Konzern prüft ihr Revisor, wenn kein anderer Revisor bestellt wurde. -/
theorem geng_konzern :
    konzernregeln (kt 2026 12 31) true .ja .nein = some .besteht ∧ konzernregeln (kt 2026 12 31) true .nein .ja = some .besteht ∧ konzernregeln (kt 2026 12 31) true .nein .nein = some .nichtGeregelt ∧
    konzernregeln (kt 2026 12 31) false .ja .ja = some .nichtGeregelt ∧ konzernregeln (kt 2026 12 31) true .offen .nein = some .offen ∧ konzernregeln (kt 2026 2 18) true .ja .ja = none ∧
    pruefer = .revisor ∧ konzernpruefer false = .revisor ∧ konzernpruefer true = .andererRevisor := by
  decide

/-- **§ 22 Abs 6a mit § 94o Abs 1:** Für das Geschäftsjahr 2026 muss der Abschluss einer größeren Genossenschaft bis 30. September 2027 beim Firmenbuch sein. Für kleinere sagt Abs 6a nichts. -/
theorem geng_offenlegung :
    offenlegungRechtzeitig true (kt 2026 12 31) (kt 2027 9 30) = some .besteht ∧ offenlegungRechtzeitig true (kt 2026 12 31) (kt 2027 10 1) = some .ausgeschlossen ∧ offenlegungRechtzeitig false (kt 2026 12 31) (kt 2027 10 1) = some .nichtGeregelt ∧
    offenlegungRechtzeitig true (kt 2025 12 31) (kt 2026 9 30) = some .besteht ∧ offenlegungRechtzeitig true (kt 2022 10 30) (kt 2023 7 28) = none ∧ offenlegungRechtzeitig true (kt 2022 10 31) (kt 2023 7 31) = some .besteht ∧ neueZwangsstrafe (kt 2026 3 31) = false ∧ neueZwangsstrafe (kt 2026 4 1) = true ∧
    nachhaltigkeitStrafbar 3 .nein = .nein ∧ nachhaltigkeitStrafbar 3 .ja = .ja ∧ nachhaltigkeitStrafbar 4 .nein = .offen := by
  decide +kernel

/-- **§ 22 Abs 7:** Von der EU-Verordnung gelten nur Art 10 und Teile von Art 11, zum Beispiel Art 11 Abs 2 lit f bis p, nicht aber lit e. -/
theorem geng_eu_pruefung :
    verordnungGilt ⟨10, 1, 0⟩ = true ∧ verordnungGilt ⟨11, 1, 0⟩ = true ∧ verordnungGilt ⟨11, 2, 5⟩ = false ∧ verordnungGilt ⟨11, 2, 6⟩ = true ∧ verordnungGilt ⟨11, 2, 16⟩ = true ∧ verordnungGilt ⟨11, 2, 17⟩ = false ∧
    verordnungGilt ⟨11, 3, 0⟩ = true ∧ verordnungGilt ⟨11, 5, 0⟩ = true ∧ verordnungGilt ⟨11, 6, 0⟩ = false ∧ verordnungGilt ⟨4, 1, 0⟩ = false ∧ verordnungGilt ⟨17, 1, 0⟩ = false ∧
    strengeAusschlussgruende true = .besteht ∧ strengeAusschlussgruende false = .nichtGeregelt := by
  decide

end AustrianLawLean.GenG.Rechnungswesen
