import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberg KBBG §§ 14, 15, 16, 18 und 19: Betreuungspersonal, Befähigung, Leitung und Fortbildung

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS (Gesetzesnummer 20001711), CC BY 4.0, Fassung vom 26. Dezember 2026. § 14 Dokumentnummer LVB40043017,
§ 15 LVB40043018, § 16 LVB40045804 (davor LVB40044388, LVB40043647, LVB40043019), § 18 LVB40043021, § 19 LVB40043022,
§ 47 LVB40043049.

§ 14 Abs 3: „Zur Unterstützung der pädagogischen Fachkräfte können unter deren Anleitung Assistenzkräfte eingesetzt werden.
Diese müssen das 18. Lebensjahr vollendet haben, verlässlich (§ 15 Abs. 1), gesundheitlich geeignet (§ 15 Abs. 2) und auch sonst
für den Umgang mit Kindern, erforderlichenfalls auch in besonderen Betreuungssituationen, geeignet sein; ein Einsatz vor
Vollendung des 18. Lebensjahres ist nur zulässig, wenn sie eine berufsspezifische Ausbildung abgeschlossen haben.“

§ 14 Abs 4 Satz 2: „Die Leitung einer Einrichtung mit Kleinkind- oder Kindergartengruppen kann nur pädagogischen Fachkräften
übertragen werden, die aufgrund einer einschlägigen Ausbildung dazu befähigt sind oder eine solche Ausbildung innerhalb von drei
Jahren ab Übernahme der Leitung absolvieren; wird die Ausbildung innerhalb dieser Frist nicht erfolgreich abgeschlossen, ist die
betreffende Person durch den Rechtsträger von der Leitung abzuberufen und eine andere geeignete Person zu betrauen.“

§ 15 Abs 1 Satz 1: „Als verlässlich nach § 14 Abs. 2 und 3 gilt eine Person nicht, wenn sie wegen einer vorsätzlichen, mit mehr
als einjähriger Freiheitsstrafe bedrohten Handlung oder wegen einer strafbaren Handlung gegen die sexuelle Integrität und
Selbstbestimmung von einem ordentlichen Gericht verurteilt worden ist und diese Verurteilung weder getilgt worden ist noch –
ausgenommen Verurteilungen wegen einer strafbaren Handlung gegen die sexuelle Integrität und Selbstbestimmung – der
beschränkten Auskunft nach dem Tilgungsgesetz 1972 oder vergleichbaren Vorschriften eines anderen Staates unterliegt.“

§ 15 Abs 2 letzter Satz: „Diese Nachweise und Bescheinigungen dürfen zum Zeitpunkt der Vorlage nicht älter als drei Monate
sein.“

§ 16 Abs 1 Satz 1: „Die fachliche Befähigung als pädagogische Fachkraft einer Kleinkindgruppe erbringt, wer eine in Abs. 2
oder 3 genannte Prüfung erfolgreich abgelegt oder ein Hochschulstudium aus dem Bereich Bildungswissenschaften bzw. eine
sonstige geeignete tertiäre Ausbildung absolviert hat.“

§ 19 Abs 1: „Pädagogische Fachkräfte in Kleinkind- und Kindergartengruppen sind verpflichtet, 32 Stunden im Jahr,
Assistenzkräfte acht Stunden im Jahr, an Fortbildungsveranstaltungen teilzunehmen; für pädagogische Fachkräfte und
Assistenzkräfte in Schulkindgruppen besteht die Verpflichtung zur Fortbildung im selben Ausmaß wie für Betreuungspersonen im
Freizeitteil ganztägiger Schulformen. Die Rechtsträger der Kinderbildungs- und -betreuungseinrichtungen sind verpflichtet, den
Betreuungspersonen eine Teilnahme im Ausmaß von 32 Stunden im Jahr zu ermöglichen. Hinsichtlich Teilzeitkräften bestehen die
Verpflichtungen nach diesem Absatz in dem Ausmaß, das dem Verhältnis der Teilzeitbeschäftigung zur vollen Arbeitszeit
entspricht, bei Aufrundung auf volle Stunden.“

§ 47 Abs 9: „Betreuungspersonen, die im Zeitpunkt des Inkrafttretens dieses Gesetzes bereits rechtmäßig in einer
Kinderbildungs- und -betreuungseinrichtung tätig sind, können diese Tätigkeit weiterhin ausüben.“

## Geltungsbeginn

