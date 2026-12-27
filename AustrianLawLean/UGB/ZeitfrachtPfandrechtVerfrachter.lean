import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz
import AustrianLawLean.UGB.WertpapierePfandrecht

/-!
# Seehandel: Nebenforderungen und Kosten, Zeitfracht und Pfandrecht des Verfrachters (§§ 621 bis 624 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 621 (`NOR12022155`), § 622 (`NOR12022156`), § 623 (`NOR12022157`), § 624 (`NOR12022158`); zum Verweis des § 623 Abs 3 außerdem § 367 (`NOR40069973`) und § 368 (`NOR40069974`); dazu Art. XXX Abs 2 des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005 (im RIS kein eigenes Dokument, nur im Bundesgesetzblatt `BGBLA_2005_I_120`; unten sinngemäß).

Aus den Übergangsbestimmungen ist nur § 907 Abs 18 herangezogen (Dokumentnummer `NOR40098026`, geltende Fassung).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘, im Anschluss an Zahlung und Zurückbehaltung (§§ 614, 615). §§ 621 bis 624 stehen laut RIS seit 1. 3. 1939 in Kraft (dRGBl. S 219/1897); eine frühere Fassung ist nicht gespeichert. **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung:** Es gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10, §§ 474 bis 480) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen). Das Modell rechnet nach dem RIS-Text; Die Tage der Zeitfracht werden ab dem 1. 1. 1600 gezählt, die Frist mit Verschiebung am freien Tag (§ 623 Abs 2) erst ab dem 1. 1. 2000. Wo der Text schweigt, ist das Ergebnis `offen` (oder kein Wert), nie ‚nein‘.

Zitate:
* **§ 621 UGB:**
  * § 621 Abs 1: „Außer der Fracht können Kaplaken, Prämien und dergleichen nicht gefordert werden, sofern sie nicht ausbedungen sind.“
  * § 621 Abs 2: „Die gewöhnlichen und ungewöhnlichen Kosten der Schiffahrt, wie Lotsengeld, Hafengeld, Leuchtfeuergeld, Schlepplohn, Quarantänegelder, Auseisungskosten und dergleichen, fallen in Ermangelung einer entgegenstehenden Abrede dem Verfrachter allein zur Last, selbst wenn er zu den Maßregeln, welche die Auslagen verursacht haben, auf Grund des Frachtvertrags nicht verpflichtet war.“
  * § 621 Abs 3: „Die Fälle der großen Haverei sowie die Fälle der Aufwendung von Kosten zur Erhaltung, Bergung und Rettung der Ladung werden durch die Vorschriften des Abs. 2 nicht berührt.“
* **§ 622 UGB:**
  * § 622 Abs 1: „Ist die Fracht nach Zeit bedungen, so beginnt sie in Ermangelung einer anderen Abrede mit dem Tage zu laufen, der auf denjenigen folgt, an welchem der Schiffer anzeigt, daß er zur Einnahme der Ladung, oder bei einer Reise in Ballast, daß er zum Antritte der Reise fertig und bereit sei, sofern aber bei einer Reise in Ballast diese Anzeige am Tage vor dem Antritte der Reise noch nicht erfolgt ist, mit dem Tage, an welchem die Reise angetreten wird.“
  * § 622 Abs 2: „Ist Liegegeld oder Überliegezeit bedungen, so beginnt in allen Fällen die Zeitfracht erst mit dem Tage zu laufen, an welchem der Antritt der Reise erfolgt.“
  * § 622 Abs 3: „Die Zeitfracht endet mit dem Tage, an welchem die Löschung vollendet ist.“
  * § 622 Abs 4: „Wird die Reise ohne Verschulden des Verfrachters verzögert oder unterbrochen, so muß für die Zwischenzeit die Zeitfracht fortentrichtet werden, jedoch unbeschadet der Vorschriften der §§ 637, 638.“
* **§ 623 UGB:**
  * § 623 Abs 1: „Der Verfrachter hat wegen der im § 614 erwähnten Forderungen ein Pfandrecht an den Gütern.“
  * § 623 Abs 2: „Das Pfandrecht besteht, solange die Güter zurückbehalten oder hinterlegt sind; es dauert auch nach der Ablieferung fort, sofern es binnen dreißig Tagen nach der Beendigung der Ablieferung gerichtlich geltend gemacht wird und das Gut noch im Besitze des Empfängers ist.“
  * § 623 Abs 3: „Die nach § 366, Abs. 3, § 368 für das Pfandrecht des Frachtführers geltenden Vorschriften finden auch auf das Pfandrecht des Verfrachters Anwendung.“
  * § 623 Abs 4 Satz 1: „Die im § 1234, Abs. 1, des Bürgerlichen Gesetzbuchs bezeichnete Androhung des Pfandverkaufs sowie die in den §§ 1237, 1241 des Bürgerlichen Gesetzbuchs vorgesehenen Benachrichtigungen sind an den Empfänger zu richten.“
  * § 623 Abs 4 Satz 2: „Ist dieser nicht zu ermitteln oder verweigert er die Annahme des Gutes, so hat die Androhung und Benachrichtigung gegenüber dem Absender zu erfolgen.“
