import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VbgKBBG.Personal

/-!
# Vorarlberg KBBG §§ 17, 21, 22 und 23: Gruppen, Vertretung, Betreuungsjahr, Öffnungs-, Kern- und Randzeiten

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS (Gesetzesnummer 20001711), CC BY 4.0, Fassung vom 26. Dezember 2026. § 17 Dokumentnummer LVB40043020,
§ 21 LVB40043023, § 22 LVB40043024, § 23 LVB40043025, § 47 LVB40043049.

§ 17 Abs 1 lit a: „in Kleinkindgruppen und Kindergartengruppen abweichend von § 21 Abs. 2 lit. a und b an deren Stelle
Assistenzkräfte verwendet werden, sofern sie über eine einschlägige Berufserfahrung von zumindest einem Jahr verfügen und
jedenfalls eine Hospitier- oder Praxiszeit von vier Wochen in einer Kinderbildungs- und -betreuungseinrichtung absolviert
haben“.

§ 17 Abs 1 lit b: „in Schulkindgruppen abweichend von § 21 Abs. 2 lit. c an deren Stelle auch Assistenzkräfte verwendet werden,
sofern sie über eine einschlägige Berufserfahrung von zumindest einem Jahr verfügen, eine höhere oder mindestens dreijährige
mittlere Schule abgeschlossen haben oder eine abgeschlossene Berufsausbildung nachweisen“.

§ 17 Abs 2: „Eine länger als fünf Wochen dauernde Verwendung nach Abs. 1, ausgenommen die Verwendung an Randzeiten und die
Verwendung in Schulkindgruppen, ist der Landesregierung unter Glaubhaftmachung des Vorliegens der jeweiligen Voraussetzungen
unverzüglich schriftlich anzuzeigen.“

§ 21 Abs 3 Satz 1: „In jeder Gruppe können auch Kinder anderer Altersgruppen unterstützt und betreut werden (alterserweiterte
Gruppenführung), sofern diese das zweite Lebensjahr vollendet haben; dabei ist insbesondere der Grundsatz des § 3 Abs. 6 zu
beachten; die Besuchspflicht in Kindergartengruppen (§ 26 Abs. 1) bleibt davon unberührt.“

§ 21 Abs 4 Satz 1: „Eine alterserweitert geführte Gruppe nach Abs. 2 lit. a bis c gilt als Gruppe nach lit. a, wenn mehrheitlich
Kinder bis zum vollendeten dritten Lebensjahr, als solche nach lit. b, wenn mehrheitlich Kinder ab dem vollendeten dritten
Lebensjahr bis zum Schuleintritt, und als solche nach lit. c, wenn mehrheitlich schulpflichtige Kinder betreut werden; sind
Altersgruppen im selben Ausmaß vertreten, gibt die jüngere Altersgruppe den Ausschlag.“

§ 22 Abs 1: „Das Betreuungsjahr in der Kinderbildungs- und -betreuungseinrichtung beginnt jeweils am zweiten Montag im
September und dauert bis zum Beginn des nächsten Betreuungsjahres.“

§ 22 Abs 2 Satz 2: „Ferien dürfen jedenfalls nur während den Hauptferien oder schulfreien Tagen nach dem Pflichtschulzeitgesetz
festgelegt werden; die Erfüllung des Versorgungsauftrages nach § 6 Abs. 3 bis 5 ist sicherzustellen; Förderrichtlinien nach
§ 41 können weitere Einschränkungen als Fördervoraussetzung festlegen.“

§ 23 Abs 2 Satz 1: „Kindergartengruppen müssen jedenfalls täglich an allen Werktagen, ausgenommen an Samstagen, zumindest von
7.30 Uhr bis 12.30 Uhr geöffnet sein.“

§ 23 Abs 3 Satz 2: „Als Kernzeit dürfen nur Zeiten vormittags bis 12.30 Uhr festgelegt werden; dabei darf ein Ausmaß von 20
Stunden pro Woche nicht überschritten werden.“

