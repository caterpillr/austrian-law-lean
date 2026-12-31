import AustrianLawLean.OoeGO.Zustaendigkeit
import AustrianLawLean.OoeGO.Name
import AustrianLawLean.OoeGO.Haushalt
import AustrianLawLean.Grundlagen.Fristende

/-!
# Oö. Gemeindeordnung 1990 ab 1. Jänner 2027: Zuständigkeiten, Ehrungen, Strafe, Veranlagung, Haushalt

Keine Rechtsauskunft. Siehe README.

Oö. Gemeinderechts-Novelle 2026, LGBl. Nr. 121/2026, kundgemacht am 31. Dezember 2026, Art I. Nach Art VI Abs 1 tritt das
Landesgesetz mit Ablauf des Tages seiner Kundmachung in Kraft, also am 1. Jänner 2027. Jede Funktion bekommt den maßgeblichen Tag und
rechnet davor die alte, danach die neue Fassung. Die alte Fassung steht in `OoeGO.Zustaendigkeit`, `OoeGO.Name` und `OoeGO.Haushalt`;
die dortigen Funktionen zu geänderten Wertgrenzen geben ab 1. Jänner 2027 `none`, ihre Hilfsfunktionen ohne Stichtag gelten für die Fassung bis 31. Dezember 2026. Die neue Fassung ist im RIS noch nicht
konsolidiert; ihr Wortlaut steht hier *kursiv* nach dem Landesgesetzblatt. Die Gemeindeordnung gilt nicht für Linz, Wels und Steyr.

Fassung bis 31. Dezember 2026 (RIS, Gesetzesnummer 10000288): § 16 (`LOO40019322`), § 41 (`LOO40001931`), § 56 (`LOO40027107`),
§ 58 (`LOO40019984`), § 76 (`LOO40025959`), § 84 (`LOO40020339`), § 92 (`LOO40025960`). Ferner § 1 VStG (`NOR40147705`). CC BY 4.0.

Neuer Wortlaut (LGBl. Nr. 121/2026, Art I):
* **§ 56 Abs 2 (Z 38 bis 40):** In Z 2 wird *100.000* durch *200.000* ersetzt, in Z 3 *500* durch *1.000* und *2.000* durch *4.000*, in
  Z 7 und 8 *5.000* durch *10.000* und *50.000* durch *100.000*. Z 13: *die Einbringung von Mahnklagen für Beträge über 5.000 Euro
  sowie die diesbezügliche Beauftragung der Rechtsvertretung.*
* **§ 58 Abs 2 (Z 44 bis 46):** In Z 7 wird *2.000* durch *4.000* ersetzt. Z 10: *die Einbringung von Mahnklagen für Beträge bis
  einschließlich 5.000 Euro sowie der Einspruch gegen Mahnklagen;* Z 11: *die Beauftragung der Rechtsvertretung für a) die Einbringung
  von Mahnklagen gemäß Z 10, b) Verfahren, in denen die Gemeinde beklagte Partei ist und c) Revisionen gemäß Art. 133 Abs. 1 B-VG,
  sofern die Bürgermeisterin bzw. der Bürgermeister belangte Behörde gemäß Art. 133 Abs. 6 Z 2 B-VG ist.*
* **§ 16 Abs 1 (Z 5):** *Drei-Viertel-Mehrheit* wird durch *einer Mehrheit von zwei Dritteln* ersetzt. Abs 4 neu: die Aberkennung
  bedarf weiter *einer Mehrheit von drei Vierteln*; *Damit verbundene Ehrenzeichen sind von der ausgezeichneten Person
  zurückzustellen.* *Eine Verpflichtung zur Rückgabe des Ehrenzeichens durch die Erben ist damit nicht verbunden.*
* **§ 41 Abs 1 zweiter Satz (Z 25):** *Solche Übertretungen sind von der Bürgermeisterin bzw. vom Bürgermeister im übertragenen
  Wirkungsbereich mit Geldstrafe bis 1.000 Euro zu bestrafen.*
* **§ 78 Z 4 (Z 62):** *die Mittelverwendungen aus Verfügungsmitteln und Repräsentationsausgaben, sofern sie im
  (Nachtrags)Voranschlag des vorangegangenen Haushaltsjahres festgesetzt wurden, im Ausmaß eines Zwölftels des Vorjahres pro Monat zu
  tätigen.*
* **§ 84 Abs 6 zweiter Satz (Z 64):** Die Genehmigungspflicht gilt nicht für *täglich fälligen Sicht- und Spareinlagen, die auf Euro
  lauten*, *EURIBOR-gebundenen Termineinlagen* sowie *Veranlagungen mit hundertprozentiger Kapitalgarantie* *bei einem befugten
  Kreditinstitut im Sinn der Richtlinie 2013/36/EU […] oder einer öffentlichen Körperschaft mit Sitz in einem Mitgliedstaat des
  Europäischen Wirtschaftsraums*.
