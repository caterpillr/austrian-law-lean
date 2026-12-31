import AustrianLawLean.KtnAG.Geltung

/-!
# Kärntner Aufzugsgesetz (K-AG): Betriebskontrolle und Meldungen (§ 11a K-AG mit §§ 7 und 16 HBV 2009)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Kärntner Landesrecht, K-AG (Gesetzesnummer 20000019), Fassung vom 28. Dezember 2026, CC BY 4.0: § 11a (`LKT40006511`, gültig ab
1. Juli 2011). Bundesrecht: Hebeanlagen-Betriebsverordnung 2009 (HBV 2009, Gesetzesnummer 20006349): § 6 (`NOR40164816`, ab
18. September 2014), § 7 (`NOR40107237`) und § 16 (`NOR40107246`, beide ab 1. August 2009).

Zitate (wörtlich):
* **§ 11a Abs 2 K-AG:** „Der Umfang der Betriebskontrolle richtet sich nach § 6 Abs. 2 bis 7 HBV 2009.“
* **§ 11a Abs 3 K-AG:** „Die Prüfungsintervalle für Betriebskontrollen richten sich nach § 7 HBV 2009.“
* **§ 11a Abs 5 K-AG:** „Unfälle und außergewöhnliche Vorfälle sind unverzüglich der Behörde, dem Betreiber und dem Aufzugsprüfer zu melden.“
* **§ 7 Abs 4 HBV 2009:** „Bei Treppenschrägaufzügen, betretbaren und nicht betretbaren Güteraufzügen einschließlich Kleingüteraufzügen, bei Fahrsteigen und Fahrtreppen sowie bei Hubtischen sind die Betriebskontrollen in längstens einwöchigen Abständen durchzuführen.“

## Annahmen und Lesarten

1. **Verweis.** § 11a Abs 3 K-AG ordnet die Prüfintervalle nach § 7 HBV 2009 an; § 17 Abs 2 K-AG legt die Fassung fest. § 7 HBV 2009
   gilt seit 1. August 2009 unverändert.
2. **§ 7 Abs 2 und 3 HBV.** Sind die Voraussetzungen beider Absätze erfüllt, gilt der seltenere Abstand (viermal jährlich, Lesart:
   Abs 3 ist der engere Fall).
3. **‚Viermal jährlich … vier Monate nicht überschreiten‘.** Modelliert ist der Höchstabstand zwischen zwei Kontrollen; ob ein Ende
   an einem freien Tag weiterläuft, ist offen. Die Zahl der vier Kontrollen im Jahr selbst wird nicht gezählt.
4. **§ 16 Abs 2 Z 6 HBV** ist ein Grundsatz, der nach § 15b K-AG ‚zu beachten‘ ist.
5. **Anwendungsbereich** nach § 1 ist vorausgesetzt. Ob die Anlage ein privater Treppenschrägaufzug ist (§ 1 Abs 4), ist Eingabe
   (`privat`): Für ihn gilt § 11a nicht.

## Geltungsbeginn

§ 11a K-AG gilt seit 1. Juli 2011, § 7 HBV 2009 seit 1. August 2009; vor dem 1. Juli 2011 geben die Funktionen `none`.

## Rechtsprechung

Abfragen im RIS am 28. Dezember 2026. Im Normfeld bei VwGH und LVwG unter ‚K-AG‘, ‚K-AG 2000‘, ‚AufzugsG Krnt‘ und ‚Aufzugsgesetz Krnt‘:
0 Treffer; welche Schreibweise das RIS führt, ist damit nicht belegt. Mit Suchworten: LVwG ‚K-AG‘ 27 Treffer, keiner nennt im Normenfeld
dieses Gesetz; VwGH ‚K-AG‘ 76 und VfGH ‚K-AG‘ 2 sowie ‚Aufzugsprüfer‘ 1 Treffer (nur Trefferlisten, nicht Text für Text gelesen). Eine
Entscheidung zu den hier modellierten Paragraphen ist darunter nicht bekannt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 11a Abs 2 K-AG bestimmt den Umfang der
Betriebskontrolle nach § 6 Abs 2 bis 7 HBV 2009. Die Kontrollen für Aufzüge und Hebeeinrichtungen für Personen stehen in § 6 Abs 1
HBV 2009 (Fassung seit 18. September 2014), den der Verweis nicht nennt.

## Befunde

* In Kärnten muss ein Aufzug ohne besondere Ausstattung an jedem Betriebstag kontrolliert werden, ein Güteraufzug spätestens alle
  sieben Tage (`ohne_ausstattung_taeglich`, `gueteraufzug_woechentlich`).

## Nicht modelliert