* **§ 907 UGB:**
  * § 907 Abs 18: „Die mit dem Handelsrechts-Änderungsgesetz, BGBl. I Nr. 120/2005, geänderten Bestimmungen des Vierten Buches (§§ 343 bis 450) sind auf nach dem 31. Dezember 2006 abgeschlossene Rechtsgeschäfte anzuwenden.“
* **Art. XXX Abs 2 Handelsrechts-Änderungsgesetz** (sinngemäß): ‚Verweisen andere Bundesgesetze oder Verordnungen auf Bestimmungen, die dieses Gesetz ändert oder aufhebt, so erhält der Verweis seinen Inhalt aus den entsprechenden neuen Bestimmungen samt Übergangsvorschriften.‘
* **§ 624 UGB:**
  * § 624 Abs 1: „Im Falle des Streites über die Forderungen des Verfrachters ist dieser zur Auslieferung der Güter verpflichtet, sobald die streitige Summe öffentlich hinterlegt ist.“
  * § 624 Abs 2: „Nach der Ablieferung der Güter ist der Verfrachter zur Erhebung der hinterlegten Summe gegen angemessene Sicherheitsleistung berechtigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, mit Text: ‚UGB §621‘ bis ‚UGB §624‘ und ‚HGB §621‘ bis ‚HGB §624‘ (je 0 Treffer); außerdem die Suchworte ‚Konnossement‘, ‚Distanzfracht‘, ‚Verfrachter‘ und ‚Seefracht‘ in Rechtssätzen und Entscheidungstexten. In OGH 6 Ob 611/84 (14. 2. 1985) werden §§ 623 und 614 HGB nur im Vorbringen und in der Vorinstanz erörtert; der Oberste Gerichtshof hob wegen fehlender Feststellungen auf und entschied zum Pfandrecht nicht. VwGH und VfGH sind nur mit den Suchworten ‚Konnossement‘, ‚Verfrachter‘ und ‚Seefracht‘ abgefragt; nichts Einschlägiges.

## Spannungen

### § 623 Abs 3 nennt § 366, der seit 2007 nicht mehr gilt
**Art:** Novelle

**Wortlaut:** § 623 Abs 3 UGB: „Die nach § 366, Abs. 3, § 368 für das Pfandrecht des Frachtführers geltenden Vorschriften finden auch auf das Pfandrecht des Verfrachters Anwendung.“ (`NOR12022157`)

**Änderungsgesetz:** Art. XXX Abs 2 des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, sinngemäß: ‚Verweise anderer Bundesgesetze auf geänderte oder aufgehobene Bestimmungen erhalten ihren Inhalt aus den entsprechenden neuen Bestimmungen samt Übergangsvorschriften.‘

**Modell:** Lesart: Das UGB, selbst das geänderte Gesetz, zählt zu den ‚anderen Bundesgesetzen‘; das Gegenargument ist, dass Art. XXX nur fremde Gesetze meint. Nach der Lesart erhält der Verweis seinen Inhalt aus § 367, für vor 2007 abgeschlossene Rechtsgeschäfte (§ 907 Abs 18 UGB) aus § 366 Abs 3 alter Fassung (`gutglaubensGleichstellung`, `verweis_366_623`). Eine Entscheidung dazu ist nicht bekannt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 622 Abs 2 sagt ‚in allen Fällen‘. Ob das auch gegen eine andere Abrede im Sinne des Abs 1 gilt, sagt der Text nicht; bei anderer Abrede gibt das Modell keinen Beginn an.
* § 622 Abs 4 verlangt, dass die Verzögerung ‚ohne Verschulden des Verfrachters‘ eintritt; was bei Verschulden gilt, sagt Abs 4 nicht (`offen`). ‚Unbeschadet der Vorschriften der §§ 637, 638‘: Bei Verfügung von hoher Hand (§ 637 Abs 2) und bei abgewarteter Ausbesserung (§ 638 Satz 2) ist für die Dauer keine Zeitfracht zu zahlen.
* § 623 Abs 2 verlangt, dass ‚das Gut noch im Besitze des Empfängers ist‘, ohne den Zeitpunkt zu nennen; das Modell nimmt die Angabe des Aufrufers. Der freie letzte Tag der dreißig Tage rückt nach der Voreinstellung des Zivilrechts, weil die gerichtliche Geltendmachung eine Handlung ist (wie beim Pfandrecht des Frachtführers, § 440 Abs 3).
* § 623 Abs 4 Satz 1 verweist weiter auf die §§ 1234, 1237 und 1241 des (deutschen) Bürgerlichen Gesetzbuchs, während § 440 Abs 4 und § 368 auf § 466b ABGB umgestellt sind. Das Modell deutet den Verweis nicht um; es gibt nur den Adressaten an.