* **§ 76 Abs 3 (Z 59, Voranschlag) und § 92 Abs 9 (Z 66, Rechnungsabschluss):** *Vor der Vorlage an den Gemeinderat … ist für
  zumindest eine Woche die öffentliche Einsicht in den Entwurf … während der Amtsstunden zu ermöglichen*; *es jedermann, der ein
  berechtigtes Interesse glaubhaft machen kann, freisteht, gegen den Entwurf innerhalb der Einsichtsfrist schriftliche Einwendungen
  beim Gemeindeamt einzubringen.*
* **Art VI Abs 3:** *Kundmachungen, Bekanntmachungen, Veröffentlichungen bzw. Auflagen zur öffentlichen Einsicht, die vor Inkrafttreten
  dieses Landesgesetzes begonnen wurden, sind nach den bisher geltenden Rechtsvorschriften zu beenden.*

## Rechtsprechung

Zum Wortlaut ab 2027 gibt es keine Entscheidung (er gilt noch nicht). Zur alten Fassung (Abfrage am 31. Dezember 2026, ‚GdO OÖ 1990‘):
* VwGH 26. 1. 1996, 95/17/0206: Vertretungshandlungen des Bürgermeisters nach § 58 Abs 1 sind nach außen wirksam, auch wenn ein im
  Innenverhältnis nötiger Gemeinderatsbeschluss fehlt. `vergabe`, `mahnklage` und `rechtsvertretung` nennen nur, welches Organ intern
  zuständig ist, nicht ob eine Erklärung nach außen wirkt.
* VwGH 19. 12. 2017, Ra 2017/16/0151: § 56 Abs 2 Z 11 regelt, welches Organ Revision erhebt, wenn die Gemeinde selbst
  Revisionswerberin ist, nicht wer belangte Behörde ist. § 58 Abs 2 Z 11 lit c neu betrifft den anderen Fall (Bürgermeister als
  belangte Behörde).

## Geltungsbeginn

1. Jänner 2027 (Art VI Abs 1). Maßgeblich ist der Tag der Entscheidung (Zuständigkeit, Beschluss), der Tag der Tat (Strafe), der
Beginn der Auflage (Art VI Abs 3) oder der Tag der Verwendung der Mittel. Art I Z 9 (§ 18b) gilt erst nach den Wahlen 2027.

## Befunde

* **Bei Vergaben wandert nichts nach oben (`vergabe_nie_hoeher`):** Was bis Ende 2026 beim Bürgermeister oder Vorstand lag, fällt nicht
  an den Gemeinderat (für Förderungen, Abschreibungen und Mahnklagen zeigt das Modul nur Beispiele).
* **Ehrungen werden leichter, die Aberkennung nicht (`verleihung_leichter`):** Die Verleihung braucht zwei Drittel, die Aberkennung
  weiter drei Viertel.
* **Kein Arrest mehr als Strafe für die Übertretung ortspolizeilicher Verordnungen:** Der neue Satz nennt nur die Geldstrafe (die
  Ersatzfreiheitsstrafe nach § 16 VStG bleibt außer Betracht). Für eine Tat vor
  2027, über die ab 2027 entschieden wird, ist offen, welches Recht in seiner Gesamtauswirkung günstiger ist, sobald Arrest in
  Betracht käme.

## Nicht modelliert

* §§ 5 Abs 1, 13 Abs 2, 16 Abs 7 und 8, 18b, 23 Abs 1 Z 4, 34 Abs 9, 44, 56 Abs 2 Z 4, § 58 Abs 2 Z 4a (Hausordnung), § 69 Abs 3 Z 3, § 73 und § 73b (Verzeichnisse, Begriffe), § 75 Abs 6
  (entfallen), § 76 (außer den Einwendungen nach Abs 3: Vorlage, Kundmachung, geheime Abstimmung), § 93 Abs 4, § 101 Abs 2 (Aufhebung nun auch teilweise), § 112.
* §§ 76 Abs 3 und 92 Abs 9: ob die Einsicht mindestens eine Woche offen war, und die Behandlung der Einwendungen im Gemeinderat.
* § 41: die Ersatzfreiheitsstrafe (§ 16 VStG) und die Verjährung.
* § 78 Z 4: ob nicht verbrauchte Zwölftel in einen späteren Monat mitgenommen werden dürfen.
* Die Änderung der Stadtstatute (Art III bis V).
-/

-- Modultabelle: §§ 16, 41, 56, 58, 78, 84, 92 Oö. GemO (ab 1. Jänner 2027) | `vergabe_nie_hoeher`, `verleihung_leichter`

