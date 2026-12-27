import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Veranstaltungsgesetz: Geltungsbereich, Auskunft, Bewilligung, Sicherheit, Behörden, Übergang (§§ 1, 3 bis 6, 10, 11, 15)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20000253; § 1 LVB40032982 (in Kraft seit 1. Jänner 2018), § 3
LVB40003474 (seit 17. Juli 2002), § 4 LVB40003470 (seit 25. Jänner 1989), § 5 LVB40032984 (seit 1. Jänner 2018), § 6 LVB40003476
und § 10 LVB40003480 (seit 1. Jänner 2014 bzw. 1. September 2007), § 11 LVB40032985 und § 15 LVB40032987 (seit 1. Jänner 2018);
abgerufen am 26. Dezember 2026. CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 1 Abs 2: „Eine Veranstaltung ist öffentlich, wenn sie an einem allgemein zugänglichen Ort stattfindet oder wenn auch Personen
Zutritt haben, die vom Veranstalter nicht persönlich eingeladen wurden. Veranstaltungen, denen eine Erwerbsabsicht des
Veranstalters zugrunde liegt, gelten jedenfalls als öffentlich.“

§ 4 Abs 3: „Einem Verlangen nach Abs. 1 oder 2 ist unverzüglich oder innerhalb der von der Behörde zu bestimmenden angemessenen
Frist nachzukommen.“

§ 5 Abs 4: „Die Bewilligung darf nur erteilt werden, wenn gewährleistet ist, dass erhebliche Gefährdungen im Sinne des § 2 Abs. 3
lit. a bis d und nachteilige Auswirkungen im Sinne des § 2 Abs. 3 lit. e und f vermieden werden.“

§ 6 Abs 2: „Die Sicherheitsleistung ist insoweit zu verwenden, als es zur Erfüllung von Auflagen gemäß Abs. 1 notwendig ist. Sie
ist zurückzustellen, wenn der Sicherstellungszweck nicht mehr gegeben ist.“

§ 10 Abs 1 Satz 2: „Die Überwachung aller anderen Veranstaltungen fällt in die Zuständigkeit der Gemeinde.“

§ 15 Abs 5: „Nach dem Lichtspielgesetz erteilte Bewilligungen für Lichtspielvorführungen, die im Umherziehen abgehalten werden,
gelten als entsprechende Bewilligungen nach diesem Gesetz.“

## Geltungsbeginn

Jede Funktion nimmt den Tag (`stichtag`) und gibt vor dem Inkrafttreten der modellierten Fassung `none`. Vor 2018 nahm § 1 Abs 3
auch die Veranstaltungen nach dem Lichtspielgesetz aus, und § 5 kannte weder die Anzeige bei fremder Bewilligung noch die
Lichtspielvorführungen; vor 2014 stand in § 6 „im Bewilligungsbescheid“ statt „der Bewilligung“.

## Rechtsprechung

Gesucht am 26. Dezember 2026 im RIS nach der Norm ‚VeranstaltungsG Vlbg‘ (VwGH 1 Treffer, LVwG 0). Der Treffer betrifft § 3 Abs 1
und § 14 Abs 1 lit b (modelliert in `VbgVAG.Pflichten`): »wäre - wie sich aus einer Zusammenschau des § 2 Abs. 3 und § 3 Abs. 1
legcit ergibt - die Beauftragung mit "notwendigen Maßnahmen" erforderlich gewesen.« (VwGH Ra 2016/02/0181,
ECLI:AT:VWGH:2017:RA2016020181.L01). Zu §§ 1, 4, 5, 6, 10, 11 und 15 kein Treffer.

## Annahmen und Lesarten

1. **§ 5 Abs 3 und 4:** Beides sind notwendige Bedingungen („dürfen nur“, „darf nur“); die Funktion sagt daher `nein`, wenn eine
   fehlt, und sonst `offen`: Weitere Voraussetzungen folgen nicht aus diesen Absätzen (*Lesart*: keine Zusage der Bewilligung).
2. **§ 6 Abs 2:** Die Verwendung ist der kleinere Betrag aus Sicherheit und Aufwand für die Auflagen (*Lesart*: „insoweit …
   notwendig“, ohne Nachforderung über die Sicherheit hinaus).
3. **§ 10 Abs 2:** Die Anordnung der besonderen Überwachung geht von der Gemeinde auf die Bezirkshauptmannschaft über, wenn andere
   als Gemeindewachkörper eingesetzt werden sollen.