## Befunde

* **Nebenforderungen und Kosten (`nebenforderung_621_gdw`, `kosten_621_gdw`):** Kaplaken und Prämien sind ausgeschlossen, wenn sie nicht ausbedungen sind; die Schiffahrtskosten trägt ohne entgegenstehende Abrede der Verfrachter; für große Haverei, Erhaltung, Bergung und Rettung sagt Abs 2 nichts.
* **Zeitfracht (`zeitfrachtbeginn_622`, `zeitfrachtbeginn_622_beispiele`, `zeitfrachttage_beispiele`):** Der Beginn folgt den drei Fällen (Tag nach der Anzeige; Ballast ohne Anzeige am Vortag: Tag des Antritts; Liegegeld oder Überliegezeit bedungen: Tag des Antritts). Die Zeitfracht zählt den Tag der vollendeten Löschung mit; Tage der hoheitlichen Verfügung und der abgewarteten Ausbesserung werden abgezogen.
* **Pfandrecht (`pfandrecht_623_gdw`, `dreissigtage_623_beispiele`):** Es sichert die Forderungen des § 614, besteht bei Zurückbehaltung oder Hinterlegung und nach der Ablieferung nur bei gerichtlicher Geltendmachung binnen dreißig Tagen und Besitz des Empfängers.
* **Verweis auf den früheren § 366 (`verweis_366_623`):** Beim Schutz des guten Glaubens steht das Pfandrecht des Verfrachters einem vertraglichen gleich: bei Vertragsabschluss bis 2006 nach § 366 Abs 3 alter Fassung, ab 2007 nach § 367 (Lesart zu Art. XXX Abs 2 des Änderungsgesetzes).
* **Adressat (`adressat_623`):** Androhung des Pfandverkaufs und Benachrichtigungen gehen an den Empfänger; ist er nicht zu finden oder nimmt er nicht an, an den Absender.
* **Streit (`hinterlegung_624_gdw`):** Bei Streit über die Forderungen ist nach öffentlicher Hinterlegung auszuliefern.

**Annahmen:**
* Ungewisse Tatsachen sind Wertungen, Pflichteingaben ohne Vorgabewert, soweit nicht anders gesagt. Die Tage der hoheitlichen Verfügung und der Ausbesserung werden als verschiedene, in die Zeit der Zeitfracht fallende Tage angegeben.

## Nicht modelliert

* Höhe der Fracht, Kaplaken, Prämien und Kosten, Verfahren der Hinterlegung und der Pfandverwertung, Maß der ‚angemessenen‘ Sicherheit (nur die Bedingung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 621 bis 624 UGB (Seehandel, Frachtgeschäft: Kaplaken und Schiffahrtskosten, Beginn, Ende und Tage der Zeitfracht, Pfandrecht des Verfrachters mit dreißig Tagen, Verweis auf § 366 Abs 3, Auslieferung bei Streit) | `nebenforderung_621_gdw`, `kosten_621_gdw`, `zeitfrachtbeginn_622`, `zeitfrachttage_beispiele`, `pfandrecht_623_gdw`, `dreissigtage_623_beispiele`, `verweis_366_623`, `hinterlegung_624_gdw`

namespace AustrianLawLean.UGB.ZeitfrachtPfandrechtVerfrachter

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion Ende argKalender)
open AustrianLawLean.UGB.Schiffer (nurJa)
open AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz (Kostentraeger)

/-! ## § 621: Nebenforderungen und Kosten der Schiffahrt -/

