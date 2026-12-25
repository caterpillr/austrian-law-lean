import AustrianLawLean.IO.Insolvenzgericht
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.IO.FristenFruehjahr2020

/-!
# Edikt, Zustellung, Anmerkung und Firmenbuch (§§ 74 bis 77a, 79 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 74 (`NOR40236933`), § 75 (`NOR40118456`), § 76 (`NOR40118457`), § 77 (`NOR40236934`), § 77a (`NOR40117935`), § 79 (`NOR40118460`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 252 (`NOR40194583`), § 256 (`NOR40194063`), § 257 (`NOR40194065`), § 260 (`NOR40194070`), § 273 (`NOR40118062`), § 278 (`NOR40194075`).

* **§ 74 Abs 1 und 2:** Die Eröffnung ist „durch ein Edikt öffentlich bekanntzumachen“. Es enthält unter anderem Datum, Gericht, Art des Verfahrens, Angaben zum Schuldner, den Insolvenzverwalter, „ob dem Schuldner die Eigenverwaltung zusteht“, die Frist für die Anmeldung der Forderungen samt „Belehrung über die Folgen einer Versäumung“ und die Termine.
* **§ 74 Abs 3:** Die erste Gläubigerversammlung ist „in der Regel nicht über 14 Tage“, die allgemeine Prüfungstagsatzung „in der Regel auf 60 bis 90 Tage nach der Eröffnung“ und die Anmeldungsfrist „in der Regel auf 14 Tage vor der allgemeinen Prüfungstagsatzung anzuordnen“.
* **§ 75:** Das Edikt bekommen jeder Insolvenzgläubiger, „dessen Anschrift bekannt ist“, die Organe der Belegschaft und, „wenn das Insolvenzverfahren vom Gerichtshof erster Instanz eröffnet wurde“, die Nationalbank; bei einem Unternehmer auch die gesetzlichen Interessenvertretungen.
* **§ 76:** Diese Vertretungen, das Sozialministeriumservice (im Gesetz: „Bundesamt für Soziales und Behindertenwesen“) und das Arbeitsmarktservice „können sich innerhalb dreier Wochen“ äußern.
* **§ 77:** Die Eröffnung wird „im öffentlichen Buche bei den Liegenschaften und Forderungen des Schuldners und erforderlichenfalls auch in den Schiffs- und Patentregistern sowie in den gegen den Schuldner aufgenommenen Pfändungsprotokollen“ angemerkt.
* **§ 77a Abs 1:** Ist „die Firma des Schuldners im Firmenbuch eingetragen“, veranlasst das Gericht sieben Arten von Eintragungen.
* **§ 77a Abs 2:** „Nach Ablauf von fünf Jahren ab Aufhebung des Insolvenzverfahrens oder nach einem beschlussmäßigen Ausschluss der Einsicht in die Insolvenzdatei“ sind die Eintragungen nach Z 1 bis 5 „auf Antrag des Schuldners zu löschen“.
* **§ 79:** Ist die Eröffnung „auf Grund eines Rekurses rechtskräftig abgeändert worden“, wird das ebenso bekannt gemacht; Anmerkungen, Eintragung in der Insolvenzdatei und alle Beschränkungen sind aufzuheben.
* **§ 257 Abs 2, § 260 Abs 1:** Die Folgen einer Zustellung treten „schon durch die öffentliche Bekanntmachung ein“. „Die Rekursfrist beträgt 14 Tage.“

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 74 0/2, § 75 0/3, § 76 0/10, § 77 0/10, § 77a 1/7, § 79 1/15; VwGH: § 74 2/2, § 77 0/5 (nicht ausgewertet). Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. 6 Ob 60/17t, 6 Ob 31/01d, 6 Ob 187/04z, 8 Ob 60/18h, 8 Ob 100/20v, 8 Ob 57/13k, 8 Ob 83/19t, 8 Ob 110/25x und 8 Ob 150/25d sind im Volltext gelesen.