namespace AustrianLawLean.OoeGO.Novelle2027

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.OoeGO.Zustaendigkeit (Organ)

/-- Art VI Abs 1: erster Tag der neuen Fassung. -/
def beginn : Datum := ⟨2027, 1, 1⟩

/-- Gilt am `stichtag` die neue Fassung? -/
def neu (stichtag : Datum) : Bool := Datum.le beginn stichtag

/-! ## §§ 56 und 58: Wertgrenzen -/

/-- § 58 Abs 2 Z 7 neu: 0,05 % der Einzahlungen, jedenfalls bis 4 000 Euro (Beträge in Cent). -/
def buergermeisterVergibt (einzahlungen betrag : Nat) : Bool :=
  decide (betrag * 2000 ≤ einzahlungen ∨ betrag ≤ 400000)

/-- § 56 Abs 2 Z 2 neu: höchstens 1 % der Einzahlungen und höchstens 200 000 Euro. -/
def imVorstandsRahmen (einzahlungen betrag : Nat) : Bool :=
  decide (betrag * 100 ≤ einzahlungen ∧ betrag ≤ 20000000)

/-- Wer veräußert oder vergibt am `stichtag`? Sonst wie `Zustaendigkeit.vergabe`. -/
def vergabe (einzahlungen betrag : Nat) (uebertragen : Bool) (laufend : Wertung) (stichtag : Datum) : Option Organ :=
  if !neu stichtag then Zustaendigkeit.vergabe einzahlungen betrag uebertragen laufend stichtag
  else if uebertragen || (laufend != .nein && !buergermeisterVergibt einzahlungen betrag) then none
  else some (if buergermeisterVergibt einzahlungen betrag then .buergermeister
    else if imVorstandsRahmen einzahlungen betrag then .vorstand else .gemeinderat)

/-- § 56 Abs 2 Z 3 neu: Förderung im Einzelfall; 0,05 %, jedenfalls bis 1 000 Euro, höchstens bis 4 000 Euro. -/
def foerderung (einzahlungen betrag : Nat) (stichtag : Datum) : Option Organ :=
  if !neu stichtag then Zustaendigkeit.foerderung einzahlungen betrag stichtag
  else some (if (betrag * 2000 ≤ einzahlungen ∨ betrag ≤ 100000) ∧ betrag ≤ 400000 then .vorstand else .gemeinderat)

/-- § 56 Abs 2 Z 7 und 8 neu: Abschreibung; 0,5 %, jedenfalls bis 10 000 Euro, höchstens bis 100 000 Euro. -/
def abschreibung (einzahlungen betrag : Nat) (stichtag : Datum) : Option Organ :=
  if !neu stichtag then Zustaendigkeit.abschreibung einzahlungen betrag stichtag
  else some (if (betrag * 200 ≤ einzahlungen ∨ betrag ≤ 1000000) ∧ betrag ≤ 10000000 then .vorstand else .gemeinderat)

/-- § 58 Abs 2 Z 10 und § 56 Abs 2 Z 13 neu: Mahnklage bis einschließlich 5 000 Euro beim Bürgermeister. -/
def mahnklage (betrag : Nat) (stichtag : Datum) : Option Organ :=
  if !neu stichtag then Zustaendigkeit.mahnklage betrag stichtag
  else some (if betrag ≤ 500000 then .buergermeister else .vorstand)

/-- Wofür eine Rechtsvertretung beauftragt wird. -/
inductive Vertretungssache where
  /-- Einbringung einer Mahnklage über `betrag` Cent. -/
  | mahnklage (betrag : Nat)
  | gemeindeBeklagt
  /-- Revision, wobei die Bürgermeisterin oder der Bürgermeister belangte Behörde war. -/
  | revisionBuergermeisterBelangt
  | sonstige
  deriving DecidableEq, Repr

/-- § 56 Abs 2 Z 13 und § 58 Abs 2 Z 11 neu: Wer beauftragt die Rechtsvertretung? Vor 2027 und in anderen Sachen sagen die
beiden Ziffern nichts (`none`). Eine Mahnklage über mehr als 5 000 Euro beauftragt der Vorstand. -/
def rechtsvertretung : Vertretungssache → Datum → Option Organ := fun sache stichtag =>
  if !neu stichtag then none else
  match sache with
  | .mahnklage b => some (if b ≤ 500000 then .buergermeister else .vorstand)
  | .gemeindeBeklagt => some .buergermeister
  | .revisionBuergermeisterBelangt => some .buergermeister
  | .sonstige => none