/-- § 621 Abs 1: Außer der Fracht können Kaplaken, Prämien und dergleichen nicht gefordert werden, sofern sie nicht ausbedungen sind: Die Forderung ist ausgeschlossen (`ja`), wenn sie feststehend nicht ausbedungen ist; ist sie ausbedungen, schließt Abs 1 sie nicht aus (`nein`).
    @key p621/abs1 -/
def nebenforderungAusgeschlossen (ausbedungen : Wertung) : Wertung := Wertung.nicht ausbedungen

/-- Die Kosten, von denen § 621 Abs 2 und 3 sprechen. -/
inductive Kostenart where
  /-- Gewöhnliche und ungewöhnliche Kosten der Schiffahrt (Lotsengeld, Hafengeld, Leuchtfeuergeld, Schlepplohn, Quarantänegelder, Auseisungskosten und dergleichen). -/
  | schifffahrt
  /-- Ein Fall der großen Haverei. -/
  | grosseHaverei
  /-- Kosten zur Erhaltung, Bergung und Rettung der Ladung. -/
  | erhaltungBergungRettung
  deriving DecidableEq, Repr

/-- § 621 Abs 2 und 3: Die Kosten der Schiffahrt fallen in Ermangelung einer entgegenstehenden Abrede dem Verfrachter allein zur Last, auch wenn er zu den Maßregeln nicht verpflichtet war; bei Abrede bestimmt sie den Träger. Für die große Haverei und für die Aufwendungen zur Erhaltung, Bergung und Rettung der Ladung sagt Abs 2 nichts (Abs 3).
    @key p621/abs2, p621/abs3 -/
def kostentraegerSchifffahrt (art : Kostenart) (entgegenstehendeAbrede : Wertung) : Kostentraeger :=
  match art with
  | .schifffahrt =>
    match entgegenstehendeAbrede with
    | .nein => .verfrachter
    | .ja => .anderesBestimmt
    | .offen => .offen
  | .grosseHaverei | .erhaltungBergungRettung => .offen

theorem nebenforderung_621_gdw (a : Wertung) :
    (nebenforderungAusgeschlossen a = .ja ↔ a = .nein) ∧ (nebenforderungAusgeschlossen a = .nein ↔ a = .ja) := by
  cases a <;> decide

theorem kosten_621_gdw (k : Kostenart) (a : Wertung) :
    (kostentraegerSchifffahrt k a = .verfrachter ↔ k = .schifffahrt ∧ a = .nein) ∧
    (kostentraegerSchifffahrt k a = .anderesBestimmt ↔ k = .schifffahrt ∧ a = .ja) ∧
    kostentraegerSchifffahrt k a ≠ .befrachter := by
  cases k <;> cases a <;> decide

/-! ## § 622: Zeitfracht -/

/-- § 622 Abs 1 ohne die Regel des Abs 2: der Tag, der auf den Tag der Anzeige folgt; bei einer Reise in Ballast der Tag des Antritts, wenn die Anzeige am Tag vor dem Antritt noch nicht erfolgt ist. Ohne Anzeige (außer bei Ballast mit Antritt) und bei Ballast ohne bekannten Antritt ist kein Tag bestimmt. -/
def beginnNachAnzeige (ballast : Bool) (anzeige antritt : Option Datum) : Option Datum :=
  if ballast then
    antritt.map fun d =>
      match anzeige with
      | some a => if Datum.lt a d then Datum.plusTage a 1 else d
      | none => d
  else anzeige.map fun a => Datum.plusTage a 1

/-- § 622 Abs 1 und 2: Der Beginn der Zeitfracht. Ist Liegegeld oder Überliegezeit bedungen, beginnt sie erst mit dem Tag des Antritts der Reise; sonst gilt Abs 1. Bei einer anderen Abrede gibt das Gesetz keinen Tag (`none`). Ist offen, ob Liegegeld oder Überliegezeit bedungen ist, gilt der Tag nur, wenn beide Lesarten übereinstimmen. Daten vor 1600 werden nicht gerechnet.
    @key p622/abs1, p622/abs2 -/
def zeitfrachtBeginn (andereAbrede liegegeldOderUeberliegezeitBedungen : Wertung) (ballast : Bool) (anzeige antritt : Option Datum) : Option Datum :=
  if andereAbrede ≠ .nein ∨ anzeige.any (fun a => a.jahr < 1600) ∨ antritt.any (fun a => a.jahr < 1600) then none
  else
    match liegegeldOderUeberliegezeitBedungen with
    | .ja => antritt
    | .nein => beginnNachAnzeige ballast anzeige antritt
    | .offen => if antritt = beginnNachAnzeige ballast anzeige antritt then antritt else none