* Die Kontrollpunkte selbst (§ 6 HBV 2009) und § 11a Abs 1 (offensichtlich betriebsgefährliche Mängel: Tatsache).
* § 16 Abs 2 Z 1 bis 5 und 7 bis 10 HBV 2009 (technische Grundsätze ohne Schwelle) und Abs 3 (Vermutung bei eingehaltenen
  Normen samt Entfall von Anzeige- und Genehmigungspflichten).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11a K-AG, §§ 7, 16 HBV 2009 (Abstände der Betriebskontrolle, Meldungen bei Mängeln und Unfällen) | `ausstattung_nur_bei_aufzuegen`, `ohne_ausstattung_taeglich`, `gueteraufzug_woechentlich`

namespace AustrianLawLean.KtnAG.Betriebskontrolle

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.KtnAG.Geltung

/-- Inkrafttreten des § 11a K-AG (LGBl. Nr. 47/2011). -/
def fassungAb : Datum := ⟨2011, 7, 1⟩

/-! ## Abstände (§ 7 HBV 2009) -/

/-- Die Ausstattung nach § 7 Abs 2 Z 1 bis 3 und Abs 3 Z 1 bis 6 HBV 2009. -/
structure Ausstattung where
  /-- Abs 2 Z 1: Tür, Lichtschranke, Lichtgitter oder bewegliche Schwelle an jeder Lastträgeröffnung. -/
  sicherungJederOeffnung : Bool
  /-- Abs 3 Z 1: Türen an allen Lastträgeröffnungen. -/
  tuerenAnAllenOeffnungen : Bool
  /-- Abs 2 Z 2 und Abs 3 Z 2: Fehlschließsicherungen an allen Schachttürverriegelungen. -/
  fehlschliesssicherungen : Bool
  /-- Abs 2 Z 3: durchgehende Umwehrung oder Lastträgertürverriegelungen mit Fehlschließsicherung. -/
  umwehrungOderVerriegelung : Bool
  /-- Abs 3 Z 3: massive Schächte. -/
  massiveSchaechte : Bool
  /-- Abs 3 Z 4 und 5: unzerbrechliche Materialien von Wänden, Decken und Türen. -/
  unzerbrechlich : Bool
  /-- Abs 3 Z 6: Fernüberwachung mit den organisatorischen Voraussetzungen. -/
  fernueberwachung : Bool

/-- Eine Anlage ohne besondere Ausstattung. -/
def musterOhne : Ausstattung := ⟨false, false, false, false, false, false, false⟩

/-- Eine Anlage mit aller genannten Ausstattung. -/
def musterVoll : Ausstattung := ⟨true, true, true, true, true, true, true⟩

/-- Wie oft die Betriebskontrolle durchzuführen ist. -/
inductive Abstand where
  /-- § 7 Abs 1: an jedem Betriebstag. -/
  | jedenBetriebstag
  /-- § 7 Abs 2: wöchentlich. -/
  | woechentlich
  /-- § 7 Abs 3: viermal jährlich, höchstens vier Monate Abstand. -/
  | viermalJaehrlich
  /-- § 7 Abs 4: in längstens einwöchigen Abständen. -/
  | laengstensWoechentlich
  deriving DecidableEq, Repr

/-- § 7 Abs 2: die drei Voraussetzungen für die wöchentliche Kontrolle. -/
def abs2Erfuellt (a : Ausstattung) : Bool :=
  a.sicherungJederOeffnung && a.fehlschliesssicherungen && a.umwehrungOderVerriegelung

/-- § 7 Abs 3: die sechs Voraussetzungen für die Kontrolle viermal jährlich. -/
def abs3Erfuellt (a : Ausstattung) : Bool :=
  a.tuerenAnAllenOeffnungen && a.fehlschliesssicherungen && a.massiveSchaechte && a.unzerbrechlich && a.fernueberwachung

/-- § 11a Abs 3 K-AG, § 7 HBV 2009: der Abstand der Betriebskontrollen. `none` für den privaten Treppenschrägaufzug: § 11a gilt
    für ihn nach § 1 Abs 4 nicht. -/
def abstand (stichtag : Datum) (privat : Bool) (art : Art) (a : Ausstattung) : Option Abstand :=
  if stichtag.lt fassungAb || (privat && (stichtag.lt Geltung.fassungAb || !Geltung.giltPrivatemTreppenlift .p11a)) then none
  else some (match art with
    | .aufzug | .hebeeinrichtungFuerPersonen =>
      if abs3Erfuellt a then .viermalJaehrlich else if abs2Erfuellt a then .woechentlich else .jedenBetriebstag
    | _ => .laengstensWoechentlich)