Die Bestimmungen über das Personal gelten erstmals für das Betreuungsjahr 2023/24 (§ 47 Abs 3), also ab dem zweiten Montag im
September 2023 (11. September). § 16 Abs 2 wurde dreimal erweitert: ab 7. September 2023 Hochschullehrgang „Quereinstieg
Elementarpädagogik“ (LVB40043647), ab 10. August 2024 Masterstudium und Universitätslehrgang (LVB40044388), ab 18. August 2026
Universitäts- oder Hochschullehrgang und Bachelorstudien (LVB40045804). Wer vor einer Erweiterung die genannte Ausbildung hat,
ist davor nicht nach diesem Satz befähigt; ab dem Stichtag der Fassung schon.

## Lesarten

* **Lehrgänge und Studien für die Kleinkindgruppe.** § 16 Abs 1 nennt „eine in Abs. 2 oder 3 genannte Prüfung“ oder ein
  Hochschulstudium. Master und Bachelor „Elementarpädagogik“ gelten als Studium aus den Bildungswissenschaften (`ja`, auch
  vor der Fassung, die sie in Abs 2 aufnahm), Lehrgänge als weder Prüfung noch Studium sicher (`offen`, sie könnten eine
  „sonstige geeignete tertiäre Ausbildung“ sein).
* **Sonderkindergarten in der gewöhnlichen Kindergartengruppe** und Sondererzieher in der gewöhnlichen Schulkindgruppe:
  Abs 2 und 4 nennen sie nicht, sie befähigen für die inklusive Gruppe; `offen`.
* **`nein`** heißt: Dieser Nachweis allein erbringt die Befähigung nicht. Eine Verordnung nach Abs 1 Satz 2 oder eine
  Anerkennung nach § 18 ist nicht geprüft.
* **Verlässlichkeit.** § 15 Abs 1 Satz 1 nennt nur, wann eine Person nicht verlässlich ist. Außerhalb davon bleibt die
  Verlässlichkeit eine Beurteilung (`offen`), Satz 2.
* **„Mit mehr als einjähriger Freiheitsstrafe bedroht“** meint die Höchststrafe über zwölf Monate.
* **Kombinierte Prüfungen** (§ 16 Abs 4: ‚Kindergärtnerinnen und Horterzieherinnen‘, ‚Kindergärten und Horte‘,
  Elementarpädagogik mit Zusatzausbildung Hortpädagogik) enthalten die in Abs 2 genannte Prüfung und tragen auch die
  Kindergartengruppe.
* **Drei Jahre Leitungsausbildung** ab dem Tag der Übernahme (§ 32 Abs 2 AVG); am letzten Tag ist der Abschluss noch
  rechtzeitig.
* **Leitung am 1. Jänner 2023**: § 47 Abs 8 lässt sie weiterlaufen.
* **Teilzeit**: aufgerundet wird jede Verpflichtung für sich.

## Rechtsprechung

Abgefragt am 26.12.2026: Norm ‚Kinderbildungs- und -betreuungsgesetz‘ (LVwG: zwei Treffer, beide zu Oberösterreich), Norm
‚Vbg KBBG‘ und Suchworte ‚Kinderbetreuungsgesetz UND Vorarlberg‘ (LVwG, VwGH, Justiz) sowie ‚Kinderbildungs- UND Vorarlberg‘:
keine Entscheidung zu diesem Gesetz.

## Nicht modelliert

* § 14 Abs 2 und 5 (gesundheitliche und fachliche Eignung im Ganzen, Stellvertretung der Leitung) als eigene Prüfung.
* § 5 (Rechtsträger) und § 34 Abs 2 (Personal der Spielgruppen, mit § 15 sinngemäß).
* § 47 Abs 6 nur als Führungserlaubnis (`uebergangsFuehrung`); welche Gruppen ‚bestehende‘ sind und wer darin überwiegend
  betreut wird, ist Eingabe. Für andere Gruppen (etwa überwiegend Zweijährige) sagt Abs 6 nichts.