* **OGH RS0065237** (zuletzt 2026; auch 8 Ob 60/18h): Die Rechtsmittelfrist beginnt »für alle Beteiligten mit dessen öffentlicher Bekanntmachung zu laufen, unabhängig davon, ob und wann die Zustellung an die Beteiligten selbst erfolgt ist«.
* **OGH 8 Ob 100/20v, RS0133822** (2021): Das gilt auch, wenn jemand den Beschluss schon vor der Bekanntmachung bekommen hat; die Frist läuft auch dann erst ab der Bekanntmachung.
* **OGH 8 Ob 57/13k** (2013), **8 Ob 110/25x** (2025), **8 Ob 150/25d** (2025): Wurde die vorgeschriebene Bekanntmachung vergessen, ist jedenfalls rechtzeitig, wer binnen 14 Tagen ab der Zustellung an ihn Rekurs erhebt. In allen drei Fällen war das so. Ob die Zustellung die Frist überhaupt auslöst, ist nicht entschieden; 8 Ob 100/20v gibt den Streit im Schrifttum wieder und lässt ihn offen. Zur Rekursbeantwortung siehe `IO.InsolvenzRekurs`.
* **OGH 8 Ob 83/19t, RS0105980** (2019): Eine Zustellung auf dem falschen Weg ist nichtig, aber heilbar. Um eine versäumte Frist ging es dort nicht.
* **OGH RS0034769** (zuletzt 2026): Das Grundbuch ist ab der Eröffnung gesperrt, »unabhängig davon, ob dieses Ereignis angemerkt wurde«. Die Anmerkung nach § 77 schafft die Sperre also nicht.
* **OGH 6 Ob 60/17t, RS0131620** (2017): Die Liste des § 77a ist »taxativ«; sie gilt nicht, wenn nur ein Gesellschafter insolvent ist.
* **OGH 6 Ob 31/01d, RS0114853** (zur KO, zuletzt 2004): Die Löschung nach fünf Jahren gilt auch für alte Verfahren.
* **OGH 6 Ob 187/04z, RS0119407** (zur KO, zuletzt 2005): Wird die Gesellschaft mit nachgewiesenem Vermögen fortgesetzt, ist auch die Eintragung nach Z 6 (keine Eröffnung mangels Vermögens) »in analoger Anwendung« zu löschen; die fünf Jahre laufen dann ab der Eintragung der Fortsetzung. Der Fortsetzungsbeschluss selbst bleibt. Gelöschte Daten sind im Firmenbuch weiter historisch abfragbar.
* **OGH RS0118048** (zuletzt 2026): Hebt das Rekursgericht die Eröffnung nur auf und verweist zurück, bleiben die Wirkungen aufrecht, bis eine »rechtskräftige Abweisung« vorliegt.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP zu § 77a Abs 2: Nach Erfüllung eines Sanierungs- oder Zahlungsplans soll der Schuldner ‚eine frühere Löschung aus dem Firmenbuch‘ erreichen können; das ‚setzt einen Beschluss nach § 256 Abs. 3 voraus‘.

## Befunde

* **Wer auf den Brief vom Gericht wartet, versäumt die Frist** (`io_rekursfrist_ab_bekanntmachung`): Die 14 Tage laufen ab der Veröffentlichung in der Insolvenzdatei, auch für den, der keine Zustellung bekommt.
* **Hat das Gericht die Bekanntmachung vergessen, zählt trotzdem besser der Brief** (`io_rekursfrist_ohne_bekanntmachung`): Nur 14 Tage ab der Zustellung sind sicher.
* **Der Eintrag im Firmenbuch verschwindet nicht von selbst** (`io_firmenbuch_loeschung`): Man muss die Löschung beantragen.
* **Wer den Plan erfüllt, muss nicht fünf Jahre warten** (`io_firmenbuch_loeschung`), braucht aber zuerst einen Beschluss, dass die Insolvenzdatei keine Einsicht mehr gibt.
* **Ein gewonnener Rekurs beendet das Verfahren nicht immer** (`io_erfolg_im_rekurs`): Bei einer Zurückverweisung läuft es vorerst weiter.

## Auslegung

* **„in der Regel“** (§ 74 Abs 3): Die Funktion prüft nur, ob die Termine im üblichen Rahmen liegen. Andere Termine sind nicht unwirksam.
* **Angaben zum Schuldner:** § 74 Abs 2 Z 4 und 5 nennen Gesellschaften und Menschen, nicht die Verlassenschaft. Für sie verlangt das Modell keine der beiden Angaben.
* **Drei Wochen** (§ 76): Der Text sagt nicht, ab wann sie laufen; naheliegend ist die Zustellung des Edikts nach § 75. Der Beginn ist Eingabe. Das Gericht kann auch eine spätere Äußerung verwerten; `rechtzeitig` sagt nur, ob die Frist eingehalten ist.
* **Fristen für den Rekurs und die Äußerung:** mit der Verschiebung nach § 126 Abs 2 ZPO (§ 252 IO, `ZPO.Bevollmaechtigte34.tagesfristEnde`); der Tag der Bekanntmachung zählt nicht mit.
* **Vorgeschriebene Bekanntmachung vergessen** (§ 257 Abs 2): Der Satz regelt nur die unterbliebene Zustellung. Eine Lesart: Es läuft keine Frist, bis die Bekanntmachung nachgeholt ist. Die andere: Die Zustellung heilt den Fehler, und die 14 Tage laufen ab ihr. Nach dem 14. Tag ist das Ergebnis deshalb `offen`.
* **Fünf Jahre** (§ 77a Abs 2): bloßer Zeitablauf; am Tag, der dem Tag der Aufhebung entspricht, sind sie noch nicht um. Der Antrag kann am nächsten Tag gestellt werden, auch wenn der letzte Tag ein Sonntag war. Gegenlesart: § 126 Abs 2 ZPO.
* **Löschung nach Erfolg im Rekurs** (§ 77a Abs 2 Satz 1 mit § 79): „dieser Eintragungen“ ist auf alle Eintragungen bezogen, weil § 79 alle Folgen der Eröffnung beseitigen will. Gegenlesart: nur jene nach Z 3 bis 5, die der Satz zuvor nennt.
* **Zurückweisung wegen Unzuständigkeit nach § 63** (Z 7): Abs 2 erfasst sie nicht, Rechtsprechung dazu ist nicht gefunden: `nichtGeregelt`.