/-- § 58 Abs 2 Z 11 letzter Satz: Über eine Beauftragung durch den Bürgermeister nach Z 11 ist dem Gemeinderat in der nächsten
Sitzung zu berichten. Wo nicht der Bürgermeister beauftragt, sagt der Text nichts (`none`); ebenso vor 2027. -/
def berichtspflicht (sache : Vertretungssache) (stichtag : Datum) : Option Bool :=
  (rechtsvertretung sache stichtag).bind (fun o => if o == .buergermeister then some true else none)

/-- § 58 Abs 2 Z 10 neu: Der Einspruch gegen eine Mahnklage (ohne Betragsgrenze) liegt beim Bürgermeister. Vor 2027 nennt die
Ziffer ihn nicht (`none`). -/
def einspruchGegenMahnklage (stichtag : Datum) : Option Organ :=
  if !neu stichtag then none else some .buergermeister

example : einspruchGegenMahnklage ⟨2027, 1, 1⟩ = some .buergermeister ∧ einspruchGegenMahnklage ⟨2026, 12, 31⟩ = none := by decide

/-! ## § 16: Ehrungen -/

/-- Verleihung oder Aberkennung einer Ehrung nach § 16 Abs 1 und 4. -/
inductive Ehrungsakt where
  | verleihung | aberkennung
  deriving DecidableEq, Repr

/-- § 16 Abs 1 und 4: Ergebnis der Abstimmung am `stichtag`. Nicht für die Ehrungen nach Abs 6. -/
def ehrungsbeschluss (akt : Ehrungsakt) (stichtag : Datum) (ja anwesend : Nat) : Option Wertung :=
  if !neu stichtag then Name.ehrungsbeschluss stichtag ja anwesend
  else some (match akt with
    | .verleihung => Name.zweiDrittel ja anwesend
    | .aberkennung => Name.dreiViertel ja anwesend)

/-- Folge nach § 16 Abs 4. -/
inductive Aberkennung where
  | muss | kann | nichtVorgesehen | offen
  deriving DecidableEq, Repr

/-- § 16 Abs 4 Satz 1 und 2 (vor und nach der Novelle gleich): Zu Lebzeiten ist abzuerkennen, wenn Tatsachen bekannt werden, die
der Verleihung entgegengestanden wären, oder die geehrte Person sich nachträglich so verhält, dass es einer Verleihung
entgegenstünde. Nach dem Ableben kann wegen bekannt gewordener Tatsachen aberkannt werden. -/
def aberkennungsfolge (lebt : Bool) (tatsachen verhalten : Wertung) : Aberkennung :=
  if lebt then
    match tatsachen.oder verhalten with
    | .ja => .muss
    | .nein => .nichtVorgesehen
    | .offen => .offen
  else
    match tatsachen with
    | .ja => .kann
    | .nein => .nichtVorgesehen
    | .offen => .offen

/-- § 16 Abs 4 neu: Ist das Ehrenzeichen nach der Aberkennung zurückzustellen? Zu Lebzeiten von der ausgezeichneten Person ja, von
den Erben nein. Vor 2027 sagt Abs 4 dazu nichts (`none`). -/
def rueckgabepflicht (lebt : Bool) (stichtag : Datum) : Option Bool :=
  if !neu stichtag then none else some lebt

/-! ## § 41: Strafe für die Übertretung ortspolizeilicher Verordnungen -/

/-- Höchststrafe: Geld in Euro (`none`: offen), ob Arrest bis zwei Wochen in Betracht kommt. -/
structure Strafrahmen where
  geldEuro : Option Nat
  arrest : Wertung
  deriving DecidableEq, Repr

/-- § 41 Abs 1 Satz 2 mit § 1 Abs 2 VStG („Die Strafe richtet sich nach dem zur Zeit der Tat geltenden Recht, es sei denn, dass das
zur Zeit der Entscheidung geltende Recht in seiner Gesamtauswirkung für den Täter günstiger wäre.“). `erklaert`: Die Verordnung
erklärt ihre Nichtbefolgung als Verwaltungsübertretung; `geldReichtNicht`: mit einer Geldstrafe kann nicht das Auslangen gefunden
werden (nur die alte Fassung). Vor dem 1. Jänner 2002 (nicht modellierte Fassung) und bei einer Entscheidung vor der Tat: `none`. -/
def strafrahmen (erklaert : Bool) (tat entscheidung : Datum) (geldReichtNicht : Wertung) : Option Strafrahmen :=
  if !erklaert || !Datum.le ⟨2002, 1, 1⟩ tat || Datum.lt entscheidung tat then none
  else if neu tat then some ⟨some 1000, .nein⟩
  else if !neu entscheidung then some ⟨some 220, geldReichtNicht⟩
  else if geldReichtNicht = .nein then some ⟨some 220, .nein⟩
  else some ⟨none, .offen⟩

/-! ## § 84 Abs 6: Veranlagungen -/