* § 16 Abs 6 (Sprachförderung, „sollen“) und Abs 7 (Zeugnisse) und Abs 1 Satz 2 (Verordnung über weitere Ausbildungen).
* § 18 Abs 1 bis 3 und 6 bis 9 (Anerkennung nach Unionsrecht und Nostrifikation); nur die Fristen des Abs 4.
* § 18 Abs 5 (Eignungsprüfung binnen sechs Monaten).
* § 19 Abs 2 bis 4 (Inhalt, Pflegeschulung) und das Ausmaß für Schulkindgruppen (es folgt dem Recht der ganztägigen Schulen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14 Abs 3 und 4, 15 Abs 1 und 2, 16 Abs 1 bis 5, 18 Abs 4, 19 Abs 1, 47 Abs 8 und 9 Vbg KBBG: Assistenzalter, Leitungsausbildung in drei Jahren, Verlässlichkeit, Zeugnisalter, Befähigung je Gruppe und Fassung, Anerkennungsfristen, Fortbildungsstunden | `assistenzAlterErfuellt`, `leitungBefaehigungErfuellt`, `befaehigt`, `fortbildungStunden`

namespace AustrianLawLean.VbgKBBG.Personal

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- § 47 Abs 3: Die Personalbestimmungen gelten ab dem Betreuungsjahr 2023/24 (zweiter Montag im September 2023). -/
def personalAb : Datum := ⟨2023, 9, 11⟩

/-! ## § 14: Assistenzkräfte und Leitung -/

/-- § 14 Abs 3 Satz 2 letzter Halbsatz: Alter der Assistenzkraft. Unter 18 nur mit abgeschlossener berufsspezifischer
Ausbildung. -/
def assistenzAlterErfuellt (alter : Nat) (berufsausbildungAbgeschlossen : Bool) : Bool :=
  decide (18 ≤ alter) || berufsausbildungAbgeschlossen

/-- Tatsachen zur Leitung einer Einrichtung mit Kleinkind- oder Kindergartengruppen. -/
structure Leitung where
  /-- Zur Leitung befähigt aufgrund einschlägiger Ausbildung. -/
  befaehigt : Bool
  /-- Tag der Übernahme der Leitung. -/
  uebernahme : Datum
  /-- Tag, an dem die Ausbildung abgeschlossen wurde (`none`: noch nicht). -/
  abschluss : Option Datum
  /-- Die Person ist eine pädagogische Fachkraft. -/
  fachkraft : Bool
  /-- § 47 Abs 8: am 1. Jänner 2023 bereits mit der Leitung betraut. -/
  schonAmStichtag2023 : Bool

/-- § 14 Abs 4 Satz 2: Ist am Tag `heute` die Voraussetzung der Befähigung zur Leitung erfüllt? Nur eine pädagogische
Fachkraft, befähigt oder mit Ausbildung innerhalb von drei Jahren (notwendige Bedingung, `ja` sagt nicht mehr); `offen`, wenn
das Fristende auf einen freien Tag fällt und es darauf ankommt. Wer am 1. Jänner 2023 schon leitete, darf weiter
(§ 47 Abs 8). Vor dem 11. September 2023 `none`. -/
def leitungBefaehigungErfuellt (l : Leitung) (heute : Datum) : Option Wertung :=
  if Datum.lt heute personalAb then none else
  if l.schonAmStichtag2023 then some .ja else
  if !l.fachkraft then some .nein else
  if l.befaehigt then some .ja else
  let ende := l.uebernahme.plusJahre 3
  let inFrist : Datum → Wertung := rechtzeitigMitOderOhneVerschiebung ende
  some (match l.abschluss with
    | some a => inFrist (if Datum.lt heute a then heute else a)
    | none => inFrist heute)

/-! ## § 15: Verlässlichkeit und Zeugnisse -/

/-- Eine Verurteilung durch ein ordentliches Gericht. -/
structure Verurteilung where
  /-- Vorsätzliche Tat. -/
  vorsaetzlich : Bool
  /-- Höchststrafdrohung in Monaten. -/
  drohungMonate : Nat
  /-- Tat gegen die sexuelle Integrität und Selbstbestimmung. -/
  sexualdelikt : Bool
  /-- Die Verurteilung ist getilgt. -/
  getilgt : Bool
  /-- Sie unterliegt der beschränkten Auskunft. -/
  beschraenkteAuskunft : Bool

/-- § 15 Abs 1 Satz 1: Steht diese Verurteilung der Verlässlichkeit entgegen? -/
def schliesstAus (v : Verurteilung) : Bool :=
  !v.getilgt &&
    (v.sexualdelikt || (v.vorsaetzlich && decide (12 < v.drohungMonate) && !v.beschraenkteAuskunft))

/-- § 15 Abs 1: `nein`, wenn eine Verurteilung entgegensteht, sonst `offen`: Weitere Anhaltspunkte beurteilt der
Rechtsträger. -/
def verlaesslich (l : List Verurteilung) : Wertung :=
  if l.any schliesstAus then .nein else .offen

/-- § 15 Abs 2 letzter Satz: Ist ein ausländischer Nachweis bei der Vorlage höchstens drei Monate alt? Für inländische
Zeugnisse nennt der Satz keine Grenze (`none`). -/
def zeugnisAktuell (auslaendisch : Bool) (ausgestellt vorgelegt : Datum) : Option Bool :=
  if !auslaendisch || Datum.lt vorgelegt ausgestellt then none else some (Datum.le vorgelegt (ausgestellt.plusMonate 3))

/-! ## § 16: fachliche Befähigung -/

/-- Die Gruppenarten, für die § 16 eine Befähigung verlangt. -/
inductive Gruppe where
  | kleinkind
  | kindergarten
  | inklusivKleinkindOderKindergarten
  | schulkind
  | inklusivSchulkind
  deriving DecidableEq, Repr

/-- Die in § 16 Abs 1 bis 5 genannten Nachweise. -/
inductive Nachweis where
  /-- Reife- und Diplomprüfung oder Diplomprüfung für Elementarpädagogik oder Kindergärten, Befähigungsprüfung für
  Kindergärtnerinnen, Reife- und Befähigungsprüfung für Kindergärten (Abs 2). -/
  | pruefungElementar
  /-- Hochschullehrgang „Elementarpädagogik“ 60 ECTS an einer Pädagogischen Hochschule (Abs 2). -/
  | lehrgang60
  /-- Hochschullehrgang „Quereinstieg Elementarpädagogik“ 120 ECTS (Abs 2, ab 7. September 2023). -/
  | quereinstieg120
  /-- Masterstudium „Elementarpädagogik“ 120 ECTS (Abs 2, ab 10. August 2024). -/
  | master120
  /-- Universitätslehrgang „Elementarpädagogik“ 120 ECTS (ab 10. August 2024). -/
  | universitaetslehrgang120
  /-- Hochschullehrgang „Elementarpädagogik“ 120 ECTS (ab 18. August 2026). -/
  | hochschullehrgang120
  /-- Bachelorstudium „Elementarpädagogik“ 180 ECTS, ordentlich oder Bachelor Professional (ab 18. August 2026). -/
  | bachelor180
  /-- Hochschulstudium aus dem Bereich Bildungswissenschaften oder geeignete tertiäre Ausbildung (Abs 1). -/
  | studiumBildungswissenschaft
  /-- Diplom- oder Befähigungsprüfung für Sonderkindergärten und Frühförderung oder für Inklusive Elementarpädagogik
  (Abs 3). -/
  | pruefungInklusiv
  /-- Hochschullehrgang „Inklusive Elementarpädagogik“ 90 ECTS (Abs 3). -/
  | lehrgangInklusiv90
  /-- Reife- und Diplomprüfung oder Diplomprüfung für Elementarpädagogik mit Zusatzausbildung Hortpädagogik (Abs 4). -/
  | elementarMitHort
  /-- Befähigungsprüfung für Kindergärtnerinnen und Horterzieherinnen, Reife- und Befähigungsprüfung für Kindergärten und
  Horte (Abs 4). -/
  | kindergartenUndHort
  /-- Befähigungsprüfung oder Reife- und Befähigungsprüfung für Erzieher oder Befähigung für den Freizeitteil (Abs 4). -/
  | erzieher
  /-- Lehrbefähigungs- oder Lehramtsprüfung, die nicht für Sonderschulen ist (Abs 4). -/
  | lehramt
  /-- Lehrbefähigungs- oder Lehramtsprüfung für Sonderschulen (Abs 4 und 5). -/
  | lehramtSonderschule
  /-- Befähigungsprüfung für Sondererzieher (Abs 5). -/
  | sondererzieher
  deriving DecidableEq, Repr

/-- Ab welchem Tag § 16 Abs 2 den Nachweis nennt. -/
def nachweisAb : Nachweis → Datum
  | .quereinstieg120 => ⟨2023, 9, 7⟩
  | .master120 | .universitaetslehrgang120 => ⟨2024, 8, 10⟩
  | .hochschullehrgang120 | .bachelor180 => ⟨2026, 8, 18⟩
  | _ => personalAb

/-- Ist der Nachweis eine der in Abs 2 genannten Prüfungen oder Lehrgänge und Studien? -/
def istElementar : Nachweis → Bool
  | .pruefungElementar | .lehrgang60 | .quereinstieg120 | .master120 | .universitaetslehrgang120
  | .hochschullehrgang120 | .bachelor180 | .elementarMitHort | .kindergartenUndHort => true
  | _ => false

/-- § 16 Abs 1 bis 5 ohne Stichtag. `nein` heißt: Dieser Nachweis allein erbringt die Befähigung für die Gruppe nicht. -/
def befaehigtKern : Gruppe → Nachweis → Wertung
  | .kleinkind, .pruefungElementar | .kleinkind, .pruefungInklusiv | .kleinkind, .elementarMitHort
  | .kleinkind, .kindergartenUndHort => .ja
  | .kleinkind, .studiumBildungswissenschaft | .kleinkind, .master120 | .kleinkind, .bachelor180 => .ja
  | .kleinkind, .lehrgang60 | .kleinkind, .quereinstieg120 | .kleinkind, .lehrgangInklusiv90 => .offen
  | .kleinkind, .universitaetslehrgang120 | .kleinkind, .hochschullehrgang120 => .offen
  | .kleinkind, .lehramt | .kleinkind, .lehramtSonderschule => .offen
  | .kindergarten, .pruefungInklusiv | .kindergarten, .lehrgangInklusiv90 => .offen
  | .kindergarten, n => Wertung.ofBool (istElementar n)
  | .inklusivKleinkindOderKindergarten, .pruefungInklusiv
  | .inklusivKleinkindOderKindergarten, .lehrgangInklusiv90 => .ja
  | .schulkind, .elementarMitHort | .schulkind, .kindergartenUndHort | .schulkind, .erzieher
  | .schulkind, .lehramt | .schulkind, .lehramtSonderschule => .ja
  | .schulkind, .sondererzieher => .offen
  | .inklusivSchulkind, .sondererzieher | .inklusivSchulkind, .lehramtSonderschule => .ja
  | _, _ => .nein

/-- § 16: Ist die Person am `stichtag` für die Gruppe befähigt? Vor dem Betreuungsjahr 2023/24 `none`. Für Gruppen
außer der Kleinkindgruppe `nein` vor der Fassung, die den Nachweis nennt; für die Kleinkindgruppe trägt Abs 1 die
Studien schon vorher. -/
def befaehigt (stichtag : Datum) (g : Gruppe) (n : Nachweis) : Option Wertung :=
  if Datum.lt stichtag personalAb then none else
  if g ≠ .kleinkind ∧ Datum.lt stichtag (nachweisAb n) then some .nein
  else some (befaehigtKern g n)

/-- § 14 Abs 2: Die pädagogische Fachkraft muss fachlich befähigt, verlässlich und gesundheitlich geeignet sein
(„insbesondere“). Fehlt eines, `nein`; sind alle drei erfüllt, bleibt die übrige Eignung `offen`. -/
def eignungFachkraft (befaehigung verlaesslichkeit gesundheit : Wertung) : Wertung :=
  if (befaehigung.und (verlaesslichkeit.und gesundheit)) = .nein then .nein else .offen

/-- § 47 Abs 9: Wer am 1. Jänner 2023 schon rechtmäßig tätig war, kann diese Tätigkeit (`dieselbeTaetigkeit`) weiter
ausüben (`ja`), auch ohne Befähigung nach § 16. Sonst schließt eine fehlende Befähigung aus (`nein`); sie allein genügt nicht
(§ 14 Abs 2: `offen`). -/
def darfTaetigSein (befaehigung : Wertung) (schonAmStichtag2023RechtmaessigTaetig dieselbeTaetigkeit : Bool) : Wertung :=
  if schonAmStichtag2023RechtmaessigTaetig && dieselbeTaetigkeit then .ja
  else if befaehigung = .nein then .nein else .offen

/-- Wer in der Gruppe überwiegend betreut wird (§ 47 Abs 6). -/
inductive Ueberwiegend where
  | dreijaehrige
  | vierUndFuenfjaehrige
  /-- Etwa Zweijährige: weder lit a noch lit b. -/
  | andere
  deriving DecidableEq, Repr

/-- § 47 Abs 6: Übergang für beim Inkrafttreten bestehende Gruppen nach dem Kinder- und Jugendhilfegesetz: Erlaubt der Satz
einer Fachkraft nach § 16 Abs 1, die Gruppe im Betreuungsjahr ab September `jahr` zu führen? Dreijährige (lit a) bis 2025/26,
Vier- und Fünfjährige (lit b) bis 2023/24. Vor 2023/24 `none` (es gilt noch das frühere Recht, § 47 Abs 3) und für andere
Gruppen `none` (Abs 6 sagt nichts). -/
def uebergangsFuehrung (jahr : Nat) (bestehendeGruppe : Bool) : Ueberwiegend → Option Bool
  | .andere => none
  | g => if jahr < 2023 then none
    else some (bestehendeGruppe && decide (jahr ≤ if g = .dreijaehrige then 2025 else 2023))

/-! ## § 18 Abs 4: Fristen der Anerkennung -/

/-- § 18 Abs 4 Satz 1: Der Eingang ist innerhalb eines Monats zu bestätigen. -/
def bestaetigungRechtzeitig (antrag bestaetigt : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (antrag.plusMonate 1) bestaetigt

/-- § 18 Abs 4 Satz 2: Entscheidung spätestens vier Monate nach Vorlage der vollständigen Unterlagen. -/
def entscheidungRechtzeitig (vollstaendig entschieden : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (vollstaendig.plusMonate 4) entschieden

/-- § 18 Abs 4 Satz 3: Ist die Anerkennung am Tag `heute` erloschen? Ein späterer Abschluss zählt nicht zurück. Nur wenn sie mit dem Verlangen eines Anpassungslehrgangs oder einer
Eignungsprüfung verbunden war (`auflage`) und diese nicht innerhalb von vier Jahren nach der Anerkennung erfolgt ist. -/
def anerkennungErloschen (auflage : Bool) (anerkannt : Datum) (absolviert : Option Datum) (heute : Datum) : Wertung :=
  if !auflage then .nein else
  let ende := anerkannt.plusJahre 4
  let bis := absolviert.getD heute
  (rechtzeitigMitOderOhneVerschiebung ende (if Datum.lt heute bis then heute else bis)).nicht

/-! ## § 19: Fortbildung -/

/-- Funktion der Betreuungsperson. -/
inductive Funktion where
  | fachkraft
  | assistenz
  deriving DecidableEq, Repr

/-- Aufgerundeter Anteil: `h` Stunden bei `teil` von `voll` Wochenstunden. -/
def anteilig (h teil voll : Nat) : Nat := (h * teil + voll - 1) / voll

/-- § 19 Abs 1 Satz 1 und 3: Pflichtstunden je Jahr in Kleinkind- und Kindergartengruppen. Schulkindgruppen folgen dem
Recht der ganztägigen Schulen (`none`). -/
def fortbildungStunden (schulkindgruppe : Bool) (f : Funktion) (teil voll : Nat) : Option Nat :=
  if schulkindgruppe || voll = 0 || voll < teil then none else
  some (anteilig (match f with | .fachkraft => 32 | .assistenz => 8) teil voll)

/-- § 19 Abs 1 Satz 2 und 3: Stunden, die der Rechtsträger zu ermöglichen hat. -/
def zuErmoeglichen (teil voll : Nat) : Option Nat :=
  if voll = 0 || voll < teil then none else some (anteilig 32 teil voll)

/-! ## Beispiele und Sätze -/

/-- § 14 Abs 3: ab 18 ohne, darunter nur mit Ausbildung. -/
theorem assistenz_grenze :
    assistenzAlterErfuellt 17 false = false ∧ assistenzAlterErfuellt 18 false = true ∧
    assistenzAlterErfuellt 17 true = true := by decide

/-- § 14 Abs 4: Übernahme am 1. März 2024, Abschluss bis 1. März 2027. -/
theorem leitung_frist :
    let l : Leitung :=
      { befaehigt := false, uebernahme := ⟨2024, 3, 1⟩, abschluss := none, fachkraft := true, schonAmStichtag2023 := false }
    leitungBefaehigungErfuellt l ⟨2027, 3, 1⟩ = some .ja ∧
    leitungBefaehigungErfuellt l ⟨2027, 3, 2⟩ = some .nein ∧
    leitungBefaehigungErfuellt { l with abschluss := some ⟨2027, 3, 1⟩ } ⟨2030, 1, 1⟩ = some .ja ∧
    leitungBefaehigungErfuellt { l with abschluss := some ⟨2027, 3, 2⟩ } ⟨2030, 1, 1⟩ = some .nein ∧
    leitungBefaehigungErfuellt { l with schonAmStichtag2023 := true } ⟨2030, 1, 1⟩ = some .ja ∧
    leitungBefaehigungErfuellt { l with fachkraft := false, befaehigt := true } ⟨2025, 1, 1⟩ = some .nein ∧
    leitungBefaehigungErfuellt l ⟨2023, 9, 10⟩ = none := by decide

/-- § 15 Abs 1: die Verurteilung mit mehr als einem Jahr Drohung schließt aus; genau ein Jahr, Fahrlässigkeit, Tilgung und
beschränkte Auskunft nicht; beim Sexualdelikt hilft die beschränkte Auskunft nicht, die Tilgung schon. -/
theorem verlaesslichkeit_beispiele :
    let v : Verurteilung := { vorsaetzlich := true, drohungMonate := 13, sexualdelikt := false, getilgt := false,
                              beschraenkteAuskunft := false }
    verlaesslich [v] = .nein ∧ verlaesslich [{ v with drohungMonate := 12 }] = .offen ∧
    verlaesslich [{ v with vorsaetzlich := false }] = .offen ∧ verlaesslich [{ v with getilgt := true }] = .offen ∧
    verlaesslich [{ v with beschraenkteAuskunft := true }] = .offen ∧
    verlaesslich [{ v with sexualdelikt := true, drohungMonate := 1, beschraenkteAuskunft := true }] = .nein ∧
    verlaesslich [{ v with sexualdelikt := true, getilgt := true }] = .offen ∧ verlaesslich [] = .offen := by decide

/-- § 15 Abs 1: `verlaesslich` sagt nie „ja“. -/
theorem verlaesslich_nie_ja (l : List Verurteilung) : verlaesslich l ≠ .ja := by
  unfold verlaesslich
  split <;> simp

example : verlaesslich [] ≠ .ja := verlaesslich_nie_ja _

/-- § 15 Abs 2: Drei Monate genau sind noch aktuell, ein Tag mehr nicht. -/
theorem vbg_kbbg_zeugnis_grenze :
    zeugnisAktuell true ⟨2026, 3, 15⟩ ⟨2026, 6, 15⟩ = some true ∧
    zeugnisAktuell true ⟨2026, 3, 15⟩ ⟨2026, 6, 16⟩ = some false ∧
    zeugnisAktuell false ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ = none ∧
    zeugnisAktuell true ⟨2026, 3, 15⟩ ⟨2026, 3, 14⟩ = none := by decide

/-- § 16 Abs 2: Der Bachelor befähigt für den Kindergarten erst ab 18. August 2026, der Quereinstieg ab 7. September 2023,
Master und Universitätslehrgang ab 10. August 2024. -/
theorem befaehigung_fassungen :
    befaehigt ⟨2026, 8, 17⟩ .kindergarten .bachelor180 = some .nein ∧
    befaehigt ⟨2026, 8, 18⟩ .kindergarten .bachelor180 = some .ja ∧
    befaehigt ⟨2024, 8, 9⟩ .kindergarten .master120 = some .nein ∧
    befaehigt ⟨2024, 8, 10⟩ .kindergarten .master120 = some .ja ∧
    befaehigt ⟨2023, 9, 11⟩ .kindergarten .quereinstieg120 = some .ja ∧
    befaehigt ⟨2023, 9, 10⟩ .kindergarten .pruefungElementar = none ∧
    befaehigt ⟨2024, 1, 1⟩ .kleinkind .bachelor180 = some .ja := by decide

/-- § 16: Die Gruppen verlangen verschiedene Nachweise; der Lehrgang ist für die Kleinkindgruppe offen. -/
theorem befaehigung_gruppen :
    befaehigt ⟨2027, 1, 1⟩ .kleinkind .pruefungElementar = some .ja ∧
    befaehigt ⟨2027, 1, 1⟩ .kleinkind .lehrgang60 = some .offen ∧
    befaehigt ⟨2027, 1, 1⟩ .kindergarten .studiumBildungswissenschaft = some .nein ∧
    befaehigt ⟨2027, 1, 1⟩ .inklusivKleinkindOderKindergarten .pruefungElementar = some .nein ∧
    befaehigt ⟨2027, 1, 1⟩ .inklusivKleinkindOderKindergarten .pruefungInklusiv = some .ja ∧
    befaehigt ⟨2027, 1, 1⟩ .inklusivKleinkindOderKindergarten .lehrgangInklusiv90 = some .ja ∧
    befaehigt ⟨2027, 1, 1⟩ .kleinkind .pruefungInklusiv = some .ja ∧
    befaehigt ⟨2027, 1, 1⟩ .kleinkind .lehrgangInklusiv90 = some .offen ∧
    befaehigt ⟨2027, 1, 1⟩ .kindergarten .pruefungInklusiv = some .offen ∧
    befaehigt ⟨2027, 1, 1⟩ .schulkind .sondererzieher = some .offen ∧
    befaehigt ⟨2027, 1, 1⟩ .schulkind .erzieher = some .ja ∧
    befaehigt ⟨2027, 1, 1⟩ .schulkind .pruefungElementar = some .nein ∧
    befaehigt ⟨2027, 1, 1⟩ .inklusivSchulkind .sondererzieher = some .ja := by decide

/-- § 47 Abs 9 und Abs 6. -/
theorem vbg_kbbg_uebergang :
    darfTaetigSein .nein true true = .ja ∧ darfTaetigSein .nein true false = .nein ∧
    darfTaetigSein .nein false true = .nein ∧ darfTaetigSein .ja false true = .offen ∧
    darfTaetigSein .offen false false = .offen ∧
    uebergangsFuehrung 2025 true .dreijaehrige = some true ∧ uebergangsFuehrung 2026 true .dreijaehrige = some false ∧
    uebergangsFuehrung 2023 true .vierUndFuenfjaehrige = some true ∧
    uebergangsFuehrung 2024 true .vierUndFuenfjaehrige = some false ∧
    uebergangsFuehrung 2024 false .dreijaehrige = some false ∧
    uebergangsFuehrung 2022 true .dreijaehrige = none ∧ uebergangsFuehrung 2019 true .dreijaehrige = none ∧
    uebergangsFuehrung 2024 true .andere = none := by decide

/-- § 14 Abs 2: Jede fehlende Voraussetzung schließt aus, alle drei zusammen reichen noch nicht für `ja`. -/
theorem vbg_kbbg_eignung_fachkraft :
    eignungFachkraft .nein .ja .ja = .nein ∧ eignungFachkraft .ja .nein .ja = .nein ∧
    eignungFachkraft .ja .ja .nein = .nein ∧ eignungFachkraft .ja .ja .ja = .offen := by decide

/-- § 16 Abs 4: Die kombinierten Prüfungen tragen auch die Kindergartengruppe, Erzieher und Lehramt nur die
Schulkindgruppe. -/
theorem hort_nachweise :
    befaehigt ⟨2027, 1, 1⟩ .kindergarten .elementarMitHort = some .ja ∧
    befaehigt ⟨2027, 1, 1⟩ .kindergarten .kindergartenUndHort = some .ja ∧
    befaehigt ⟨2027, 1, 1⟩ .kindergarten .erzieher = some .nein ∧
    befaehigt ⟨2027, 1, 1⟩ .kindergarten .lehramt = some .nein ∧
    befaehigt ⟨2027, 1, 1⟩ .kleinkind .lehramt = some .offen ∧
    befaehigt ⟨2027, 1, 1⟩ .schulkind .lehramt = some .ja ∧
    befaehigt ⟨2027, 1, 1⟩ .inklusivSchulkind .lehramtSonderschule = some .ja ∧
    befaehigt ⟨2027, 1, 1⟩ .inklusivSchulkind .lehramt = some .nein := by decide

/-- § 18 Abs 4: Fristen mit beiden Seiten (der 30. Juli und 30. April 2026 sind Werktage). -/
theorem vbg_kbbg_anerkennung_fristen :
    bestaetigungRechtzeitig ⟨2026, 3, 30⟩ ⟨2026, 4, 30⟩ = .ja ∧
    bestaetigungRechtzeitig ⟨2026, 3, 30⟩ ⟨2026, 5, 4⟩ = .nein ∧
    entscheidungRechtzeitig ⟨2026, 3, 30⟩ ⟨2026, 7, 30⟩ = .ja ∧
    entscheidungRechtzeitig ⟨2026, 3, 30⟩ ⟨2026, 7, 31⟩ = .nein ∧
    anerkennungErloschen true ⟨2026, 3, 30⟩ none ⟨2030, 3, 29⟩ = .nein ∧
    anerkennungErloschen true ⟨2026, 3, 30⟩ none ⟨2030, 3, 31⟩ = .offen ∧
    anerkennungErloschen true ⟨2026, 3, 30⟩ none ⟨2030, 4, 2⟩ = .ja ∧
    anerkennungErloschen true ⟨2026, 3, 30⟩ (some ⟨2029, 1, 1⟩) ⟨2031, 1, 1⟩ = .nein ∧
    anerkennungErloschen false ⟨2026, 3, 30⟩ none ⟨2035, 1, 1⟩ = .nein := by decide

/-- § 19 Abs 1: volle Stelle 32 und 8 Stunden; 18,5 von 40 Stunden: 15 und 4 (aufgerundet). -/
theorem fortbildung_beispiele :
    fortbildungStunden false .fachkraft 40 40 = some 32 ∧ fortbildungStunden false .assistenz 40 40 = some 8 ∧
    fortbildungStunden false .fachkraft 37 80 = some 15 ∧ fortbildungStunden false .assistenz 37 80 = some 4 ∧
    zuErmoeglichen 20 40 = some 16 ∧ fortbildungStunden true .fachkraft 40 40 = none ∧
    zuErmoeglichen 41 40 = none := by decide

/-- § 19 Abs 1 Satz 3: Die Pflichtstunden einer Teilzeitkraft übersteigen nie die der vollen Stelle. -/
theorem anteilig_hoechstens (h teil voll : Nat) (hv : 0 < voll) (ht : teil ≤ voll) : anteilig h teil voll ≤ h := by
  unfold anteilig
  apply Nat.le_of_lt_succ
  rw [Nat.div_lt_iff_lt_mul hv]
  have : h * teil ≤ h * voll := Nat.mul_le_mul_left h ht
  rw [Nat.succ_mul]
  omega

example : anteilig 32 20 40 ≤ 32 := anteilig_hoechstens 32 20 40 (by decide) (by decide)

end AustrianLawLean.VbgKBBG.Personal
