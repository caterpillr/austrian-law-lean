import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Veranstaltungsgesetz 2003: Zuständigkeit, Einstellung, Befugnisse, Auflagen, Verfall (§§ 8, 10, 25, 26, 32, 33)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20000208; § 8 LTI40050714 (in Kraft seit 4. Mai 2024), § 10
LTI40035726 (seit 1. Jänner 2014), § 25 LTI40046714 (seit 23. November 2021), § 26 LTI40049214, § 32 LTI40049217 und § 33
LTI40049218 (jeweils seit 6. Mai 2023); abgerufen am 26. Dezember 2026. CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 25 Abs 1: „Behörde im Sinn dieses Gesetzes ist, soweit nach § 21 Abs. 1 oder im Abs. 2 nichts anderes bestimmt ist: a) der
Bürgermeister der Gemeinde, in der die Veranstaltung durchgeführt werden soll, in der Stadt Innsbruck der Stadtmagistrat, b) die
Bezirkshauptmannschaft, wenn sich die Veranstaltung auf das Gebiet mehrerer Gemeinden eines politischen Bezirkes erstreckt, oder
c) die Landesregierung, wenn sich die Veranstaltung auf das Gebiet mehrerer politischer Bezirke erstreckt.“

§ 26 Abs 1 (Satzteil): „Die Überwachungsbehörde (§ 25 Abs. 2) hat die Veranstaltung sofort einzustellen, wenn a) eine
anmeldepflichtige Veranstaltung ohne Anmeldung oder trotz Untersagung durchgeführt wird“.

§ 8 Abs 1 Satz 3: „Auflagen sind auf Antrag mit Bescheid aufzuheben, wenn und soweit die Voraussetzungen für ihre Vorschreibung
nicht mehr vorliegen.“

§ 32 Abs 5: „Der Versuch ist strafbar.“ Abs 6: „Werden Verwaltungsübertretungen mit Spielautomaten nicht in Tirol begangen,
gelten sie als an jenem Ort begangen, von dem aus die Teilnahme in Tirol erfolgt.“

§ 33 Abs 2 Satz 1: „Rechtskräftige Bewilligungen und rechtmäßige Anmeldungen nach dem Tiroler Veranstaltungsgesetz 1982 sowie
rechtskräftige Bewilligungen nach dem Tiroler Lichtspielgesetz und die jeweiligen Fortbetriebsrechte bleiben aufrecht.“

## Geltungsbeginn

Jede Funktion nimmt den Tag (`stichtag`) und gibt vor dem Inkrafttreten der modellierten Fassung `none`. Vor dem 6. Mai 2023
enthielt § 26 Abs 1 zusätzlich den Einstellungsgrund des verbotswidrigen Zutritts von Kindern und Jugendlichen; § 25 bis
22. November 2021 in einer Fassung, die in Abs 1 auf „§ 21“ ohne Absatz verwies; § 8 erhielt am 4. Mai 2024 den Abs 5.
Das Gesetz selbst gilt seit 1. Dezember 2003; für Vorgänge aus der Zeit davor steht § 33.

## Rechtsprechung

Gesucht am 26. Dezember 2026 im RIS nach der Norm ‚VeranstaltungsG Tir 2003‘ (VwGH 15, LVwG 31 Treffer). Unter den VwGH-Rechtssätzen
keiner zu §§ 10, 25, 26 oder 33; die LVwG-Entscheidungen zu § 8 sind nicht gelesen, die Lesarten oben stützen sich auf keine.

## Annahmen und Lesarten

0. **Geltung:** Vorausgesetzt ist eine öffentliche Veranstaltung, für die das Gesetz gilt; die Ausnahmen des § 1 Abs 2 und 3
   sind nicht modelliert.
1. **§ 25 Abs 1:** Ob sich eine Veranstaltung auf mehrere Gemeinden oder Bezirke erstreckt, ist eine Eingabe. Innerhalb eines
   Bezirks mit einer Gemeinde gilt lit a. Sondervorschriften des § 21 Abs 1 bleiben außen.