/-- Art der Veranlagung. -/
inductive Anlageform where
  /-- Täglich fällige Sicht- oder Spareinlage in Euro. -/
  | taeglichFaelligEuro
  /-- EURIBOR-gebundene Termineinlage. -/
  | euriborTermin
  /-- Veranlagung mit hundertprozentiger Kapitalgarantie. -/
  | kapitalgarantie
  | sonstige
  deriving DecidableEq, Repr

/-- § 84 Abs 6: Bedarf die Veranlagung der aufsichtsbehördlichen Genehmigung? `kreditinstitut`: befugtes Kreditinstitut im Sinn der
jeweils genannten Richtlinie; `koerperschaftEwr`: öffentliche Körperschaft mit Sitz in einem EWR-Staat (nur neu);
`verordnung`: eine Verordnung nach Abs 7 nimmt sie aus. Vor 2020 nicht modelliert. -/
def veranlagungGenehmigung (form : Anlageform) (kreditinstitut koerperschaftEwr verordnung : Wertung) (stichtag : Datum) :
    Option Wertung :=
  if !Datum.le ⟨2020, 1, 1⟩ stichtag then none else
  let ausgenommen :=
    if neu stichtag then (Wertung.ofBool (form != .sonstige)).und (kreditinstitut.oder koerperschaftEwr)
    else (Wertung.ofBool (form == .taeglichFaelligEuro || form == .euriborTermin)).und kreditinstitut
  some (ausgenommen.oder verordnung).nicht

/-! ## §§ 78 und 92: Voranschlagsprovisorium und Auflage -/

/-- § 78 Z 4 neu: Verfügungsmittel oder Repräsentationsausgaben im Provisorium. `monatsbetrag` sind die in einem Monat verwendeten
Cent, `vorjahr` die im (Nachtrags)Voranschlag des Vorjahres festgesetzten (`none`: nicht festgesetzt). `aufgehoben`: der
beschlossene Voranschlag wurde nach § 101 Abs 2 aufgehoben (Einleitungssatz des § 78). Ein `ja` heißt: Z 4 deckt den
Betrag. Vor 2027 gibt es Z 4 nicht (`none`; ob Z 1 eine solche Ausgabe trägt, ist nicht geprüft). -/
def provisoriumZ4 (beschlossen aufgehoben : Bool) (vorjahr : Option Nat) (monatsbetrag : Nat) (stichtag : Datum) : Option Bool :=
  if !neu stichtag || (beschlossen && !aufgehoben) then none else
  some (match vorjahr with
    | none => false
    | some v => decide (monatsbetrag * 12 ≤ v))

/-- § 92 Abs 9: Reicht die Auflage des Entwurfs des Rechnungsabschlusses von `tage` Tagen? Bis Ende 2026 zwei Wochen, seit 2027
zumindest eine; Einwendungen gegen den Entwurf sind nur innerhalb der Einsichtsfrist möglich. Maßgeblich ist der Beginn der Auflage
(Art VI Abs 3). Vor dem 1. Juli 2025 (ältere Fassungen nicht gelesen): `none`. -/
def auflageRechnungsabschluss (beginnAuflage : Datum) (tage : Nat) : Option Bool :=
  if !Datum.le ⟨2025, 7, 1⟩ beginnAuflage then none
  else some (decide ((if neu beginnAuflage then 7 else 14) ≤ tage))

/-- § 76 Abs 3 und § 92 Abs 9 ab 2027: Sind schriftliche Einwendungen gegen den Entwurf des Voranschlags oder des
Rechnungsabschlusses rechtzeitig und zulässig? `beginnEinsicht` und `endeEinsicht`: die kundgemachte Einsichtsfrist; `eingelangt`: Tag
des Einlangens beim Gemeindeamt; `postAufgabe`: Tag der Übergabe an die Post. Ob die Aufgabe zur Post genügt und ob ein Ende an einem
freien Tag auf den nächsten Werktag rückt, ist nicht geregelt (Lesart: dann offen). Auflagen, die vor 2027 begonnen haben, laufen nach
altem Recht (Art VI Abs 3): `none`. -/
def einwendungGegenEntwurf (beginnEinsicht endeEinsicht eingelangt : Datum) (postAufgabe : Option Datum)
    (berechtigtesInteresse : Wertung) (schriftlich : Bool) : Option Wertung :=
  if !neu beginnEinsicht then none
  else if !schriftlich then some .nein
  else
    let zeit : Wertung :=
      if Datum.lt eingelangt beginnEinsicht then .offen
      else match Fristende.rechtzeitigMitOderOhneVerschiebung endeEinsicht eingelangt with
        | .nein => if postAufgabe.any (fun a => Datum.le a endeEinsicht) then .offen else .nein
        | w => w
    some (Wertung.und berechtigtesInteresse zeit)