§ 23 Abs 4: „Der Rechtsträger kann Zeiten am Anfang und am Ende der Tagesöffnungszeit als Randzeit festlegen; das tägliche
Ausmaß dieser Randzeiten darf insgesamt höchstens 5 % der Wochenöffnungszeit betragen. Zusätzlich kann auch die Mittagszeit als
Randzeit im Ausmaß von höchstens eineinhalb Stunden festgelegt werden.“

## Geltungsbeginn

Die organisatorischen und personellen Bestimmungen gelten erstmals für das Betreuungsjahr 2023/24 (§ 47 Abs 3); die
Funktionen mit `stichtag` geben davor `none`. §§ 17, 21 bis 23 sind seit 1. Jänner 2023 unverändert.

## Lesarten

* **Mehrheitlich** (§ 21 Abs 4): Eine Altersgruppe mit mehr als der Hälfte bestimmt die Art. Bei Gleichstand an der Spitze
  gibt die jüngere den Ausschlag („im selben Ausmaß“). Ist eine Gruppe nur relativ stärkste (etwa 4, 3 und 3), sagt der
  Wortlaut nichts Sicheres: `none`.
* **§ 17 Abs 1 lit b** reiht drei Anforderungen mit „, … oder“; ob die Erfahrung neben Schule oder Berufsausbildung stehen
  muss oder eine der drei genügt, ist offen (`vertretungZulaessig` gibt dann `offen`).
* **Schulkinder** sind die schulpflichtigen Kinder, **Kleine** die bis zum vollendeten dritten Lebensjahr, die übrigen sind
  Kindergartenkinder.
* **Fünf Wochen** (§ 17 Abs 2) sind 35 Kalendertage.
* **Randzeit** (§ 23 Abs 4): Das tägliche Ausmaß zu Anfang und Ende zusammen wird an 5 % der Wochenöffnungszeit gemessen.
* § 23 Abs 2 nennt nur das Öffnen „zumindest von 7.30 Uhr bis 12.30 Uhr“; bei Ferien oder zwingenden Gründen nennt der Text
  keine Pflicht (`none`).

## Rechtsprechung

Abgefragt am 26.12.2026: Norm ‚Kinderbildungs- und -betreuungsgesetz‘ (LVwG: zwei Treffer, beide zu Oberösterreich), Norm
‚Vbg KBBG‘ und Suchworte ‚Kinderbetreuungsgesetz UND Vorarlberg‘ (LVwG, VwGH, Justiz) sowie ‚Kinderbildungs- UND Vorarlberg‘:
keine Entscheidung zu diesem Gesetz.

## Nicht modelliert

* § 21 Abs 5: Gruppengrößen und Personaleinsatz setzt eine Verordnung der Landesregierung fest.
* § 17 Abs 1 lit c bis e (Vertretung in inklusiv geführten Gruppen).
* § 23 Abs 1 (Tagesöffnungszeiten festlegen und veröffentlichen; Mahlzeiten und Ruhezeiten).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17 Abs 1 lit a und b und Abs 2, 21 Abs 3 und 4, 22 Abs 1 und 2, 23 Abs 2 bis 4 Vbg KBBG: Assistenzkräfte als Vertretung, Anzeige nach fünf Wochen, Art der alterserweiterten Gruppe, zweiter Montag im September, Mindestöffnung, Kernzeit, Randzeiten | `vertretungZulaessig`, `gruppenart`, `betreuungsjahrBeginn`, `randzeitGrenzeEingehalten`

namespace AustrianLawLean.VbgKBBG.Gruppen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VbgKBBG.Personal (personalAb)

/-! ## § 17: befristete Vertretung durch Assistenzkräfte -/