2. **§ 25 Abs 2:** „jedoch mit Ausnahme der betriebstechnischen Angelegenheiten“ nimmt diese von der Zuständigkeit der
   Landespolizeidirektion in Innsbruck aus; sie bleiben bei der Behörde der Grundregel (§ 10 Abs 6 setzt das voraus). Bei lit a ist
   das die Behörde nach Abs 1. Bei lit b ist in Innsbruck der Stadtmagistrat angenommen, wenn die Bedeutung nicht über eine Gemeinde
   hinausreicht (*Lesart*); reicht sie darüber hinaus, nennt der Text für die betriebstechnischen Angelegenheiten keine Behörde,
   denn Innsbruck als Statutarstadt hat keine Bezirkshauptmannschaft (`none`). Ebenso `none`: mehrere Gemeinden mit Innsbruck in
   nur einem Bezirk (gibt es nicht), Innsbruck mit mehreren Bezirken (die Landespolizeidirektion ist nur für das Stadtgebiet
   genannt) und eine Veranstaltung auf mehreren Gemeindegebieten, deren Bedeutung nicht über eine Gemeinde hinausreichen soll.
3. **§ 26 Abs 3 lit a Z 1:** Die unmittelbar drohende Gefahr und die Notwendigkeit sind Wertungen; lit a ist eine Befugnis.
4. **§ 33 Abs 2:** Alte Rechte „bleiben aufrecht“; ob eine konkrete Bewilligung rechtskräftig oder rechtmäßig war, ist eine Tatsache.

## Befunde

* Der Fassungsvergleich zeigt: Bis 5. Mai 2023 nannte § 26 Abs 1 auch den Zutritt von Kindern und Jugendlichen als
  Einstellungsgrund; die geltende Fassung nennt ihn nicht mehr. Ihre Gründe sind die fünf Eingaben von `einstellung_gruende`.

## Nicht modelliert

* § 8 Abs 2 bis 5 (Ankündigungsbeschränkung, Befristung, Ordner- und Feuerwehrdienst als Ermessen), § 20 (Staats- oder
  Landestrauer: Verordnung nach Ermessen), § 26 Abs 2 (Zwangsgewalt), § 26b (Sachverständige), § 33 Abs 5 (Mindeststand der Technik), § 27 bis § 31, § 32 Abs 1 bis 3 (in
  `TirVAG.Anmeldung`), § 33 Abs 1 und 3 bis 7, 9 und 10.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 10, 25, 26, 32, 33 Abs 2 Tiroler Veranstaltungsgesetz (Zuständigkeit, Einstellung, Räumung, Auflagen, Verfall) | `einstellung_gruende`, `bezirk_schlaegt_gemeinde`

namespace AustrianLawLean.TirVAG.Vollzug

open AustrianLawLean.Grundlagen
open Grundlagen.Wertung
open Wertung (ja nein offen)

/-- Inkrafttreten der modellierten Fassung des § 8. -/
def fassung8 : Datum := { jahr := 2024, monat := 5, tag := 4 }

/-- Inkrafttreten der modellierten Fassung des § 10. -/
def fassung10 : Datum := { jahr := 2014, monat := 1, tag := 1 }

/-- Inkrafttreten der modellierten Fassung des § 25. -/
def fassung25 : Datum := { jahr := 2021, monat := 11, tag := 23 }

/-- Inkrafttreten der modellierten Fassung der §§ 26, 32 und 33. -/
def fassung26 : Datum := { jahr := 2023, monat := 5, tag := 6 }

/-- Die Behörden nach § 25. -/
inductive Behoerde where
  | buergermeister
  /-- in Innsbruck der Stadtmagistrat. -/
  | stadtmagistrat
  | bezirkshauptmannschaft
  | landesregierung
  | landespolizeidirektion
  deriving DecidableEq, Repr

/-- Die räumliche Lage einer Veranstaltung. -/
structure Ort where
  innsbruck : Bool
  mehrereGemeinden : Bool
  mehrereBezirke : Bool
  deriving Repr