/-! ## Sätze und Beispiele -/

/-- Einsicht von Montag, 8. bis Montag, 15. Februar 2027: am letzten Tag rechtzeitig, am 16. nicht; war der Brief rechtzeitig bei
der Post, ist es offen. Mündlich und ohne berechtigtes Interesse nein. -/
theorem einwendung_innerhalb_der_einsicht :
    einwendungGegenEntwurf ⟨2027, 2, 8⟩ ⟨2027, 2, 15⟩ ⟨2027, 2, 15⟩ none .ja true = some .ja ∧
    einwendungGegenEntwurf ⟨2027, 2, 8⟩ ⟨2027, 2, 15⟩ ⟨2027, 2, 16⟩ none .ja true = some .nein ∧
    einwendungGegenEntwurf ⟨2027, 2, 8⟩ ⟨2027, 2, 15⟩ ⟨2027, 2, 16⟩ (some ⟨2027, 2, 15⟩) .ja true = some .offen ∧
    einwendungGegenEntwurf ⟨2027, 2, 8⟩ ⟨2027, 2, 15⟩ ⟨2027, 2, 16⟩ (some ⟨2027, 2, 16⟩) .ja true = some .nein ∧
    einwendungGegenEntwurf ⟨2027, 2, 8⟩ ⟨2027, 2, 15⟩ ⟨2027, 2, 8⟩ none .ja true = some .ja ∧
    einwendungGegenEntwurf ⟨2027, 2, 8⟩ ⟨2027, 2, 15⟩ ⟨2027, 2, 7⟩ none .ja true = some .offen ∧
    einwendungGegenEntwurf ⟨2027, 2, 8⟩ ⟨2027, 2, 15⟩ ⟨2027, 2, 10⟩ none .ja false = some .nein ∧
    einwendungGegenEntwurf ⟨2027, 2, 8⟩ ⟨2027, 2, 15⟩ ⟨2027, 2, 10⟩ none .nein true = some .nein ∧
    einwendungGegenEntwurf ⟨2027, 2, 8⟩ ⟨2027, 2, 15⟩ ⟨2027, 2, 10⟩ none .offen true = some .offen ∧
    einwendungGegenEntwurf ⟨2026, 12, 31⟩ ⟨2027, 1, 15⟩ ⟨2027, 1, 10⟩ none .ja true = none := by decide +kernel

/-- Was bis Ende 2026 der Bürgermeister vergeben durfte, deckt auch die neue Grenze. -/
theorem buergermeister_grenze_waechst (v b : Nat) (h : Zustaendigkeit.buergermeisterVergibt v b = true) :
    buergermeisterVergibt v b = true := by
  unfold Zustaendigkeit.buergermeisterVergibt at h
  unfold buergermeisterVergibt
  simp only [decide_eq_true_eq] at h ⊢
  omega

/-- Keine Vergabe, die nach den alten Grenzen beim Bürgermeister oder Vorstand lag, fällt nach den neuen an den Gemeinderat. -/
theorem vergabe_nie_hoeher (v b : Nat)
    (h : Zustaendigkeit.buergermeisterVergibt v b = true ∨ Zustaendigkeit.imVorstandsRahmen v b = true) :
    buergermeisterVergibt v b = true ∨ imVorstandsRahmen v b = true := by
  unfold Zustaendigkeit.buergermeisterVergibt Zustaendigkeit.imVorstandsRahmen at h
  unfold buergermeisterVergibt imVorstandsRahmen
  simp only [decide_eq_true_eq] at h ⊢
  omega

/-- Ab Einzahlungen von 400 Millionen Euro bleibt dem Vorstand kein Vergabebetrag: Alles bis 200 000 Euro vergibt schon der
Bürgermeister. -/
theorem vorstand_ohne_vergabe (v b : Nat) (h : 40000000000 ≤ v) (hb : imVorstandsRahmen v b = true) :
    buergermeisterVergibt v b = true := by
  unfold imVorstandsRahmen at hb
  unfold buergermeisterVergibt
  simp only [decide_eq_true_eq] at hb ⊢
  omega

/-- Beide Seiten der neuen Grenzen (Einzahlungen 1 000 000 Euro): 4 000 Euro Bürgermeister, ein Cent mehr Vorstand, 10 000 Euro
Vorstand, ein Cent mehr Gemeinderat. Am 31. Dezember 2026 gelten die alten Grenzen. -/
example :
    vergabe 100000000 400000 false .nein ⟨2027, 1, 1⟩ = some .buergermeister ∧
    vergabe 100000000 400001 false .nein ⟨2027, 1, 1⟩ = some .vorstand ∧
    vergabe 100000000 1000000 false .nein ⟨2027, 1, 1⟩ = some .vorstand ∧
    vergabe 100000000 1000001 false .nein ⟨2027, 1, 1⟩ = some .gemeinderat ∧
    vergabe 100000000 400000 false .nein ⟨2026, 12, 31⟩ = some .vorstand ∧
    vergabe 10000000000 20000000 false .nein ⟨2027, 1, 1⟩ = some .vorstand ∧
    vergabe 10000000000 20000001 false .nein ⟨2027, 1, 1⟩ = some .gemeinderat ∧
    vergabe 100000000 400001 false .offen ⟨2027, 1, 1⟩ = none ∧
    vergabe 100000000 400000 true .nein ⟨2027, 1, 1⟩ = none := by decide +kernel