## Zeitlicher Bereich

* **§ 74 Abs 2:** Die Liste gilt für Verfahren, die nach dem 25. Juni 2017 eröffnet werden (§ 278 Abs 1); davor galt eine kürzere (`NOR40117934`), die Funktion gibt dann `none`.
* **§ 77a Abs 2 letzter Satz:** Der Ausschluss der Einsicht zählt nur, wenn er nach dem 30. Juni 2010 beantragt wurde (§ 273 Abs 6).
* Die übrigen Regeln gelten so für Verfahren ab 1. Juli 2010; davor galt die Konkursordnung. Die Funktionen kennen diesen Stichtag nicht.

**Frühjahr 2020:** Rekurs und Äußerung rechnen über `IO.FristenFruehjahr2020.tagesfristEnde`: In Insolvenzverfahren gilt die Unterbrechung des § 1 1. COVID-19-JuBG nicht; eine davon erfasste Frist läuft ab der Kundmachung des 2. COVID-19-JuBG am 4. April 2020 neu (§ 7 Abs 1 2. COVID-19-JuBG, `NOR40222511`).

## Nicht modelliert

* Inhalt der Äußerungen (§ 76), Verfahren vor dem Firmenbuchgericht, Einsicht in die Insolvenzdatei (§ 256), Beginn der Wirkungen der Eröffnung (§ 2, `IO.WirkungEroeffnung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 74, 75, 76, 77, 77a, 79 IO (Edikt, Zustellung, Anmerkung, Firmenbuch, Erfolg im Rekurs), OGH 6 Ob 60/17t, 6 Ob 187/04z, RS0065237, RS0118048 | `io_edikt_vollstaendig`, `io_edikt_termine`, `io_edikt_zustellen`, `io_rekursfrist_ab_bekanntmachung`, `io_rekursfrist_ohne_bekanntmachung`, `io_aeusserung_drei_wochen`, `io_anmerkung_register`, `io_firmenbuch_eintragung`, `io_firmenbuch_loeschung`, `io_erfolg_im_rekurs`

namespace AustrianLawLean.IO.Bekanntmachung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Eroeffnungsantrag (Rechtsform)
open AustrianLawLean.IO.Insolvenzgericht (Gericht)
open AustrianLawLean.IO.FristenFruehjahr2020 (tagesfristEnde)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Das Edikt (§ 74) -/

/-- Angaben im Edikt. -/
inductive Angabe where
  /-- Z 1: Tag der Eröffnung. -/
  | datum
  /-- Z 2: Gericht und Aktenzeichen. -/
  | gericht
  /-- Z 3: Konkurs- oder Sanierungsverfahren. -/
  | verfahrensart
  /-- Z 4: Firma, Firmenbuchnummer oder ZVR-Zahl, Sitz, Anschriften. -/
  | gesellschaft
  /-- Z 5: Name, Anschriften, Geburtsdatum. -/
  | mensch
  /-- Z 6: Name und Kontakt des Insolvenzverwalters. -/
  | verwalter
  /-- Z 6: wer eine als Verwalter bestellte juristische Person vertritt. -/
  | vertreterDesVerwalters
  /-- Z 6: ob der Schuldner die Eigenverwaltung hat. -/
  | eigenverwaltung
  /-- Z 7: erste Gläubigerversammlung. -/
  | glaeubigerversammlung
  /-- Z 8: Frist und Aufforderung zur Anmeldung. -/
  | anmeldungsfrist
  /-- Z 9: Aufforderung an Aussonderungs- und Absonderungsberechtigte an Einkünften. -/
  | aussonderung
  /-- Z 10: Belehrung über die Folgen einer versäumten Frist. -/
  | belehrung
  /-- Z 11: allgemeine Prüfungstagsatzung. -/
  | pruefungstagsatzung
  deriving DecidableEq, Repr

/-- § 74 Abs 1 und 2: Welche Angaben braucht das Edikt? `verwalter`: `none`, wenn keiner bestellt ist; sonst, ob es eine juristische Person ist.
    * @key p74/abs2/satz1
    * @key p74/abs2/z1
    * @key p74/abs2/z2
    * @key p74/abs2/z3
    * @key p74/abs2/z4
    * @key p74/abs2/z5
    * @key p74/abs2/z6
    * @key p74/abs2/z7
    * @key p74/abs2/z8
    * @key p74/abs2/z9
    * @key p74/abs2/z10
    * @key p74/abs2/z11 -/
def erforderlich (schuldner : Rechtsform) (verwalter : Option Bool) : List Angabe :=
  [.datum, .gericht, .verfahrensart]
    ++ (match schuldner with
      | .natuerlichePerson => [.mensch]
      | .personengesellschaft _ | .juristischePerson => [.gesellschaft]
      | .verlassenschaft => [])
    ++ (match verwalter with
      | none => []
      | some false => [.verwalter]
      | some true => [.verwalter, .vertreterDesVerwalters])
    ++ [.eigenverwaltung, .glaeubigerversammlung, .anmeldungsfrist, .aussonderung, .belehrung, .pruefungstagsatzung]

/-- § 74 Abs 1 und 2 mit § 278 Abs 1: Was fehlt im Edikt? `none`: Das Verfahren wurde vor dem 26. Juni 2017 eröffnet, für das eine andere Liste galt.
    * @key p74/abs1 -/
def fehlend (eroeffnung : Datum) (schuldner : Rechtsform) (verwalter : Option Bool) (enthalten : List Angabe) : Option (List Angabe) :=
  if Datum.le eroeffnung ⟨2017, 6, 25⟩ then none
  else some ((erforderlich schuldner verwalter).filter (fun a => !enthalten.contains a))

/-- Ein Edikt ohne Belehrung und Verfahrensart ist unvollständig. Beim Menschen, bei der Gesellschaft und mit einer juristischen Person als Verwalter sind verschiedene Angaben nötig. -/
theorem io_edikt_vollstaendig :
    fehlend ⟨2027, 3, 1⟩ .natuerlichePerson none [.datum, .gericht, .mensch, .eigenverwaltung, .glaeubigerversammlung, .anmeldungsfrist, .aussonderung, .pruefungstagsatzung] = some [.verfahrensart, .belehrung] ∧
    fehlend ⟨2017, 6, 26⟩ .juristischePerson (some true) [] = some [.datum, .gericht, .verfahrensart, .gesellschaft, .verwalter, .vertreterDesVerwalters, .eigenverwaltung, .glaeubigerversammlung, .anmeldungsfrist, .aussonderung, .belehrung, .pruefungstagsatzung] ∧
    fehlend ⟨2017, 6, 25⟩ .juristischePerson (some true) [] = none ∧
    erforderlich (.personengesellschaft true) (some false) = [.datum, .gericht, .verfahrensart, .gesellschaft, .verwalter, .eigenverwaltung, .glaeubigerversammlung, .anmeldungsfrist, .aussonderung, .belehrung, .pruefungstagsatzung] ∧
    erforderlich .verlassenschaft none = [.datum, .gericht, .verfahrensart, .eigenverwaltung, .glaeubigerversammlung, .anmeldungsfrist, .aussonderung, .belehrung, .pruefungstagsatzung] := by
  decide

/-- Liegen die Termine im üblichen Rahmen? -/
structure Terminpruefung where
  /-- Erste Gläubigerversammlung höchstens 14 Tage nach der Eröffnung. -/
  versammlung : Bool
  /-- Prüfungstagsatzung 60 bis 90 Tage nach der Eröffnung. -/
  pruefung : Bool
  /-- Anmeldungsfrist endet 14 Tage vor der Prüfungstagsatzung. -/
  anmeldung : Bool
  deriving DecidableEq, Repr

/-- § 74 Abs 3: Prüfung der Termine; „in der Regel“, Ausnahmen sind erlaubt.
    * @key p74/abs3 -/
def termine (eroeffnung versammlung pruefung anmeldungsfrist : Datum) : Terminpruefung :=
  let e := eroeffnung.toTag
  { versammlung := decide (e ≤ versammlung.toTag ∧ versammlung.toTag ≤ e + 14)
    pruefung := decide (e + 60 ≤ pruefung.toTag ∧ pruefung.toTag ≤ e + 90)
    anmeldung := decide (anmeldungsfrist.toTag + 14 = pruefung.toTag) }

/-- Eröffnung am 1. März 2027: Versammlung bis 15. März, Prüfungstagsatzung vom 30. April bis 30. Mai. -/
theorem io_edikt_termine :
    termine ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ ⟨2027, 4, 30⟩ ⟨2027, 4, 16⟩ = ⟨true, true, true⟩ ∧ termine ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ ⟨2027, 4, 29⟩ ⟨2027, 4, 16⟩ = ⟨false, false, false⟩ ∧
    termine ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 5, 30⟩ ⟨2027, 5, 16⟩ = ⟨true, true, true⟩ ∧ termine ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ ⟨2027, 5, 31⟩ ⟨2027, 5, 16⟩ = ⟨false, false, false⟩ := by
  decide +kernel

/-! ## Zustellung und Rekursfrist (§§ 75, 76) -/

/-- Wer eine Ausfertigung des Edikts bekommen könnte. -/
inductive Empfaenger where
  /-- Ein Insolvenzgläubiger; ob dem Gericht seine Anschrift bekannt ist. -/
  | glaeubiger (anschriftBekannt : Bool)
  /-- Ein im Unternehmen errichtetes Organ der Belegschaft, etwa der Betriebsrat. -/
  | belegschaftsorgan
  /-- Die Oesterreichische Nationalbank. -/
  | nationalbank
  /-- Die gesetzliche Interessenvertretung des Schuldners oder seiner Arbeitnehmer, etwa Wirtschaftskammer und Arbeiterkammer. -/
  | interessenvertretung
  deriving DecidableEq, Repr

/-- § 75: Ist diesem Empfänger das Edikt zuzustellen? `gericht`: das Gericht, das eröffnet hat. `unternehmer`: Der Schuldner ist Unternehmer.
    * @key p75/abs1/satz1
    * @key p75/abs1/z1
    * @key p75/abs1/z2
    * @key p75/abs1/z3
    * @key p75/abs2/satz1
    * @nicht-modelliert p75/abs2/satz2: Vermögensverzeichnis und Bilanz als Beilage. -/
def zustellen (gericht : Gericht) (unternehmer : Bool) : Empfaenger → Ausgang
  | .glaeubiger anschriftBekannt => if anschriftBekannt then .besteht else .nichtGeregelt
  | .belegschaftsorgan => .besteht
  | .nationalbank => match gericht with
    | .bezirksgericht => .nichtGeregelt
    | .landesgericht | .handelsgerichtWien | .gerichtDerGesellschaft => .besteht
  | .interessenvertretung => if unternehmer then .besteht else .nichtGeregelt

/-- Das Verfahren über eine Gesellschaft läuft immer beim Gerichtshof; der Privatkonkurs beim Bezirksgericht geht nicht an die Nationalbank. -/
theorem io_edikt_zustellen :
    zustellen .landesgericht true (.glaeubiger true) = .besteht ∧ zustellen .landesgericht true (.glaeubiger false) = .nichtGeregelt ∧ zustellen .landesgericht true .belegschaftsorgan = .besteht ∧ zustellen .landesgericht true .nationalbank = .besteht ∧ zustellen .handelsgerichtWien true .nationalbank = .besteht ∧ zustellen .gerichtDerGesellschaft false .nationalbank = .besteht ∧
    zustellen .bezirksgericht false .nationalbank = .nichtGeregelt ∧ zustellen .bezirksgericht false .interessenvertretung = .nichtGeregelt ∧ zustellen .landesgericht true .interessenvertretung = .besteht := by
  decide

/-- § 260 Abs 1 mit § 257 Abs 2, RS0065237, RS0133822 und 8 Ob 57/13k: Ist der Rekurs rechtzeitig? `bekanntVorgeschrieben`: Der Beschluss ist öffentlich bekannt zu machen, wie die Eröffnung; dann zählt nur die Bekanntmachung, sonst nur die Zustellung an diese Person. `bekanntmachung`: Tag der Aufnahme in die Insolvenzdatei. `zugestellt`: Tag, an dem diese Person den Beschluss bekam. Wurde eine vorgeschriebene Bekanntmachung vergessen, ist nur gesichert, dass der Rekurs binnen 14 Tagen ab der Zustellung rechtzeitig ist; später ist es `offen`.
    * @key p257/abs2
    * @key p260/abs1 -/
def rekursRechtzeitig (bekanntVorgeschrieben : Bool) (bekanntmachung zugestellt : Option Datum) (rekurs : Datum) : Wertung :=
  let binnen14 := fun (b : Datum) => decide (rekurs.toTag ≤ tagesfristEnde (argKalender .offen) b.toTag 14)
  match bekanntVorgeschrieben, bekanntmachung, zugestellt with
  | true, some b, _ => .ofBool (binnen14 b)
  | true, none, some z => if binnen14 z then .ja else .offen
  | false, _, some z => .ofBool (binnen14 z)
  | _, _, none => .ja

/-- Bekannt gemacht am 1. März 2027: Der letzte Tag ist der 15. März, auch wenn der Brief erst am 10. März kam, schon am 20. Februar oder nie. Bekannt gemacht am 12. März: Die Frist endet am Karfreitag, 26. März, also am Dienstag, 30. März. -/
theorem io_rekursfrist_ab_bekanntmachung :
    let r := rekursRechtzeitig true
    r (some ⟨2027, 3, 1⟩) none ⟨2027, 3, 15⟩ = .ja ∧ r (some ⟨2027, 3, 1⟩) (some ⟨2027, 3, 10⟩) ⟨2027, 3, 16⟩ = .nein ∧ r (some ⟨2027, 3, 1⟩) (some ⟨2027, 2, 20⟩) ⟨2027, 3, 15⟩ = .ja ∧ r (some ⟨2027, 3, 12⟩) none ⟨2027, 3, 30⟩ = .ja ∧ r (some ⟨2027, 3, 12⟩) none ⟨2027, 3, 31⟩ = .nein := by
  decide +kernel

/-- Das Gericht hat die Bekanntmachung vergessen, der Brief kam am 10. März 2027: Bis 24. März ist der Rekurs sicher rechtzeitig, danach ist es offen. Kam gar nichts, läuft keine Frist. Ist keine Bekanntmachung vorgeschrieben, zählt der Brief. -/
theorem io_rekursfrist_ohne_bekanntmachung :
    rekursRechtzeitig true none (some ⟨2027, 3, 10⟩) ⟨2027, 3, 24⟩ = .ja ∧ rekursRechtzeitig true none (some ⟨2027, 3, 10⟩) ⟨2027, 3, 25⟩ = .offen ∧ rekursRechtzeitig true none none ⟨2027, 6, 1⟩ = .ja ∧
    rekursRechtzeitig false none (some ⟨2027, 3, 10⟩) ⟨2027, 3, 24⟩ = .ja ∧ rekursRechtzeitig false none (some ⟨2027, 3, 10⟩) ⟨2027, 3, 25⟩ = .nein ∧ rekursRechtzeitig false (some ⟨2027, 3, 1⟩) (some ⟨2027, 3, 10⟩) ⟨2027, 3, 24⟩ = .ja ∧ rekursRechtzeitig false none none ⟨2027, 6, 1⟩ = .ja := by
  decide +kernel

/-- § 76 Satz 1: Kam die Äußerung innerhalb von drei Wochen? `beginn`: Tag, ab dem die Frist läuft (siehe Kopf).
    * @key p76/t1/satz1
    * @nicht-modelliert p76/t1/satz2: Weiterleitung an Verwalter und Gläubigerausschuss.
    * @nicht-modelliert p76/t1/satz3: Zustellung an die Gläubiger auf Verlangen. -/
def aeusserungRechtzeitig (beginn aeusserung : Datum) : Bool := decide (aeusserung.toTag ≤ tagesfristEnde (argKalender .offen) beginn.toTag 21)

/-- Beginn am 2. März 2027: bis 23. März. -/
theorem io_aeusserung_drei_wochen :
    aeusserungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 23⟩ = true ∧ aeusserungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 24⟩ = false := by
  decide +kernel

/-! ## Grundbuch und andere Register (§ 77) -/

/-- Wo die Eröffnung angemerkt werden könnte. -/
inductive Register where
  /-- Im Grundbuch bei einer Liegenschaft oder bücherlichen Forderung des Schuldners. -/
  | grundbuch
  /-- Im Schiffsregister, im Patentregister oder in einem Pfändungsprotokoll; ob es dort nötig ist. -/
  | anderes (erforderlich : Wertung)
  deriving DecidableEq, Repr

/-- § 77: Hat das Gericht die Anmerkung zu veranlassen? Sie macht die Eröffnung nur sichtbar; gesperrt ist das Grundbuch schon ohne sie (RS0034769).
    * @key p77/t1 -/
def anmerken : Register → Ausgang
  | .grundbuch => .besteht
  | .anderes erforderlich => folgeWenn erforderlich

/-- Im Grundbuch immer, sonst wenn nötig. -/
theorem io_anmerkung_register :
    anmerken .grundbuch = .besteht ∧ anmerken (.anderes .ja) = .besteht ∧ anmerken (.anderes .nein) = .nichtGeregelt ∧ anmerken (.anderes .offen) = .offen := by
  decide

/-! ## Firmenbuch (§ 77a) -/

/-- Was ins Firmenbuch soll. -/
inductive Tatsache where
  /-- Z 1: Eröffnung, Wechsel der Verfahrensart, Entziehung der Eigenverwaltung. -/
  | eroeffnung
  /-- Z 2: Aufhebung des Verfahrens; ob nur, weil der Rekurs gegen die Eröffnung Erfolg hatte (§ 79). -/
  | aufhebung (nachRekurs : Bool)
  /-- Z 3: Art der Überwachung des Sanierungsplans. -/
  | ueberwachung
  /-- Z 4: einstweilige Vorkehrungen (§ 73). -/
  | vorkehrung
  /-- Z 5: Name des Verwalters, besonderen Verwalters oder Treuhänders. -/
  | verwalter
  /-- Z 6: keine Eröffnung mangels kostendeckenden Vermögens. -/
  | mangelsVermoegens
  /-- Z 7: Zurückweisung nach § 63. -/
  | zurueckweisung
  /-- Insolvenz eines Gesellschafters. -/
  | insolvenzEinesGesellschafters
  deriving DecidableEq, Repr

/-- § 77a Abs 1: Hat das Insolvenzgericht die Eintragung zu veranlassen? `firmaEingetragen`: Die Firma des Schuldners steht im Firmenbuch. Die Liste ist abschließend (RS0131620).
    * @key p77a/abs1/satz1
    * @key p77a/abs1/z1
    * @key p77a/abs1/z2
    * @key p77a/abs1/z3
    * @key p77a/abs1/z4
    * @key p77a/abs1/z5
    * @key p77a/abs1/z6
    * @key p77a/abs1/z7 -/
def eintragen (firmaEingetragen : Bool) (t : Tatsache) : Ausgang :=
  if !firmaEingetragen then .nichtGeregelt
  else match t with
    | .eroeffnung | .ueberwachung | .vorkehrung | .verwalter | .mangelsVermoegens | .zurueckweisung => .besteht
    | .aufhebung nachRekurs => if nachRekurs then .nichtGeregelt else .besteht
    | .insolvenzEinesGesellschafters => .ausgeschlossen

/-- Alle Arten. Beim Erfolg im Rekurs wird nicht die Aufhebung eingetragen, sondern gelöscht. -/
theorem io_firmenbuch_eintragung :
    ([Tatsache.eroeffnung, .aufhebung false, .ueberwachung, .vorkehrung, .verwalter, .mangelsVermoegens, .zurueckweisung].all (fun t => eintragen true t = .besteht)) = true ∧ eintragen true (.aufhebung true) = .nichtGeregelt ∧ eintragen true .insolvenzEinesGesellschafters = .ausgeschlossen ∧ eintragen false .eroeffnung = .nichtGeregelt := by
  decide

/-- Was seit der Eintragung geschah. -/
structure Verlauf where
  /-- Tag, an dem das Verfahren aufgehoben wurde. -/
  aufgehoben : Option Datum
  /-- Das Verfahren wurde nach § 79 beendet, weil der Rekurs gegen die Eröffnung Erfolg hatte. -/
  nachRekurs : Bool
  /-- Die eingetragene Tatsache hat sich geändert, etwa ein anderer Verwalter. -/
  geaendert : Bool
  /-- Tag des Antrags, auf den die Einsicht in die Insolvenzdatei wegen Erfüllung des Plans mit Beschluss ausgeschlossen wurde (§ 256 Abs 3). -/
  einsichtAusgeschlossenAufAntragVom : Option Datum
  /-- Tag, an dem die Fortsetzung der Gesellschaft mit nachgewiesenem Vermögen eingetragen wurde (RS0119407). -/
  fortgesetzt : Option Datum
  deriving DecidableEq, Repr

/-- Sind an diesem Tag fünf Jahre vergangen? -/
def fuenfJahreVorbei (beginn : Option Datum) (tag : Datum) : Bool :=
  match beginn with
  | some b => Datum.lt (b.plusMonate 60) tag
  | none => false

/-- § 77a Abs 2: Ist die Eintragung am Tag `tag` zu löschen? `beantragt`: Der Schuldner hat die Löschung beantragt.
    * @key p77a/abs2/satz1
    * @key p77a/abs2/satz2 -/
def loeschen (t : Tatsache) (v : Verlauf) (beantragt : Bool) (tag : Datum) : Ausgang :=
  let vonAmtsWegen := v.nachRekurs || (v.geaendert && (t = .ueberwachung || t = .vorkehrung || t = .verwalter))
  let ausschluss := match v.einsichtAusgeschlossenAufAntragVom with
    | some a => Datum.lt ⟨2010, 6, 30⟩ a
    | none => false
  match t with
  | .zurueckweisung | .insolvenzEinesGesellschafters => .nichtGeregelt
  | .mangelsVermoegens => if beantragt && fuenfJahreVorbei v.fortgesetzt tag then .besteht else .nichtGeregelt
  | _ => if vonAmtsWegen || (beantragt && (fuenfJahreVorbei v.aufgehoben tag || ausschluss)) then .besteht else .nichtGeregelt

/-- Aufhebung am 10. März 2022: Auf Antrag ab 11. März 2027. Mit einem Beschluss nach § 256 Abs 3 schon früher. Der Eintrag „mangels Vermögens“ nur nach einer Fortsetzung der Gesellschaft. -/
theorem io_firmenbuch_loeschung :
    let v : Verlauf := ⟨some ⟨2022, 3, 10⟩, false, false, none, none⟩
    loeschen .eroeffnung v true ⟨2027, 3, 11⟩ = .besteht ∧ loeschen .eroeffnung v true ⟨2027, 3, 10⟩ = .nichtGeregelt ∧ loeschen .eroeffnung v false ⟨2027, 3, 11⟩ = .nichtGeregelt ∧
    loeschen .eroeffnung { v with einsichtAusgeschlossenAufAntragVom := some ⟨2024, 5, 2⟩ } true ⟨2024, 7, 1⟩ = .besteht ∧ loeschen .eroeffnung { v with aufgehoben := none, einsichtAusgeschlossenAufAntragVom := some ⟨2010, 6, 30⟩ } true ⟨2010, 9, 1⟩ = .nichtGeregelt ∧ loeschen .eroeffnung { v with aufgehoben := none, einsichtAusgeschlossenAufAntragVom := some ⟨2010, 7, 1⟩ } true ⟨2010, 9, 1⟩ = .besteht ∧
    loeschen .verwalter { v with geaendert := true } false ⟨2023, 1, 1⟩ = .besteht ∧ loeschen .vorkehrung { v with geaendert := true } false ⟨2023, 1, 1⟩ = .besteht ∧ loeschen .ueberwachung { v with geaendert := true } false ⟨2023, 1, 1⟩ = .besteht ∧ loeschen .eroeffnung { v with geaendert := true } false ⟨2023, 1, 1⟩ = .nichtGeregelt ∧ loeschen .eroeffnung { v with nachRekurs := true } false ⟨2023, 1, 1⟩ = .besteht ∧
    loeschen .mangelsVermoegens v true ⟨2027, 3, 11⟩ = .nichtGeregelt ∧ loeschen .mangelsVermoegens { v with fortgesetzt := some ⟨2022, 1, 5⟩ } true ⟨2027, 1, 6⟩ = .besteht ∧ loeschen .mangelsVermoegens { v with fortgesetzt := some ⟨2022, 1, 5⟩ } true ⟨2027, 1, 5⟩ = .nichtGeregelt ∧ loeschen .mangelsVermoegens { v with fortgesetzt := some ⟨2022, 1, 5⟩ } false ⟨2027, 1, 6⟩ = .nichtGeregelt ∧
    loeschen .zurueckweisung v true ⟨2027, 3, 11⟩ = .nichtGeregelt ∧ loeschen .insolvenzEinesGesellschafters v true ⟨2027, 3, 11⟩ = .nichtGeregelt := by
  decide

/-! ## Wenn der Rekurs gegen die Eröffnung Erfolg hat (§ 79) -/

/-- Entscheidung über den Rekurs gegen die Eröffnung. -/
inductive Rekursentscheidung where
  /-- Der Antrag wird abgewiesen; ob diese Entscheidung rechtskräftig ist. -/
  | abgewiesen (rechtskraeftig : Bool)
  /-- Aufgehoben und an das Erstgericht zurückverwiesen. -/
  | zurueckverwiesen
  /-- Die Eröffnung wird bestätigt. -/
  | bestaetigt
  deriving DecidableEq, Repr

/-- § 79 mit RS0118048: Sind Bekanntmachung, Mitteilung an die verständigten Stellen und Löschung aller Anmerkungen und Beschränkungen zu veranlassen? Bis dahin wirkt die Eröffnung weiter.
    * @key p79/abs1
    * @key p79/abs2
    * @key p79/abs3 -/
def wirkungenBeenden : Rekursentscheidung → Ausgang
  | .abgewiesen rechtskraeftig => if rechtskraeftig then .besteht else .nichtGeregelt
  | .zurueckverwiesen | .bestaetigt => .nichtGeregelt

/-- Nur die rechtskräftige Abweisung beendet die Wirkungen. -/
theorem io_erfolg_im_rekurs :
    wirkungenBeenden (.abgewiesen true) = .besteht ∧ wirkungenBeenden (.abgewiesen false) = .nichtGeregelt ∧ wirkungenBeenden .zurueckverwiesen = .nichtGeregelt ∧ wirkungenBeenden .bestaetigt = .nichtGeregelt := by
  decide

end AustrianLawLean.IO.Bekanntmachung