/-- § 622 Abs 1 bis 3 mit § 637 Abs 2 und § 638 Satz 2: Die Tage der Zeitfracht vom Tag des Beginns bis einschließlich des Tags der vollendeten Löschung, ohne die Tage einer Verfügung von hoher Hand und ohne die Tage einer abgewarteten Ausbesserung. Kein Wert, wenn die Löschung vor dem Beginn endet, ein Datum vor 1600 liegt oder mehr Tage abzuziehen wären, als gezählt werden.
    @key p622/abs3, p637/abs2, p638/t1/satz2 -/
def zeitfrachtTage (beginn loeschungVollendet : Datum) (tageHoheitlicherVerfuegung tageAusbesserung : Nat) : Option Nat :=
  if beginn.jahr < 1600 ∨ Datum.lt loeschungVollendet beginn then none
  else
    let n := loeschungVollendet.toTag - beginn.toTag + 1
    if n < tageHoheitlicherVerfuegung + tageAusbesserung then none
    else some (n - (tageHoheitlicherVerfuegung + tageAusbesserung))

/-- Wodurch die Reise verzögert oder unterbrochen ist (§ 622 Abs 4 mit §§ 637, 638). -/
inductive Verzoegerungsgrund where
  | verfuegungVonHoherHand
  | abgewarteteAusbesserung
  | sonstiger
  deriving DecidableEq, Repr

/-- § 622 Abs 4: Wird die Reise ohne Verschulden des Verfrachters verzögert oder unterbrochen, ist die Zeitfracht für die Zwischenzeit fortzuentrichten (`ja`), jedoch unbeschadet der §§ 637 und 638: bei Verfügung von hoher Hand und bei abgewarteter Ausbesserung nicht (`nein`). Bei Verschulden sagt Abs 4 nichts (`offen`).
    @key p622/abs4, p637/abs2, p638/t1/satz2 -/
def zeitfrachtFuerZwischenzeit (grund : Verzoegerungsgrund) (ohneVerschuldenDesVerfrachters : Wertung) : Wertung :=
  match grund with
  | .verfuegungVonHoherHand | .abgewarteteAusbesserung => .nein
  | .sonstiger => nurJa ohneVerschuldenDesVerfrachters

/-- **Befund (§ 622 Abs 1 und 2):** Ohne andere Abrede und ohne Liegegeld und Überliegezeit gilt Abs 1; mit Liegegeld oder Überliegezeit der Tag des Antritts, ob die Reise in Ballast geht oder nicht. -/
theorem zeitfrachtbeginn_622 (b : Bool) (a d : Datum) (ha : ¬ a.jahr < 1600) (hd : ¬ d.jahr < 1600) :
    zeitfrachtBeginn .nein .ja b (some a) (some d) = some d ∧
    zeitfrachtBeginn .nein .nein false (some a) (some d) = some (Datum.plusTage a 1) ∧
    zeitfrachtBeginn .ja .ja b (some a) (some d) = none ∧ zeitfrachtBeginn .offen .nein b (some a) (some d) = none := by
  simp [zeitfrachtBeginn, beginnNachAnzeige, ha, hd]

/-- **Befund (§ 622 Abs 1 und 2, Daten):** Ballast: Anzeige am Vortag des Antritts gibt den Tag des Antritts, Anzeige früher den Tag danach, keine oder spätere Anzeige den Tag des Antritts. -/
theorem zeitfrachtbeginn_622_beispiele :
    zeitfrachtBeginn .nein .nein true (some ⟨2026, 3, 9⟩) (some ⟨2026, 3, 10⟩) = some ⟨2026, 3, 10⟩ ∧
    zeitfrachtBeginn .nein .nein true (some ⟨2026, 3, 5⟩) (some ⟨2026, 3, 10⟩) = some ⟨2026, 3, 6⟩ ∧
    zeitfrachtBeginn .nein .nein true (some ⟨2026, 3, 10⟩) (some ⟨2026, 3, 10⟩) = some ⟨2026, 3, 10⟩ ∧
    zeitfrachtBeginn .nein .nein true none (some ⟨2026, 3, 10⟩) = some ⟨2026, 3, 10⟩ ∧
    zeitfrachtBeginn .nein .nein true (some ⟨2026, 3, 9⟩) none = none ∧
    zeitfrachtBeginn .nein .nein false none (some ⟨2026, 3, 10⟩) = none ∧
    zeitfrachtBeginn .nein .offen false (some ⟨2026, 3, 9⟩) (some ⟨2026, 3, 10⟩) = some ⟨2026, 3, 10⟩ ∧
    zeitfrachtBeginn .nein .offen false (some ⟨2026, 3, 5⟩) (some ⟨2026, 3, 10⟩) = none ∧
    zeitfrachtBeginn .nein .ja false (some ⟨1999, 3, 5⟩) (some ⟨2026, 3, 10⟩) = some ⟨2026, 3, 10⟩ ∧
    zeitfrachtBeginn .nein .ja false (some ⟨1599, 3, 5⟩) (some ⟨2026, 3, 10⟩) = none ∧
    zeitfrachtBeginn .nein .offen false none (some ⟨2026, 3, 10⟩) = none := by decide +kernel