/-- Tatsachen zur Assistenzkraft. -/
structure Assistenz where
  /-- Einschlägige Berufserfahrung in Monaten. -/
  erfahrungMonate : Nat
  /-- Hospitier- oder Praxiszeit in einer Einrichtung, in Wochen. -/
  praxisWochen : Nat
  /-- Höhere oder mindestens dreijährige mittlere Schule abgeschlossen. -/
  schule : Bool
  /-- Abgeschlossene Berufsausbildung. -/
  berufsausbildung : Bool
  /-- § 14 Abs 3: die allgemeinen Voraussetzungen jeder Assistenzkraft (18 Jahre, verlässlich, gesundheitlich und sonst
  geeignet; vor 18 nur mit berufsspezifischer Ausbildung). -/
  grundvoraussetzungen : Wertung

/-- § 17 Abs 1 lit a und b: Darf die Assistenzkraft an die Stelle der pädagogischen Fachkraft treten, solange keine
geeignete zur Verfügung steht? Die Voraussetzungen des § 14 Abs 3 für jede Assistenzkraft gelten dazu
(`grundvoraussetzungen`). `schulkindgruppe` unterscheidet lit b von lit a; inklusive Gruppen sind nicht erfasst. In lit b ist
der Bezug der Aufzählung offen: `ja` nur, wenn Erfahrung und Schule oder Berufsausbildung vorliegen, `nein` nur ohne alle
drei. -/
def vertretungZulaessig (schulkindgruppe fachkraftVerfuegbar : Bool) (a : Assistenz) : Wertung :=
  if fachkraftVerfuegbar then .nein else
  let erfahrung := decide (12 ≤ a.erfahrungMonate)
  let litText : Wertung :=
    if schulkindgruppe then
      if erfahrung && (a.schule || a.berufsausbildung) then .ja
      else if !erfahrung && !a.schule && !a.berufsausbildung then .nein
      else .offen
    else Wertung.ofBool (erfahrung && decide (4 ≤ a.praxisWochen))
  litText.und a.grundvoraussetzungen

/-- § 17 Abs 2: Ist die Verwendung schriftlich anzuzeigen? -/
def anzeigepflichtig (tage : Nat) (randzeit schulkindgruppe : Bool) : Bool :=
  decide (35 < tage) && !randzeit && !schulkindgruppe

/-! ## § 21 Abs 3 und 4: alterserweiterte Gruppen -/

/-- § 21 Abs 3: Ist die Altersvoraussetzung für ein Kind einer anderen Altersgruppe erfüllt (zweites Lebensjahr vollendet)?
Eine notwendige Voraussetzung, nicht die ganze Zulässigkeit. -/
def fremdaltrigAlterErfuellt (alter : Nat) : Bool := decide (2 ≤ alter)

/-- Die Art nach § 21 Abs 2 lit a bis c. -/
inductive Art where
  | kleinkind
  | kindergarten
  | schulkind
  deriving DecidableEq, Repr

/-- § 21 Abs 4 Satz 1: Art der alterserweiterten Gruppe aus der Zahl der Kinder bis drei, der Kinder ab drei bis zum
Schuleintritt und der schulpflichtigen Kinder. `none`: keine Kinder oder keine Mehrheit und kein Gleichstand an der Spitze. -/
def gruppenart (bisDrei kindergarten schule : Nat) : Option Art :=
  let n := bisDrei + kindergarten + schule
  if n = 0 then none
  else if n < 2 * bisDrei then some .kleinkind
  else if n < 2 * kindergarten then some .kindergarten
  else if n < 2 * schule then some .schulkind
  else if bisDrei = kindergarten ∧ schule ≤ bisDrei then some .kleinkind
  else if bisDrei = schule ∧ kindergarten ≤ bisDrei then some .kleinkind
  else if kindergarten = schule ∧ bisDrei ≤ kindergarten then some .kindergarten
  else none

/-! ## § 22: Betreuungsjahr und Ferien -/

/-- § 22 Abs 1: der zweite Montag im September des Jahres `jahr`. -/
def betreuungsjahrBeginn (jahr : Nat) : Datum :=
  let w := Datum.wochentag ⟨jahr, 9, 1⟩
  ⟨jahr, 9, 1 + (7 - w) % 7 + 7⟩