/-- Förderung und Abschreibung an den neuen Grenzen (Einzahlungen 100 000 Euro bzw. 100 000 000 Euro). -/
example :
    foerderung 10000000 100000 ⟨2027, 1, 1⟩ = some .vorstand ∧ foerderung 10000000 100001 ⟨2027, 1, 1⟩ = some .gemeinderat ∧
    foerderung 10000000000 400000 ⟨2027, 1, 1⟩ = some .vorstand ∧ foerderung 10000000000 400001 ⟨2027, 1, 1⟩ = some .gemeinderat ∧
    foerderung 10000000 100000 ⟨2026, 12, 31⟩ = some .gemeinderat ∧
    abschreibung 10000000 1000000 ⟨2027, 1, 1⟩ = some .vorstand ∧ abschreibung 10000000 1000001 ⟨2027, 1, 1⟩ = some .gemeinderat ∧
    abschreibung 10000000000 10000000 ⟨2027, 1, 1⟩ = some .vorstand ∧
    abschreibung 10000000000 10000001 ⟨2027, 1, 1⟩ = some .gemeinderat ∧
    abschreibung 10000000 1000000 ⟨2026, 12, 31⟩ = some .gemeinderat := by decide +kernel

/-- Mahnklage und Rechtsvertretung: 5 000 Euro Bürgermeister, darüber Vorstand. -/
example :
    mahnklage 500000 ⟨2027, 1, 1⟩ = some .buergermeister ∧ mahnklage 500001 ⟨2027, 1, 1⟩ = some .vorstand ∧
    mahnklage 500000 ⟨2026, 12, 31⟩ = some .vorstand ∧
    rechtsvertretung (.mahnklage 500000) ⟨2027, 1, 1⟩ = some .buergermeister ∧
    rechtsvertretung (.mahnklage 500001) ⟨2027, 1, 1⟩ = some .vorstand ∧
    rechtsvertretung .gemeindeBeklagt ⟨2027, 1, 1⟩ = some .buergermeister ∧
    rechtsvertretung .revisionBuergermeisterBelangt ⟨2027, 1, 1⟩ = some .buergermeister ∧
    rechtsvertretung .sonstige ⟨2027, 1, 1⟩ = none ∧ rechtsvertretung .gemeindeBeklagt ⟨2026, 12, 31⟩ = none ∧
    berichtspflicht .gemeindeBeklagt ⟨2027, 1, 1⟩ = some true ∧ berichtspflicht (.mahnklage 500001) ⟨2027, 1, 1⟩ = none ∧
    berichtspflicht .sonstige ⟨2027, 1, 1⟩ = none := by decide +kernel

/-- Seit 2027 genügen für die Verleihung die Stimmen, die bisher drei Viertel trugen, und schon zwei Drittel. -/
theorem verleihung_leichter (ja anwesend : Nat) (h : Name.dreiViertel ja anwesend = .ja) :
    Name.zweiDrittel ja anwesend = .ja := by
  unfold Name.dreiViertel at h
  unfold Name.zweiDrittel
  rw [pruefeZahl_ja] at h ⊢
  simp only [mindestensZweiDrittel, decide_eq_true_eq] at h ⊢
  omega

/-- 16 von 24 Stimmen: seit 2027 reicht das zur Verleihung, nicht zur Aberkennung und bis Ende 2026 zu keinem von beiden. -/
example :
    ehrungsbeschluss .verleihung ⟨2027, 1, 1⟩ 16 24 = some .ja ∧ ehrungsbeschluss .verleihung ⟨2027, 1, 1⟩ 15 24 = some .nein ∧
    ehrungsbeschluss .aberkennung ⟨2027, 1, 1⟩ 16 24 = some .nein ∧ ehrungsbeschluss .aberkennung ⟨2027, 1, 1⟩ 18 24 = some .ja ∧
    ehrungsbeschluss .aberkennung ⟨2027, 1, 1⟩ 17 24 = some .nein ∧ ehrungsbeschluss .verleihung ⟨2026, 12, 31⟩ 16 24 = some .nein := by
  decide +kernel