4. **§ 4 Abs 3 und § 33 Abs 2 AVG:** Ob das Ende einer von der Behörde bestimmten Frist, das auf einen Samstag, Sonntag oder
   Feiertag fällt, auf den nächsten Werktag rückt, ist als offene Lesart geführt: bis zum bestimmten Tag `ja`, bis zum
   verschobenen Ende `offen`, danach `nein`.
5. **§ 1 Abs 2:** Ohne eines der drei Merkmale gilt die Veranstaltung als nicht öffentlich (*Lesart*: Gegenschluss aus den zwei
   Fällen des Satzes 1 und der Erwerbsabsicht).

## Befunde

* Von der Sicherheitsleistung nach § 6 wird nie mehr verwendet als die Sicherheit und als der Aufwand für die Auflagen zur
  Wiederherstellung (`verwendung_hoechstens_sicherheit`).

## Nicht modelliert

* § 1 Abs 1 und 4, § 5 Abs 6 Satz 2 und Abs 7 (Sachverständige, Anhörung der Gemeinde: Verfahren), § 10 Abs 3 bis 6 (in
  `VbgVAG.Pflichten` zum Teil), §§ 12, 13, 15 Abs 2 bis 4 und 16;
  § 5 Abs 5 und § 6 Abs 1 (Auflagen und verlangte Unterlagen: Ermessen), § 6 Abs 2 Satz 2 (Zurückstellung der Sicherheit).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3 bis 6, 10, 11, 15 Vorarlberger Veranstaltungsgesetz (Öffentlichkeit, Ausnahmen, Sicherheit, Überwachung) | `verwendung_hoechstens_sicherheit`, `vbg_bewilligung_nie_ja`

namespace AustrianLawLean.VbgVAG.Verfahren

open AustrianLawLean.Grundlagen
open Grundlagen.Wertung
open Wertung (ja nein offen)

/-- Inkrafttreten der modellierten Fassungen. -/
def fassung1 : Datum := { jahr := 2018, monat := 1, tag := 1 }

def fassung3 : Datum := { jahr := 2002, monat := 7, tag := 17 }

def fassung4 : Datum := { jahr := 1989, monat := 1, tag := 25 }

def fassung5 : Datum := { jahr := 2018, monat := 1, tag := 1 }

def fassung6 : Datum := { jahr := 2014, monat := 1, tag := 1 }

def fassung10 : Datum := { jahr := 2007, monat := 9, tag := 1 }

def fassung11 : Datum := { jahr := 2018, monat := 1, tag := 1 }

/-- § 1 Abs 2: Ist die Veranstaltung öffentlich? -/
def oeffentlich (stichtag : Datum) (allgemeinZugaenglicherOrt nichtEingeladeneHabenZutritt erwerbsabsicht : Bool) : Option Bool :=
  if Datum.le fassung1 stichtag then
    some (allgemeinZugaenglicherOrt || nichtEingeladeneHabenZutritt || erwerbsabsicht)
  else none

/-- Die Gebiete, die § 1 Abs 3 ausnimmt. -/
inductive Gebiet where
  /-- Religionsausübung anerkannter Kirchen und Religionsgesellschaften. -/
  | religion
  /-- Gesetzgebung Bundessache (Schule, Vereine und Versammlungen, Gewerbe, Verkehr, Glücksspiel). -/
  | bundessache
  /-- Spielapparategesetz. -/
  | spielapparate
  | sonstiges
  deriving DecidableEq, Repr

/-- § 1 Abs 3: Sind die Bestimmungen anzuwenden? -/
def anwendbar (stichtag : Datum) (g : Gebiet) : Option Bool :=
  if Datum.le fassung1 stichtag then some (g == .sonstiges) else none

/-- § 3 Abs 3: Wer hat die Befugnisse nach § 3 Abs 1 und 2? Bei mehreren Gemeinden die Bezirkshauptmannschaft. -/
inductive Behoerde where
  | gemeinde
  | bezirkshauptmannschaft
  /-- § 11 Abs 2: die Bezirkshauptmannschaft Bregenz. -/
  | bhBregenz
  deriving DecidableEq, Repr