/-- § 25 Abs 1: die Behörde, soweit nichts anderes bestimmt ist. Mehrere Bezirke gehen vor, dann mehrere Gemeinden. -/
def behoerde (stichtag : Datum) (o : Ort) : Option Behoerde :=
  if Datum.le fassung25 stichtag && !(o.innsbruck && o.mehrereGemeinden && !o.mehrereBezirke) then
    some (if o.mehrereBezirke then .landesregierung
      else if o.mehrereGemeinden then .bezirkshauptmannschaft
      else if o.innsbruck then .stadtmagistrat else .buergermeister)
  else none

/-- Der Gegenstand der Überwachung nach § 25 Abs 2. -/
inductive Gegenstand where
  /-- lit a: anmeldepflichtige Veranstaltung. -/
  | anmeldepflichtig (betriebstechnisch : Bool)
  /-- lit b: nicht anmeldepflichtig; `nurEineGemeinde`: die Bedeutung reicht nicht über eine Gemeinde hinaus. -/
  | nichtAnmeldepflichtig (nurEineGemeinde betriebstechnisch : Bool)
  /-- lit c: Verbote nach § 19 Abs 1. -/
  | verbot
  deriving Repr

/-- § 25 Abs 2: die Überwachungsbehörde. -/
def ueberwachung (stichtag : Datum) (o : Ort) : Gegenstand → Option Behoerde
  | g =>
    (behoerde stichtag o).bind fun grund =>
      if o.innsbruck && o.mehrereBezirke then none
      else match g with
      | .anmeldepflichtig tech => some (if o.innsbruck && !tech then .landespolizeidirektion else grund)
      | .nichtAnmeldepflichtig eine tech =>
        if eine && (o.mehrereGemeinden || o.mehrereBezirke) then none
        else if o.innsbruck then
          (if tech then (if eine then some .stadtmagistrat else none) else some .landespolizeidirektion)
        else some (if eine then .buergermeister else .bezirkshauptmannschaft)
      | .verbot => some (if o.innsbruck then .landespolizeidirektion else .bezirkshauptmannschaft)

/-- Was § 26 Abs 1 an der Veranstaltung feststellt. -/
structure Verstoss where
  /-- lit a: anmeldepflichtig ohne Anmeldung oder trotz Untersagung. -/
  ohneAnmeldungOderUntersagt : Bool
  /-- lit b: nicht entsprechend der Anmeldung. -/
  abweichendVonAnmeldung : Bool
  /-- lit b: eine Vorschreibung nicht eingehalten. -/
  vorschreibungMissachtet : Bool
  /-- lit c: verbotene Veranstaltung nach § 19 Abs 1. -/
  verboten : Bool
  /-- lit d: entgegen einer zeitlichen Beschränkung nach § 20. -/
  entgegenBeschraenkung : Bool
  deriving Repr

/-- § 26 Abs 1: Muss die Überwachungsbehörde die Veranstaltung sofort einstellen? -/
def mussEinstellen (stichtag : Datum) (v : Verstoss) : Option Bool :=
  if Datum.le fassung26 stichtag then
    some (v.ohneAnmeldungOderUntersagt || v.abweichendVonAnmeldung || v.vorschreibungMissachtet || v.verboten ||
      v.entgegenBeschraenkung)
  else none

/-- § 26 Abs 3 lit a: Dürfen die Organe des öffentlichen Sicherheitsdienstes die Veranstaltung unterbinden?
`gefahr`: Abwehr einer unmittelbar drohenden Gefahr ist notwendig (Z 1); `ausschankEntgegen`: entgegen einer Vorschreibung nach § 18 Abs 1
lit a werden alkoholische Getränke ausgeschenkt oder verkauft, `gefaehrlicheBehaelter`: oder Getränke in gefährlichen Behältern abgegeben
(beides Z 2); `ordnerdienstFehlt`: vorgeschriebener Ordnerdienst fehlt oder ungenügend (Z 3). -/
def darfUnterbinden (stichtag : Datum) (gefahr : Wertung) (ausschankEntgegen gefaehrlicheBehaelter : Bool)
    (ordnerdienstFehlt : Wertung) : Option Wertung :=
  if Datum.le fassung26 stichtag then
    some (Wertung.oder gefahr (Wertung.oder (Wertung.ofBool (ausschankEntgegen || gefaehrlicheBehaelter)) ordnerdienstFehlt))
  else none