/-- § 7 Abs 3 HBV 2009: ist die nächste Kontrolle am Tag `naechste` innerhalb von vier Monaten nach `letzte`? -/
def quartalRechtzeitig (letzte naechste : Datum) : Wertung :=
  if letzte.lt fassungAb then .offen
  else rechtzeitigMitOderOhneVerschiebung (letzte.plusMonate 4) naechste

/-! ## Meldungen (§ 11a Abs 4 und 5) -/

/-- Die Empfänger einer Meldung. -/
structure Empfaenger where
  behoerde : Bool
  betreiber : Bool
  aufzugspruefer : Bool
  deriving DecidableEq, Repr

/-- § 11a Abs 4 und 5: wem Wärter oder Betreuungsunternehmen unverzüglich melden. `unfallOderVorfall`: Unfall oder
    außergewöhnlicher Vorfall (Abs 5); sonst zählt ein wahrgenommener Mangel, der nicht sofort behoben werden kann (Abs 4).
    `privat`: Für den nicht allgemein zugänglichen Treppenschrägaufzug gilt § 11a nach § 1 Abs 4 nicht: niemandem. -/
def meldung (stichtag : Datum) (privat unfallOderVorfall mangelNichtSofortBehebbar : Bool) : Option Empfaenger :=
  if stichtag.lt fassungAb || (privat && stichtag.lt Geltung.fassungAb) then none
  else if privat && !Geltung.giltPrivatemTreppenlift .p11a then some ⟨false, false, false⟩
  else some ⟨unfallOderVorfall, unfallOderVorfall || mangelNichtSofortBehebbar, unfallOderVorfall⟩

/-! ## Bremsfangsystem bei Modernisierung (§ 16 Abs 2 Z 6 HBV 2009) -/

/-- § 16 Abs 2 Z 6: Bei der Modernisierung eines Aufzugs oder einer Hebeeinrichtung für Personen, die vor der ASV 1996 in Verkehr
    gebracht wurden und nicht CE-gekennzeichnet sind (`altOhneCE`), ist das Bremsfangsystem ein Grundsatz bei mehr als 0,6 m/s
    (60 cm/s). Eine Hebeeinrichtung fährt nach § 2 lit b K-AG höchstens 0,15 m/s; eine schnellere gibt es nicht (`none`). -/
def bremsfangGrundsatz (stichtag : Datum) (art : Art) (modernisierung altOhneCE : Bool) (cmProSekunde : Nat) : Option Bool :=
  if stichtag.lt fassungAb || (art == .hebeeinrichtungFuerPersonen && decide (15 < cmProSekunde)) then none
  else some ((art == .aufzug || art == .hebeeinrichtungFuerPersonen) && modernisierung && altOhneCE
    && decide (60 < cmProSekunde))

/-! ## Sätze -/

/-- § 7 Abs 1 bis 4 HBV: Die Ausstattung ändert den Abstand nur bei Aufzügen und Hebeeinrichtungen für Personen. -/
theorem ausstattung_nur_bei_aufzuegen (stichtag : Datum) (art : Art) (a b : Ausstattung) (h1 : art ≠ .aufzug)
    (h2 : art ≠ .hebeeinrichtungFuerPersonen) : abstand stichtag false art a = abstand stichtag false art b := by
  cases art <;> simp [abstand] at h1 h2 ⊢

/-- § 7 Abs 1: Ohne besondere Ausstattung ist ein Aufzug an jedem Betriebstag zu kontrollieren. -/
theorem ohne_ausstattung_taeglich (stichtag : Datum) (ht : stichtag.lt fassungAb = false) :
    abstand stichtag false .aufzug musterOhne = some .jedenBetriebstag := by
  simp [abstand, ht, abs2Erfuellt, abs3Erfuellt, musterOhne]

/-- § 7 Abs 4: Ein Güteraufzug ist bei jeder Ausstattung in längstens einwöchigen Abständen zu kontrollieren. -/
theorem gueteraufzug_woechentlich (stichtag : Datum) (a : Ausstattung) (ht : stichtag.lt fassungAb = false) :
    abstand stichtag false .gueteraufzug a = some .laengstensWoechentlich := by
  simp [abstand, ht]

/-- § 7 Abs 3: Sind alle sechs Voraussetzungen erfüllt, ist viermal jährlich zu kontrollieren. -/
theorem voll_ausgestattet_quartalsweise (stichtag : Datum) (a : Ausstattung) (h : abs3Erfuellt a = true)
    (ht : stichtag.lt fassungAb = false) : abstand stichtag false .aufzug a = some .viermalJaehrlich := by
  simp [abstand, ht, h]