/-- § 3 Abs 1 und 3 mit § 11 Abs 2: auf dem Hohen See des Bodensees die Bezirkshauptmannschaft Bregenz. -/
def anordnungsbehoerde (stichtag : Datum) (hoherSee mehrereGemeinden : Bool) : Option Behoerde :=
  if Datum.le fassung11 stichtag then
    some (if hoherSee then .bhBregenz else if mehrereGemeinden then .bezirkshauptmannschaft else .gemeinde)
  else none

/-- § 4: Wer ist zu welcher Auskunft verpflichtet? Abs 1: jeder, der an Vorbereitung, Ankündigung oder Durchführung einer
bewilligungsfreien Veranstaltung mitwirkt, soweit zur Wahrnehmung der Aufgaben nach § 3 notwendig und die Behörde es verlangt. -/
def auskunftspflicht (stichtag : Datum) (bewilligungsfrei mitwirkend verlangt : Bool) (notwendig : Wertung) : Option Wertung :=
  if Datum.le fassung4 stichtag then
    some (Wertung.und (Wertung.ofBool (bewilligungsfrei && mitwirkend && verlangt)) notwendig)
  else none

/-- § 4 Abs 2: Der Veranstalter hat auf Verlangen die Sicherheit der technischen Anlagen und Betriebsmittel nachzuweisen. Der Satz selbst
nennt ‚bewilligungsfrei‘ nicht; die Einschränkung folgt aus der Überschrift des 2. Abschnitts ‚Bewilligungsfreie Veranstaltungen‘ (§§ 3 und 4). -/
def nachweispflicht (stichtag : Datum) (bewilligungsfrei istVeranstalter verlangt : Bool) : Option Bool :=
  if Datum.le fassung4 stichtag then some (bewilligungsfrei && istVeranstalter && verlangt) else none

/-- § 4 Abs 3: War dem Verlangen rechtzeitig nachgekommen? `fristTag`: von der Behörde bestimmte Frist; `fristTag = none`:
unverzüglich, eine Wertung. Fällt der bestimmte Tag auf einen Samstag, Sonntag oder Feiertag, ist offen, ob die Frist nach § 33
Abs 2 AVG erst am nächsten Werktag endet (Lesart 4). Das Ergebnis `none` heißt: Tag vor der Fassung. -/
def nachgekommen (stichtag : Datum) (tag : Datum) (fristTag : Option Datum) (unverzueglich : Wertung) : Option Wertung :=
  if Datum.le fassung4 stichtag then
    some (match fristTag with
      | some f =>
        if Datum.le tag f then .ja else if Datum.le tag (Fristende.fristendeAvg33 f) then .offen else .nein
      | none => unverzueglich)
  else none

/-- § 5 Abs 3 und 4: Darf die Bewilligung erteilt werden? `zuverlaessig`: die Person rechtfertigt die Annahme gesetzmäßigen
Gebrauchs; `gefahrenVermieden`: die Vermeidung ist gewährleistet. Fehlt eine, ist sie zu versagen; sonst sagt das Gesetz hier
nicht mehr (`offen`). -/
def bewilligung (stichtag : Datum) (zuverlaessig gefahrenVermieden : Wertung) : Option Wertung :=
  if Datum.le fassung5 stichtag then
    some (match Wertung.und zuverlaessig gefahrenVermieden with
      | .nein => .nein
      | _ => .offen)
  else none

/-- § 5 Abs 8 Satz 1: Zuständig bei mehreren Sprengeln ist die Bezirkshauptmannschaft der ersten Veranstaltung. `sprengel`
sind die Sprengel in der Reihenfolge der Veranstaltungen. `none`: keine Angabe oder Tag vor der Fassung. -/
def zustaendigeBh (stichtag : Datum) (sprengel : List Nat) : Option Nat :=
  if Datum.le fassung5 stichtag then sprengel.head? else none

/-- § 6 Abs 1 und 2: die Verwendung der Sicherheitsleistung in Cent. `wiederherstellung`: der aus der Sicherheit zu deckende
Aufwand, der zur Erfüllung der Auflagen zur Wiederherstellung des bisherigen Zustandes notwendig ist; stellt der Veranstalter
selbst wieder her, ist er 0. -/
def verwendungCent (stichtag : Datum) (sicherheit wiederherstellung : Nat) : Option Nat :=
  if Datum.le fassung6 stichtag then some (min sicherheit wiederherstellung) else none