/-- § 10 Abs 3: Darf die Behörde die Räumung verfügen? lit a unmittelbare Gefahr, lit b begründeter Anschein strafgesetzwidriger
Veranstaltungen. -/
def darfRaeumen (stichtag : Datum) (unmittelbareGefahr anscheinStrafbar : Wertung) : Option Wertung :=
  if Datum.le fassung10 stichtag then some (Wertung.oder unmittelbareGefahr anscheinStrafbar) else none

/-- § 10 Abs 1 und 2: Haben die Organe Zutritt? Zur Wahrnehmung ihrer Aufgaben im erforderlichen Ausmaß während der
Betriebszeiten, außerhalb bei Gefahr im Verzug. -/
def zutritt (stichtag : Datum) (zurAufgabeErforderlich : Wertung) (waehrendBetriebszeit : Bool) (gefahrImVerzug : Wertung) :
    Option Wertung :=
  if Datum.le fassung10 stichtag then
    some (Wertung.und zurAufgabeErforderlich (Wertung.oder (Wertung.ofBool waehrendBetriebszeit) gefahrImVerzug))
  else none

/-- § 8 Abs 1 Satz 1 und 2: Darf die Behörde eine Auflage vorschreiben? Sie muss zur Erfüllung der Erfordernisse nach § 3
notwendig und verhältnismäßig sein. -/
def auflageZulaessig (stichtag : Datum) (notwendig verhaeltnismaessig : Wertung) : Option Wertung :=
  if Datum.le fassung8 stichtag then some (Wertung.und notwendig verhaeltnismaessig) else none

/-- § 8 Abs 1 Satz 3: Ist eine Auflage aufzuheben? Auf Antrag, wenn die Voraussetzungen nicht mehr vorliegen. -/
def auflageAufzuheben (stichtag : Datum) (antrag : Bool) (voraussetzungenWeggefallen : Wertung) : Option Wertung :=
  if Datum.le fassung8 stichtag then
    some (Wertung.und (Wertung.ofBool antrag) voraussetzungenWeggefallen)
  else none

/-- § 32 Abs 4: Ist der Verfall eines Gegenstandes zulässig? Nach Maßgabe des § 17 VStG (`nachVstg`) und bei angemessenem
Verhältnis des Wertes zu Verschulden und Schaden. -/
def verfallZulaessig (stichtag : Datum) (nachVstg wertAngemessen : Wertung) : Option Wertung :=
  if Datum.le fassung26 stichtag then some (Wertung.und nachVstg wertAngemessen) else none

/-- § 32 Abs 6: An welchem Ort gilt eine Übertretung mit Spielautomaten als begangen? -/
inductive Tatort where
  | tatsaechlich
  /-- der Ort, von dem aus die Teilnahme in Tirol erfolgt. -/
  | teilnahmeort
  /-- nicht in Tirol begangen und keine Teilnahme in Tirol: Abs 6 sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 32 Abs 6, für Übertretungen mit Spielautomaten. -/
def tatort (stichtag : Datum) (inTirolBegangen teilnahmeInTirol : Bool) : Option Tatort :=
  if Datum.le fassung26 stichtag then
    some (if inTirolBegangen then .tatsaechlich else if teilnahmeInTirol then .teilnahmeort else .nichtGeregelt)
  else none