/-- § 22 Abs 2 Satz 2: Liegt der Tag so, dass Ferien festgelegt werden dürfen (Hauptferien oder schulfrei)? Notwendig, nicht
hinreichend: der Versorgungsauftrag und Förderrichtlinien können weiter einschränken. -/
def ferienLageErfuellt (hauptferien schulfrei : Bool) : Bool := hauptferien || schulfrei

/-! ## § 23: Öffnungs-, Kern- und Randzeiten (Zeiten in Minuten ab Mitternacht) -/

/-- § 23 Abs 2: Genügt die Öffnung einer Kindergartengruppe an einem Werktag außer Samstag? `ausgenommen`: Ferien,
Unbenützbarkeit, Katastrophe oder zwingender Grund (dann nennt der Text keine Pflicht: `none`). -/
def mindestoeffnungErfuellt (stichtag : Datum) (ausgenommen : Bool) (von_ bis : Nat) : Option Bool :=
  if Datum.lt stichtag personalAb then none else
  if ausgenommen then none else some (decide (von_ ≤ 450) && decide (750 ≤ bis))

/-- § 23 Abs 3 Satz 2: Kernzeit bis 12.30 Uhr und höchstens 20 Stunden je Woche. -/
def kernzeitGrenzeEingehalten (ende minutenJeWoche : Nat) : Bool :=
  decide (ende ≤ 750) && decide (minutenJeWoche ≤ 1200)

/-- § 23 Abs 4 Satz 1: Die Randzeiten am Anfang und Ende eines Tages zusammen höchstens 5 % der Wochenöffnungszeit. -/
def randzeitGrenzeEingehalten (randMinutenTaeglich wochenoeffnung : Nat) : Bool :=
  decide (20 * randMinutenTaeglich ≤ wochenoeffnung)

/-- § 23 Abs 4 Satz 2: die Mittagszeit als Randzeit höchstens eineinhalb Stunden. -/
def mittagsrandzeitGrenzeEingehalten (minuten : Nat) : Bool := decide (minuten ≤ 90)

/-! ## Beispiele und Sätze -/

/-- § 17 Abs 1: ein Jahr Erfahrung und vier Wochen Praxis (Kleinkind, Kindergarten); in Schulkindgruppen Schule oder
Berufsausbildung. -/
theorem vbg_kbbg_vertretung_beispiele :
    let a : Assistenz :=
      { erfahrungMonate := 12, praxisWochen := 4, schule := false, berufsausbildung := false, grundvoraussetzungen := .ja }
    vertretungZulaessig false false a = .ja ∧ vertretungZulaessig false false { a with erfahrungMonate := 11 } = .nein ∧
    vertretungZulaessig false false { a with praxisWochen := 3 } = .nein ∧ vertretungZulaessig false true a = .nein ∧
    vertretungZulaessig true false a = .offen ∧ vertretungZulaessig true false { a with schule := true } = .ja ∧
    vertretungZulaessig true false { a with berufsausbildung := true, praxisWochen := 0 } = .ja ∧
    vertretungZulaessig true false { a with erfahrungMonate := 0, schule := true } = .offen ∧
    vertretungZulaessig true false { a with erfahrungMonate := 0 } = .nein ∧
    vertretungZulaessig false false { a with grundvoraussetzungen := .nein } = .nein ∧
    vertretungZulaessig false false { a with grundvoraussetzungen := .offen } = .offen ∧
    vertretungZulaessig false false { a with erfahrungMonate := 11, grundvoraussetzungen := .offen } = .nein := by decide

/-- § 17 Abs 2: 35 Tage ohne, 36 mit Anzeige; Randzeit und Schulkindgruppe ausgenommen. -/
theorem vbg_kbbg_anzeige_grenze :
    anzeigepflichtig 35 false false = false ∧ anzeigepflichtig 36 false false = true ∧
    anzeigepflichtig 100 true false = false ∧ anzeigepflichtig 100 false true = false := by decide