/-- § 16 Abs 4: lebend muss, verstorben kann; bloßes Verhalten zählt nach dem Ableben nicht. -/
example :
    aberkennungsfolge true .ja .nein = .muss ∧ aberkennungsfolge true .nein .ja = .muss ∧
    aberkennungsfolge true .nein .nein = .nichtVorgesehen ∧ aberkennungsfolge true .offen .nein = .offen ∧
    aberkennungsfolge false .ja .nein = .kann ∧ aberkennungsfolge false .nein .ja = .nichtVorgesehen ∧
    aberkennungsfolge false .offen .ja = .offen ∧
    rueckgabepflicht true ⟨2027, 1, 1⟩ = some true ∧ rueckgabepflicht false ⟨2027, 1, 1⟩ = some false ∧
    rueckgabepflicht true ⟨2026, 12, 31⟩ = none := by decide +kernel

/-- Die Strafe für eine Tat am Silvestertag 2026 und am Neujahrstag 2027. -/
example :
    strafrahmen true ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ .ja = some ⟨some 1000, .nein⟩ ∧
    strafrahmen true ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ .ja = some ⟨some 220, .ja⟩ ∧
    strafrahmen true ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ .nein = some ⟨some 220, .nein⟩ ∧
    strafrahmen true ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ .ja = some ⟨none, .offen⟩ ∧
    strafrahmen false ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ .nein = none ∧
    strafrahmen true ⟨2027, 3, 1⟩ ⟨2027, 1, 1⟩ .nein = none ∧
    strafrahmen true ⟨2001, 12, 31⟩ ⟨2027, 1, 1⟩ .nein = none := by decide +kernel

/-- Die Novelle macht keine bisher freie Veranlagung genehmigungspflichtig, wenn Institut und Verordnung dieselben bleiben. -/
theorem veranlagung_frei_bleibt (f : Anlageform) (k o v : Wertung)
    (h : veranlagungGenehmigung f k o v ⟨2026, 12, 31⟩ = some .nein) :
    veranlagungGenehmigung f k o v ⟨2027, 1, 1⟩ = some .nein := by
  revert h
  cases f <;> cases k <;> cases o <;> cases v <;> decide +kernel

/-- Kapitalgarantie und öffentliche Körperschaft sind erst seit 2027 ausgenommen. -/
example :
    veranlagungGenehmigung .kapitalgarantie .ja .nein .nein ⟨2027, 1, 1⟩ = some .nein ∧
    veranlagungGenehmigung .kapitalgarantie .ja .nein .nein ⟨2026, 12, 31⟩ = some .ja ∧
    veranlagungGenehmigung .euriborTermin .nein .ja .nein ⟨2027, 1, 1⟩ = some .nein ∧
    veranlagungGenehmigung .euriborTermin .nein .ja .nein ⟨2026, 12, 31⟩ = some .ja ∧
    veranlagungGenehmigung .sonstige .ja .ja .nein ⟨2027, 1, 1⟩ = some .ja ∧
    veranlagungGenehmigung .sonstige .nein .nein .ja ⟨2027, 1, 1⟩ = some .nein ∧
    veranlagungGenehmigung .taeglichFaelligEuro .offen .nein .nein ⟨2027, 1, 1⟩ = some .offen ∧
    veranlagungGenehmigung .taeglichFaelligEuro .ja .nein .nein ⟨2019, 12, 31⟩ = none := by decide +kernel

/-- § 78 Z 4: bei 12 000 Euro im Vorjahr höchstens 1 000 Euro im Monat; § 92 Abs 9: eine statt zwei Wochen. -/
example :
    provisoriumZ4 false false (some 1200000) 100000 ⟨2027, 1, 15⟩ = some true ∧
    provisoriumZ4 false false (some 1200000) 100001 ⟨2027, 1, 15⟩ = some false ∧
    provisoriumZ4 false false none 1 ⟨2027, 1, 15⟩ = some false ∧
    provisoriumZ4 true false (some 1200000) 1 ⟨2027, 1, 15⟩ = none ∧
    provisoriumZ4 true true (some 1200000) 1 ⟨2027, 1, 15⟩ = some true ∧
    provisoriumZ4 false false (some 1200000) 1 ⟨2026, 1, 15⟩ = none ∧
    auflageRechnungsabschluss ⟨2027, 1, 1⟩ 7 = some true ∧ auflageRechnungsabschluss ⟨2027, 1, 1⟩ 6 = some false ∧
    auflageRechnungsabschluss ⟨2026, 12, 31⟩ 13 = some false ∧ auflageRechnungsabschluss ⟨2026, 12, 31⟩ 14 = some true ∧
    auflageRechnungsabschluss ⟨2025, 6, 30⟩ 14 = none := by decide +kernel

end AustrianLawLean.OoeGO.Novelle2027