/-- Die Rechte, die § 33 Abs 2 aus der Zeit vor dem Gesetz nennt. -/
inductive Altrecht where
  /-- Satz 1: Bewilligung oder Anmeldung; `rechtsgueltig`: rechtskräftig bzw. rechtmäßig. -/
  | bewilligungOderAnmeldung (rechtsgueltig : Bool)
  /-- Satz 1: Fortbetriebsrecht. -/
  | fortbetriebsrecht
  /-- Satz 2: sonstige Anordnung; `vorschreibbar`: sie könnte nach diesem Gesetz vorgeschrieben werden. -/
  | sonstigeAnordnung (vorschreibbar : Bool)
  deriving Repr

/-- § 33 Abs 2: Bleibt das alte Recht aufrecht? -/
def altesRechtAufrecht (stichtag : Datum) : Altrecht → Option Bool
  | r =>
    if Datum.le fassung26 stichtag then
      some (match r with
        | .bewilligungOderAnmeldung g => g
        | .fortbetriebsrecht => true
        | .sonstigeAnordnung v => v)
    else none

/-- § 26 Abs 1: Im Modell entscheiden allein die fünf Gründe; keiner davon erfüllt heißt kein Einstellungszwang (ausgewiesen:
folgt unmittelbar aus der Definition). -/
theorem einstellung_gruende (s : Datum) (hs : Datum.le fassung26 s = true) (v : Verstoss) :
    mussEinstellen s v = some false ↔
      v.ohneAnmeldungOderUntersagt = false ∧ v.abweichendVonAnmeldung = false ∧ v.vorschreibungMissachtet = false ∧
        v.verboten = false ∧ v.entgegenBeschraenkung = false := by
  simp [mussEinstellen, hs, and_assoc]

/-- § 25 Abs 1 lit c geht vor lit b: Erstreckt sich die Veranstaltung auf mehrere Bezirke, ist die Landesregierung zuständig,
auch wenn sie dabei mehrere Gemeinden berührt (ausgewiesen: folgt unmittelbar aus der Definition). -/
theorem bezirk_schlaegt_gemeinde (s : Datum) (hs : Datum.le fassung25 s = true) (i m : Bool) :
    behoerde s ⟨i, m, true⟩ = some .landesregierung := by
  simp [behoerde, hs]

/-- Stichtag der Beispiele. -/
def beispielTag : Datum := { jahr := 2027, monat := 7, tag := 10 }

def beispielKitzbuehel : Ort := { innsbruck := false, mehrereGemeinden := false, mehrereBezirke := false }

def beispielIbk : Ort := { beispielKitzbuehel with innsbruck := true }

def beispielOhneVerstoss : Verstoss := ⟨false, false, false, false, false⟩

example : behoerde beispielTag beispielKitzbuehel = some .buergermeister := by decide +kernel
example : behoerde beispielTag beispielIbk = some .stadtmagistrat := by decide +kernel
example : behoerde beispielTag { beispielKitzbuehel with mehrereGemeinden := true } = some .bezirkshauptmannschaft := by
  decide +kernel
example : behoerde beispielTag { beispielKitzbuehel with mehrereBezirke := true } = some .landesregierung := by decide +kernel
example : behoerde ⟨2021, 11, 22⟩ beispielIbk = none := by decide +kernel
example : ueberwachung beispielTag beispielIbk (.anmeldepflichtig false) = some .landespolizeidirektion := by decide +kernel
example : ueberwachung beispielTag beispielIbk (.anmeldepflichtig true) = some .stadtmagistrat := by decide +kernel
example : ueberwachung beispielTag beispielKitzbuehel (.anmeldepflichtig false) = some .buergermeister := by decide +kernel
example : ueberwachung beispielTag beispielKitzbuehel (.nichtAnmeldepflichtig true false) = some .buergermeister := by
  decide +kernel
example : ueberwachung beispielTag beispielKitzbuehel (.nichtAnmeldepflichtig false false) = some .bezirkshauptmannschaft := by
  decide +kernel
example : ueberwachung beispielTag beispielIbk (.nichtAnmeldepflichtig false false) = some .landespolizeidirektion := by
  decide +kernel
example : ueberwachung beispielTag beispielIbk (.nichtAnmeldepflichtig true false) = some .landespolizeidirektion := by
  decide +kernel