/-- § 10 Abs 1: Wer überwacht? Bewilligungspflichtige, gemeindeübergreifende Veranstaltungen und § 9 die
Bezirkshauptmannschaft, alles andere die Gemeinde. -/
def ueberwachung (stichtag : Datum) (hoherSee bewilligungspflichtig mehrereGemeinden hinsichtlichPara9 : Bool) : Option Behoerde :=
  if Datum.le fassung11 stichtag then
    some (if hoherSee then .bhBregenz else if bewilligungspflichtig || mehrereGemeinden || hinsichtlichPara9 then .bezirkshauptmannschaft else .gemeinde)
  else none

/-- § 10 Abs 2: Wer ordnet die besondere Überwachung an? `anordner` ist die an sich befugte Behörde; sollen andere als
Gemeindewachkörper eingesetzt werden, tritt an die Stelle der Gemeinde die Bezirkshauptmannschaft. -/
def besondereUeberwachung (stichtag : Datum) (anordner : Behoerde) (andereAlsGemeindewache : Bool) : Option Behoerde :=
  if Datum.le fassung10 stichtag then
    some (match anordner with
      | .gemeinde => if andereAlsGemeindewache then .bezirkshauptmannschaft else .gemeinde
      | .bezirkshauptmannschaft => .bezirkshauptmannschaft
      | .bhBregenz => .bhBregenz)
  else none

/-- § 11 Abs 1: eigener oder übertragener Wirkungsbereich der Gemeinde. -/
inductive Wirkungsbereich where
  | eigener
  | uebertragener
  | offen
  deriving DecidableEq, Repr

/-- § 11 Abs 1: `reichtNichtUeberEineGemeinde`: Art, Ort und Publikumsinteresse; `stellungnahme`: es geht um die Stellungnahme
nach § 5 Abs 7. -/
def wirkungsbereich (stichtag : Datum) (reichtNichtUeberEineGemeinde : Wertung) (stellungnahme : Bool) :
    Option Wirkungsbereich :=
  if Datum.le fassung11 stichtag then
    some (match Wertung.oder reichtNichtUeberEineGemeinde (Wertung.ofBool stellungnahme) with
      | .ja => .eigener
      | .nein => .uebertragener
      | .offen => .offen)
  else none

/-- § 15 Abs 1 und 5: Braucht es keine neue Bewilligung, weil ein altes Recht wirkt? `alteBerechtigung`: nach früheren
Vorschriften erworben (Abs 1); `alteLichtspielbewilligungImUmherziehen`: Abs 5. -/
def altesRecht (stichtag : Datum) (alteBerechtigung alteLichtspielbewilligungImUmherziehen : Bool) : Option Bool :=
  if Datum.le fassung1 stichtag then some (alteBerechtigung || alteLichtspielbewilligungImUmherziehen) else none

/-- § 6 Abs 2: Die Verwendung übersteigt nie die Sicherheit (ausgewiesen: folgt unmittelbar aus der Definition). -/
theorem verwendung_hoechstens_sicherheit (s : Datum) (hs : Datum.le fassung6 s = true) (sicherheit aufwand v : Nat)
    (h : verwendungCent s sicherheit aufwand = some v) : v ≤ sicherheit ∧ v ≤ aufwand := by
  simp [verwendungCent, hs] at h
  omega

/-- § 5 Abs 3 und 4 sagen nie Ja: Beide sind nur notwendige Bedingungen (ausgewiesen: folgt unmittelbar aus der Definition). -/
theorem vbg_bewilligung_nie_ja (s : Datum) (z g : Wertung) : bewilligung s z g ≠ some .ja := by
  unfold bewilligung
  split
  · split <;> simp
  · simp

/-- Stichtag der Beispiele. -/
def beispielTag : Datum := { jahr := 2027, monat := 7, tag := 10 }