theorem zeitfrachttage_beispiele :
    zeitfrachtTage ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ 0 0 = some 1 ∧ zeitfrachtTage ⟨2026, 3, 10⟩ ⟨2026, 3, 19⟩ 0 0 = some 10 ∧
    zeitfrachtTage ⟨2026, 3, 10⟩ ⟨2026, 3, 19⟩ 3 2 = some 5 ∧ zeitfrachtTage ⟨2026, 3, 10⟩ ⟨2026, 3, 19⟩ 6 4 = some 0 ∧
    zeitfrachtTage ⟨2026, 3, 10⟩ ⟨2026, 3, 19⟩ 7 4 = none ∧ zeitfrachtTage ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ 0 0 = none ∧
    zeitfrachtTage ⟨1599, 3, 10⟩ ⟨2026, 3, 9⟩ 0 0 = none ∧ zeitfrachtTage ⟨1999, 12, 31⟩ ⟨2000, 1, 1⟩ 0 0 = some 2 ∧ zeitfrachtTage ⟨2000, 1, 1⟩ ⟨2000, 1, 2⟩ 0 0 = some 2 ∧
    zeitfrachtFuerZwischenzeit .sonstiger .ja = .ja ∧ zeitfrachtFuerZwischenzeit .sonstiger .nein = .offen ∧
    zeitfrachtFuerZwischenzeit .verfuegungVonHoherHand .ja = .nein ∧ zeitfrachtFuerZwischenzeit .abgewarteteAusbesserung .ja = .nein := by decide +kernel

/-! ## § 623: Pfandrecht des Verfrachters -/

/-- Forderungen, nach deren Sicherung gefragt wird: die im § 614 erwähnten oder eine andere. -/
inductive Forderung623 where
  | fracht
  | nebengebuehren
  | liegegeld
  | zoelleUndAuslagen
  | sonstige
  deriving DecidableEq, Repr

/-- § 623 Abs 1: Der Verfrachter hat wegen der im § 614 erwähnten Forderungen ein Pfandrecht an den Gütern: Für Fracht, Nebengebühren, Liegegeld, Zölle und Auslagen ist es gegeben (`ja`); für andere Forderungen sagt der Satz nichts (`offen`).
    @key p623/abs1 -/
def forderungGesichert (f : Forderung623) : Wertung :=
  match f with
  | .sonstige => .offen
  | _ => .ja

/-- § 623 Abs 2 erster Halbsatz: Das Pfandrecht besteht, solange die Güter zurückbehalten oder hinterlegt sind (`ja`); sonst sagt dieser Halbsatz nichts (`offen`).
    @key p623/abs2 -/
def pfandrechtVorAblieferung (zurueckbehalten hinterlegt : Wertung) : Wertung :=
  nurJa (Wertung.oder zurueckbehalten hinterlegt)

/-- Das Ende der dreißig Tage nach der Beendigung der Ablieferung; die gerichtliche Geltendmachung ist eine Handlung, ein freier letzter Tag rückt nach der Voreinstellung des Zivilrechts.
    @key p623/abs2 -/
def dreissigTageEnde (beendigung : Datum) : Ende :=
  Fristfunktion.zivilrecht.ende (argKalender .offen) (Datum.plusTage beendigung 30).toTag

/-- § 623 Abs 2 zweiter Halbsatz: Das Pfandrecht dauert nach der Ablieferung fort, sofern es binnen dreißig Tagen nach deren Beendigung gerichtlich geltend gemacht wird und das Gut noch im Besitz des Empfängers ist. Ohne Geltendmachung ist es erloschen, sobald die Frist am `stichtag` abgelaufen ist, und `offen`, solange sie läuft. Daten vor 2000 werden nicht gerechnet: Die Frist rückt am freien Tag, und die Regeln dafür sind für diese Zeit nicht belegt.
    @key p623/abs2 -/