/-- § 21 Abs 3. -/
theorem fremdaltrig_grenze : fremdaltrigAlterErfuellt 1 = false ∧ fremdaltrigAlterErfuellt 2 = true := by decide

/-- § 21 Abs 4: Mehrheit, Gleichstand (jüngere Gruppe) und bloß relative Mehrheit. -/
theorem gruppenart_beispiele :
    gruppenart 11 9 0 = some .kleinkind ∧ gruppenart 9 11 0 = some .kindergarten ∧ gruppenart 0 4 16 = some .schulkind ∧
    gruppenart 10 10 0 = some .kleinkind ∧ gruppenart 8 0 8 = some .kleinkind ∧ gruppenart 0 10 10 = some .kindergarten ∧
    gruppenart 5 5 5 = some .kleinkind ∧ gruppenart 4 3 3 = none ∧ gruppenart 0 0 0 = none := by decide

/-- § 21 Abs 4: Bei Gleichstand zwischen Kleinen und Kindergartenkindern gibt für jede Zahl die jüngere Gruppe den
Ausschlag. -/
theorem gleichstand_juengere (n : Nat) (hn : 0 < n) : gruppenart n n 0 = some .kleinkind := by
  unfold gruppenart
  have h0 : n ≠ 0 := by omega
  have h2 : ¬ n + n < 2 * n := by omega
  simp [h0, h2]

example : gruppenart 7 7 0 = some .kleinkind := gleichstand_juengere 7 (by decide)

/-- § 22 Abs 1: Die zweiten Montage im September 2023, 2026 und 2027. -/
theorem betreuungsjahr_beispiele :
    betreuungsjahrBeginn 2023 = ⟨2023, 9, 11⟩ ∧ betreuungsjahrBeginn 2026 = ⟨2026, 9, 14⟩ ∧
    betreuungsjahrBeginn 2027 = ⟨2027, 9, 13⟩ ∧ (betreuungsjahrBeginn 2025).wochentag = 0 := by decide

/-- § 47 Abs 3: Das Betreuungsjahr 2023/24 beginnt an dem Tag, ab dem die Personalbestimmungen gelten. -/
theorem personalAb_ist_beginn_2023 : betreuungsjahrBeginn 2023 = personalAb := by decide

/-- § 22 Abs 2 Satz 2. -/
theorem ferien_beispiele :
    ferienLageErfuellt false false = false ∧ ferienLageErfuellt true false = true ∧ ferienLageErfuellt false true = true := by
  decide

/-- § 23 Abs 2: 7.30 bis 12.30 genügt, eine Minute später öffnen oder früher schließen nicht. -/
theorem mindestoeffnung_grenze :
    mindestoeffnungErfuellt ⟨2027, 1, 1⟩ false 450 750 = some true ∧
    mindestoeffnungErfuellt ⟨2027, 1, 1⟩ false 451 750 = some false ∧
    mindestoeffnungErfuellt ⟨2027, 1, 1⟩ false 450 749 = some false ∧
    mindestoeffnungErfuellt ⟨2027, 1, 1⟩ true 600 600 = none ∧
    mindestoeffnungErfuellt ⟨2023, 9, 10⟩ false 450 750 = none := by decide

/-- § 23 Abs 3 und 4: Kernzeit und Randzeiten an ihren Grenzen; bei 50 Stunden Wochenöffnung sind 150 Minuten Randzeit
täglich die Grenze. -/
theorem zeiten_grenzen :
    kernzeitGrenzeEingehalten 750 1200 = true ∧ kernzeitGrenzeEingehalten 751 1200 = false ∧ kernzeitGrenzeEingehalten 750 1201 = false ∧
    randzeitGrenzeEingehalten 150 3000 = true ∧ randzeitGrenzeEingehalten 151 3000 = false ∧
    mittagsrandzeitGrenzeEingehalten 90 = true ∧ mittagsrandzeitGrenzeEingehalten 91 = false := by decide

end AustrianLawLean.VbgKBBG.Gruppen