example : oeffentlich beispielTag false false false = some false := by decide +kernel
example : oeffentlich beispielTag true false false = some true := by decide +kernel
example : oeffentlich beispielTag false true false = some true := by decide +kernel
example : oeffentlich beispielTag false false true = some true := by decide +kernel
example : oeffentlich ⟨2017, 12, 31⟩ true true true = none := by decide +kernel
example : anwendbar beispielTag .sonstiges = some true ∧ anwendbar beispielTag .bundessache = some false := by decide +kernel
example : anwendbar beispielTag .religion = some false ∧ anwendbar beispielTag .spielapparate = some false := by decide +kernel
example : anordnungsbehoerde beispielTag false false = some .gemeinde := by decide +kernel
example : anordnungsbehoerde beispielTag false true = some .bezirkshauptmannschaft := by decide +kernel
example : auskunftspflicht beispielTag true true true .ja = some .ja := by decide +kernel
example : auskunftspflicht beispielTag false true true .ja = some .nein := by decide +kernel
example : auskunftspflicht beispielTag true false true .ja = some .nein := by decide +kernel
example : auskunftspflicht beispielTag true true false .ja = some .nein := by decide +kernel
example : nachweispflicht beispielTag true true true = some true ∧ nachweispflicht beispielTag false true true = some false := by
  decide +kernel
example : nachgekommen beispielTag ⟨2027, 7, 20⟩ (some ⟨2027, 7, 20⟩) .offen = some .ja := by decide +kernel
example : nachgekommen beispielTag ⟨2027, 7, 21⟩ (some ⟨2027, 7, 20⟩) .offen = some .nein := by decide +kernel
example : nachgekommen beispielTag ⟨2027, 7, 21⟩ none .offen = some .offen := by decide +kernel
example : bewilligung beispielTag .nein .ja = some .nein ∧ bewilligung beispielTag .ja .nein = some .nein := by decide +kernel
example : bewilligung beispielTag .ja .ja = some .offen := by decide +kernel
/-- Der 24. Juli 2027 ist ein Samstag: Am Montag ist offen, ob die Frist noch lief; am Dienstag nicht mehr. -/
example : nachgekommen beispielTag ⟨2027, 7, 24⟩ (some ⟨2027, 7, 24⟩) .offen = some .ja := by decide +kernel
example : nachgekommen beispielTag ⟨2027, 7, 26⟩ (some ⟨2027, 7, 24⟩) .offen = some .offen := by decide +kernel
example : nachgekommen beispielTag ⟨2027, 7, 27⟩ (some ⟨2027, 7, 24⟩) .offen = some .nein := by decide +kernel
example : ueberwachung beispielTag true false false false = some .bhBregenz := by decide +kernel
example : anordnungsbehoerde beispielTag true false = some .bhBregenz := by decide +kernel
example : zustaendigeBh beispielTag [3, 1, 2] = some 3 := by decide +kernel
example : zustaendigeBh beispielTag [] = none := by decide +kernel
example : verwendungCent beispielTag 100000 40000 = some 40000 := by decide +kernel
example : verwendungCent beispielTag 100000 140000 = some 100000 := by decide +kernel
example : verwendungCent ⟨2013, 12, 31⟩ 100000 40000 = none := by decide +kernel
example : ueberwachung beispielTag false false false false = some .gemeinde := by decide +kernel
example : ueberwachung beispielTag false true false false = some .bezirkshauptmannschaft := by decide +kernel
example : ueberwachung beispielTag false false true false = some .bezirkshauptmannschaft := by decide +kernel
example : ueberwachung beispielTag false false false true = some .bezirkshauptmannschaft := by decide +kernel
example : besondereUeberwachung beispielTag .gemeinde true = some .bezirkshauptmannschaft := by decide +kernel
example : besondereUeberwachung beispielTag .gemeinde false = some .gemeinde := by decide +kernel
example : besondereUeberwachung beispielTag .bezirkshauptmannschaft false = some .bezirkshauptmannschaft := by decide +kernel
example : wirkungsbereich beispielTag .ja false = some .eigener := by decide +kernel
example : wirkungsbereich beispielTag .nein true = some .eigener := by decide +kernel
example : wirkungsbereich beispielTag .nein false = some .uebertragener := by decide +kernel
example : wirkungsbereich beispielTag .offen false = some .offen := by decide +kernel
example : altesRecht beispielTag false true = some true ∧ altesRecht beispielTag false false = some false := by decide +kernel
example : altesRecht beispielTag true false = some true := by decide +kernel
example : (40000 : Nat) ≤ 100000 ∧ (40000 : Nat) ≤ 40000 :=
  verwendung_hoechstens_sicherheit beispielTag (by decide +kernel) 100000 40000 40000 (by decide +kernel)
example : bewilligung beispielTag .ja .ja ≠ some .ja := vbg_bewilligung_nie_ja _ _ _

end AustrianLawLean.VbgVAG.Verfahren