def pfandrechtNachAblieferung (beendigung stichtag : Datum) (geltendGemachtAm : Option Datum) (gutImBesitzDesEmpfaengers : Wertung) : Wertung :=
  if beendigung.jahr < 2000 ∨ stichtag.jahr < 2000 ∨ geltendGemachtAm.any (fun t => t.jahr < 2000) then .offen
  else
    let gericht : Wertung :=
      match geltendGemachtAm with
      | some t => (dreissigTageEnde beendigung).rechtzeitig t.toTag
      | none => if (dreissigTageEnde beendigung).rechtzeitig stichtag.toTag = .nein then .nein else .offen
    Wertung.und gericht gutImBesitzDesEmpfaengers

/-- Die Bestimmung, aus der der Verweis des § 623 Abs 3 auf § 366 Abs 3 seinen Inhalt erhält. -/
inductive Gleichstellungsnorm where
  /-- § 366 Abs 3 in der Fassung bis 31. Dezember 2006. -/
  | paragraph366Abs3AlteFassung
  /-- § 367 in der Fassung des Handelsrechts-Änderungsgesetzes. -/
  | paragraph367
  deriving DecidableEq, Repr

/-- § 623 Abs 3 (Verweis auf § 366 Abs 3): Ob das gesetzliche Pfandrecht des Verfrachters beim Schutz des guten Glaubens einem durch Vertrag erworbenen gleichsteht (erster Wert) und nach welcher Bestimmung (zweiter Wert). Maßgeblich ist der Tag des Vertragsabschlusses (§ 907 Abs 18): bis 31. Dezember 2006 § 366 Abs 3 alter Fassung, danach § 367. Das beruht auf der Lesart, dass Art. XXX Abs 2 des Handelsrechts-Änderungsgesetzes auch Verweise innerhalb des UGB erfasst.
    @key p623/abs3 -/
def gutglaubensGleichstellung (vertragsabschluss : Datum) : Wertung × Gleichstellungsnorm :=
  if Datum.lt vertragsabschluss ⟨2007, 1, 1⟩ then (.ja, .paragraph366Abs3AlteFassung) else (.ja, .paragraph367)

/-- **Befund (§ 623 Abs 3):** Die Wochenfrist des § 368 gilt nach dem Verweis wie für den Frachtführer; beim guten Glauben steht das Pfandrecht einem vertraglichen gleich, bei Vertragsabschluss bis 2006 nach § 366 Abs 3 alter Fassung, ab 2007 nach § 367.
    @key p623/abs3 -/
theorem verweis_366_623 (b : Bool) :
    AustrianLawLean.UGB.WertpapierePfandrecht.wartefristGesetzlichesPfandrecht .frachtfuehrer true b = some .eineWoche ∧
    AustrianLawLean.UGB.WertpapierePfandrecht.gleichgestelltBeimGutenGlauben .frachtfuehrer = some true ∧
    gutglaubensGleichstellung ⟨2006, 12, 31⟩ = (.ja, .paragraph366Abs3AlteFassung) ∧
    gutglaubensGleichstellung ⟨2007, 1, 1⟩ = (.ja, .paragraph367) := by
  cases b <;> decide

/-- Wem die Androhung des Pfandverkaufs und die Benachrichtigungen zugehen. -/
inductive Adressat623 where
  | empfaenger
  | absender
  deriving DecidableEq, Repr

/-- § 623 Abs 4: Adressat der Androhung des Pfandverkaufs und der Benachrichtigungen ist der Empfänger; ist er nicht zu ermitteln oder verweigert er die Annahme des Gutes, der Absender. Ist offen, ob einer der beiden Fälle vorliegt, ist kein Adressat bestimmt (`none`).
    @key p623/abs4/satz1, p623/abs4/satz2 -/
def adressatDerAndrohung623 (empfaengerNichtZuErmitteln annahmeVerweigert : Wertung) : Option Adressat623 :=
  match Wertung.oder empfaengerNichtZuErmitteln annahmeVerweigert with
  | .ja => some .absender
  | .nein => some .empfaenger
  | .offen => none

/-- **Befund (§ 623 Abs 4):** An den Absender geht die Androhung genau dann, wenn der Empfänger nicht zu ermitteln ist oder die Annahme verweigert; an den Empfänger genau dann, wenn beides feststehend nicht zutrifft. -/
theorem adressat_623 (a b : Wertung) :
    (adressatDerAndrohung623 a b = some .absender ↔ a = .ja ∨ b = .ja) ∧
    (adressatDerAndrohung623 a b = some .empfaenger ↔ a = .nein ∧ b = .nein) := by
  cases a <;> cases b <;> decide