/-- § 11a Abs 5: Nach einem Unfall ist allen drei Stellen zu melden. -/
theorem unfall_an_alle (stichtag : Datum) (m : Bool) (ht : stichtag.lt fassungAb = false) :
    meldung stichtag false true m = some ⟨true, true, true⟩ := by
  simp [meldung, ht]

/-! ## Beispiele -/

example : abstand ⟨2027, 1, 1⟩ false .aufzug musterOhne = some .jedenBetriebstag := by decide
example : abstand ⟨2027, 1, 1⟩ false .aufzug musterVoll = some .viermalJaehrlich :=
  voll_ausgestattet_quartalsweise _ _ (by decide) (by decide)
example : abstand ⟨2027, 1, 1⟩ false .hebeeinrichtungFuerPersonen { musterVoll with fernueberwachung := false }
    = some .woechentlich := by decide
example : abstand ⟨2027, 1, 1⟩ false .aufzug { musterVoll with massiveSchaechte := false } = some .woechentlich := by decide
example : abstand ⟨2027, 1, 1⟩ false .aufzug { musterVoll with unzerbrechlich := false } = some .woechentlich := by decide
example : abstand ⟨2027, 1, 1⟩ false .aufzug { musterVoll with tuerenAnAllenOeffnungen := false } = some .woechentlich := by
  decide
example : abstand ⟨2027, 1, 1⟩ false .aufzug { musterVoll with fehlschliesssicherungen := false } = some .jedenBetriebstag := by
  decide
example : abstand ⟨2027, 1, 1⟩ false .aufzug
    { musterOhne with sicherungJederOeffnung := true, fehlschliesssicherungen := true } = some .jedenBetriebstag := by decide
example : abstand ⟨2027, 1, 1⟩ false .gueteraufzug musterOhne = some .laengstensWoechentlich := by decide
example : abstand ⟨2027, 1, 1⟩ false .fahrtreppe musterVoll = abstand ⟨2027, 1, 1⟩ false .fahrtreppe musterOhne :=
  ausstattung_nur_bei_aufzuegen _ _ _ _ (by decide) (by decide)
example : abstand ⟨2027, 1, 1⟩ false .aufzug musterOhne = some .jedenBetriebstag := ohne_ausstattung_taeglich _ (by decide)
example : abstand ⟨2027, 1, 1⟩ false .gueteraufzug musterVoll = some .laengstensWoechentlich :=
  gueteraufzug_woechentlich _ _ (by decide)
example : abstand ⟨2011, 6, 30⟩ false .aufzug musterOhne = none := by decide

example : quartalRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 5, 14⟩ = .ja := by decide +kernel
example : quartalRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 5, 19⟩ = .nein := by decide +kernel
/-- Ende am Samstag, 15. Mai 2027, Pfingstmontag am 17. Mai: offen bis zum nächsten Werktag. -/
example : quartalRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 5, 18⟩ = .offen := by decide +kernel
example : quartalRechtzeitig ⟨2011, 1, 15⟩ ⟨2011, 2, 1⟩ = .offen := by decide +kernel

example : meldung ⟨2027, 1, 1⟩ false false true = some ⟨false, true, false⟩ := by decide
example : meldung ⟨2027, 1, 1⟩ true true true = some ⟨false, false, false⟩ := by decide
example : abstand ⟨2027, 1, 1⟩ true .treppenschraegaufzug musterOhne = none := by decide
example : meldung ⟨2027, 1, 1⟩ false false false = some ⟨false, false, false⟩ := by decide
example : meldung ⟨2027, 1, 1⟩ false true false = some ⟨true, true, true⟩ := unfall_an_alle _ _ (by decide)
example : meldung ⟨2011, 6, 30⟩ false true true = none := by decide

example : bremsfangGrundsatz ⟨2027, 1, 1⟩ .aufzug true true 60 = some false := by decide
example : bremsfangGrundsatz ⟨2027, 1, 1⟩ .aufzug true true 61 = some true := by decide
example : bremsfangGrundsatz ⟨2027, 1, 1⟩ .hebeeinrichtungFuerPersonen true true 61 = none := by decide
example : bremsfangGrundsatz ⟨2027, 1, 1⟩ .hebeeinrichtungFuerPersonen true true 15 = some false := by decide
example : bremsfangGrundsatz ⟨2027, 1, 1⟩ .gueteraufzug true true 100 = some false := by decide
example : bremsfangGrundsatz ⟨2027, 1, 1⟩ .aufzug false true 100 = some false := by decide
example : bremsfangGrundsatz ⟨2027, 1, 1⟩ .aufzug true false 100 = some false := by decide
example : bremsfangGrundsatz ⟨2011, 6, 30⟩ .aufzug true true 100 = none := by decide

end AustrianLawLean.KtnAG.Betriebskontrolle