example : ueberwachung beispielTag beispielKitzbuehel .verbot = some .bezirkshauptmannschaft := by decide +kernel
example : ueberwachung beispielTag beispielIbk .verbot = some .landespolizeidirektion := by decide +kernel
example : mussEinstellen beispielTag beispielOhneVerstoss = some false := by decide +kernel
example : mussEinstellen beispielTag { beispielOhneVerstoss with ohneAnmeldungOderUntersagt := true } = some true := by
  decide +kernel
example : mussEinstellen beispielTag { beispielOhneVerstoss with abweichendVonAnmeldung := true } = some true := by decide +kernel
example : mussEinstellen beispielTag { beispielOhneVerstoss with vorschreibungMissachtet := true } = some true := by
  decide +kernel
example : mussEinstellen beispielTag { beispielOhneVerstoss with verboten := true } = some true := by decide +kernel
example : mussEinstellen beispielTag { beispielOhneVerstoss with entgegenBeschraenkung := true } = some true := by decide +kernel
example : darfUnterbinden beispielTag .nein false false .nein = some .nein := by decide +kernel
example : darfUnterbinden fassung26 .nein false false .nein = some .nein := by decide +kernel
example : darfUnterbinden beispielTag .nein true false .nein = some .ja := by decide +kernel
example : darfUnterbinden beispielTag .nein false true .nein = some .ja := by decide +kernel
example : darfUnterbinden beispielTag .offen false false .nein = some .offen := by decide +kernel
example : darfRaeumen beispielTag .nein .ja = some .ja := by decide +kernel
example : zutritt beispielTag .ja false .nein = some .nein ∧ zutritt beispielTag .ja false .ja = some .ja := by decide +kernel
example : zutritt beispielTag .ja true .nein = some .ja ∧ zutritt beispielTag .nein true .ja = some .nein := by decide +kernel
example : auflageZulaessig beispielTag .ja .nein = some .nein := by decide +kernel
example : auflageAufzuheben beispielTag false .ja = some .nein ∧ auflageAufzuheben beispielTag true .ja = some .ja := by
  decide +kernel
example : auflageZulaessig ⟨2024, 5, 3⟩ .ja .ja = none := by decide +kernel
example : verfallZulaessig beispielTag .ja .nein = some .nein := by decide +kernel
example : tatort beispielTag false true = some .teilnahmeort ∧ tatort beispielTag true false = some .tatsaechlich := by decide +kernel
example : altesRechtAufrecht beispielTag (.bewilligungOderAnmeldung true) = some true := by decide +kernel
example : altesRechtAufrecht beispielTag (.bewilligungOderAnmeldung false) = some false := by decide +kernel
example : altesRechtAufrecht beispielTag .fortbetriebsrecht = some true := by decide +kernel
example : altesRechtAufrecht beispielTag (.sonstigeAnordnung false) = some false := by decide +kernel
example : tatort beispielTag false false = some .nichtGeregelt := by decide +kernel
example : behoerde beispielTag ⟨true, true, false⟩ = none := by decide +kernel
example : ueberwachung beispielTag beispielIbk (.nichtAnmeldepflichtig false true) = none := by decide +kernel
example : ueberwachung beispielTag beispielIbk (.nichtAnmeldepflichtig true true) = some .stadtmagistrat := by decide +kernel
example : ueberwachung beispielTag { beispielIbk with mehrereBezirke := true } .verbot = none := by decide +kernel
example : ueberwachung beispielTag { beispielKitzbuehel with mehrereBezirke := true } (.nichtAnmeldepflichtig true false) = none := by
  decide +kernel
example : mussEinstellen beispielTag beispielOhneVerstoss = some false :=
  (einstellung_gruende _ (by decide +kernel) _).mpr ⟨rfl, rfl, rfl, rfl, rfl⟩
example : behoerde beispielTag ⟨false, true, true⟩ = some .landesregierung := bezirk_schlaegt_gemeinde _ (by decide +kernel) _ _

end AustrianLawLean.TirVAG.Vollzug