/-- **Befund (§ 623 Abs 1 und 2):** Gesichert sind die Forderungen des § 614; vor der Ablieferung genügt Zurückbehaltung oder Hinterlegung; nach der Ablieferung fehlt das Pfandrecht, wenn das Gut nicht mehr beim Empfänger ist. -/
theorem pfandrecht_623_gdw (f : Forderung623) (z h : Wertung) (b s : Datum) (g : Option Datum) (hb : ¬ b.jahr < 2000) (hs : ¬ s.jahr < 2000)
    (hg : g.any (fun t => t.jahr < 2000) = false) :
    (forderungGesichert f = .ja ↔ f ≠ .sonstige) ∧ forderungGesichert f ≠ .nein ∧
    (pfandrechtVorAblieferung z h = .ja ↔ z = .ja ∨ h = .ja) ∧ pfandrechtVorAblieferung z h ≠ .nein ∧
    pfandrechtNachAblieferung b s g .nein = .nein := by
  refine ⟨by cases f <;> decide, by cases f <;> decide, by cases z <;> cases h <;> decide, by cases z <;> cases h <;> decide, ?_⟩
  have hund : ∀ w : Wertung, Wertung.und w .nein = .nein := by intro w; cases w <;> rfl
  simp only [pfandrechtNachAblieferung, hb, hs, hg, Bool.false_eq_true, or_self, ite_false]
  exact hund _

/-- **Befund (§ 623 Abs 2, Daten):** Der dreißigste Tag ist noch rechtzeitig; fällt er auf einen Sonntag, rückt er auf den Montag; ohne Klage ist das Pfandrecht nach Ablauf erloschen und vorher `offen`. -/
theorem dreissigtage_623_beispiele :
    pfandrechtNachAblieferung ⟨2026, 3, 2⟩ ⟨2026, 5, 1⟩ (some ⟨2026, 4, 1⟩) .ja = .ja ∧
    pfandrechtNachAblieferung ⟨2026, 3, 2⟩ ⟨2026, 5, 1⟩ (some ⟨2026, 4, 2⟩) .ja = .nein ∧
    pfandrechtNachAblieferung ⟨2026, 4, 17⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 5, 18⟩) .ja = .ja ∧
    pfandrechtNachAblieferung ⟨2026, 4, 17⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 5, 19⟩) .ja = .nein ∧
    pfandrechtNachAblieferung ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ none .ja = .offen ∧
    pfandrechtNachAblieferung ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ none .ja = .nein ∧
    pfandrechtNachAblieferung ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ none .nein = .nein ∧
    pfandrechtNachAblieferung ⟨1999, 3, 2⟩ ⟨2026, 3, 20⟩ none .ja = .offen ∧
    pfandrechtNachAblieferung ⟨2027, 2, 24⟩ ⟨2027, 5, 1⟩ (some ⟨2027, 3, 30⟩) .ja = .offen := by decide +kernel

/-! ## § 624: Streit über die Forderungen -/

/-- § 624 Abs 1: Bei Streit über die Forderungen ist der Verfrachter zur Auslieferung verpflichtet, sobald die streitige Summe öffentlich hinterlegt ist (`ja`); sonst sagt der Satz nichts (`offen`).
    @key p624/abs1 -/
def auslieferungBeiStreit (streitUeberForderungen oeffentlichHinterlegt : Wertung) : Wertung :=
  nurJa (Wertung.und streitUeberForderungen oeffentlichHinterlegt)

/-- § 624 Abs 2: Nach der Ablieferung ist der Verfrachter zur Erhebung der hinterlegten Summe gegen angemessene Sicherheitsleistung berechtigt (`ja`); sonst `offen`.
    @key p624/abs2 -/
def erhebungHinterlegterSumme (abgeliefert angemesseneSicherheit : Wertung) : Wertung :=
  nurJa (Wertung.und abgeliefert angemesseneSicherheit)

theorem hinterlegung_624_gdw (a b : Wertung) :
    (auslieferungBeiStreit a b = .ja ↔ a = .ja ∧ b = .ja) ∧ auslieferungBeiStreit a b ≠ .nein ∧
    (erhebungHinterlegterSumme a b = .ja ↔ a = .ja ∧ b = .ja) ∧ erhebungHinterlegterSumme a b ≠ .nein := by
  cases a <;> cases b <;> decide

end AustrianLawLean.UGB.ZeitfrachtPfandrechtVerfrachter
