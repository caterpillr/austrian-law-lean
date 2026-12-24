import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UbG.Fristen
import AustrianLawLean.UbG.Geltung
import AustrianLawLean.UbG.Kontrolle
import AustrianLawLean.UbG.Verfahren

/-!
# Ausfertigung, Rekurs und Revisionsrekurs (§§ 27, 29, 29a UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 27 (`NOR40245863`),
§ 29 (`NOR40254148`), § 29a (`NOR40116661`).

Zitate:
* **§ 27 UbG:**
  * § 27 Satz 1: „Das Gericht hat, wenn die Unterbringung noch andauert, den Beschluss innerhalb von sieben Tagen schriftlich auszufertigen.“
  * § 27 Satz 2: „Der Beschluss ist dem Patienten, dessen Vertreter sowie dem Abteilungsleiter mit Zustellnachweis zuzustellen.“
* **§ 29 UbG:**
  * § 29 Abs 1: „Das Gericht zweiter Instanz hat, sofern der Patient noch untergebracht ist, innerhalb von vierzehn Tagen ab Einlangen der Akten zu entscheiden.“
  * § 29 Abs 2 Satz 1: „Das Gericht hat das Verfahren selbst zu ergänzen oder neu durchzuführen, soweit es dies für erforderlich hält.“
  * § 29 Abs 2 Satz 2: „Einen persönlichen Eindruck vom Patienten darf es sich auch durch ein Mitglied des Senates verschaffen.“
  * § 29 Abs 2 Satz 3: „§ 25 Abs. 3 ist sinngemäß anzuwenden.“
  * § 29 Abs 3 Satz 1: „Beschließt das Gericht zweiter Instanz, die Unterbringung für unzulässig zu erklären, so hat es, sofern die Unterbringung noch aufrecht ist, unverzüglich den Abteilungsleiter und den Patientenanwalt zu verständigen.“
  * § 29 Abs 3 Satz 2: „Die Unterbringung ist in diesem Fall sogleich aufzuheben.“
* **§ 29a UbG:**
  * § 29a: „Im Revisionsrekursverfahren gelten die §§ 28 Abs. 3 und 29 Abs. 3 sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz (OGH): § 27: 0 Treffer, § 29: 5, § 29a: 2; VwGH: § 29: 2 Treffer (nicht gelesen); VfGH zu § 29: 0.
Die Sätze sind zur alten Fassung.
* **RS0076090** (`ECLI:AT:OGH0002:1991:RS0076090`, 4Ob542/91; 8Ob593/91; 4Ob534/94; 1994-05-10): »§ 29 UbG regelt - anders als § 19 der Regierungsvorlage - das Revisionsrekursrecht des Abteilungsleiters nicht mehr ausdrücklich; § 29 Abs 3 UbG ordnet nur an, daß die Unterbringung sogleich aufzuheben ist, wenn sie das Rechtsmittelgericht für unzulässig erklärt. Damit sollte - laut JAB (1202 BlgNR 17.GP S 10) - die in § 19 der Regierungsvorlage dem Abteilungsleiter eröffnete Möglichkeit, die Entlassung des Kranken durch die Einbringung eines weiteren Rechtsmittels hinauszuschieben, beseitigt werden. Daß aber dem Abteilungsleiter überhaupt kein Recht auf Erhebung eines Revisionsrekurses zustünde, ist dem Gesetz nicht zu entnehmen.«
* **RS0009304** (`ECLI:AT:OGH0002:1993:RS0009304`, 7Ob553/93; 1993-05-26): »Im Verfahren nach dem UbG ist bei der Entscheidung 2.Instanz auf nach der Entscheidung 1.Instanz hervorgekommene Umstände Bedacht zu nehmen.«
* **RS0134505** (`ECLI:AT:OGH0002:2023:RS0134505`, 7Ob130/23b; 7Ob154/23g; 2023-09-27): »Gemäß § 20 Abs 2 UbG hat der Abteilungsleiter die Möglichkeit gegen den Beschluss, mit dem das Gericht die Unterbringung für unzulässig erklärt, Rekurs zu erheben. Wie auch nach (§ 29a iVm) § 28 Abs 2 UbG und § 38a Abs 3 UbG wird nur dem Abteilungsleiter ein Rechtsmittelrecht im Unterbringungsverfahren eingeräumt, nicht jedoch sonstigen Dritten, wie etwa dem Träger des Krankenhauses.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Wochenende bei Fristen des Gerichts.** `ausfertigungsFrist` und `rekursEntscheidungsFrist` verschieben ein Ende am freien Tag wie
  `UbG.Fristen` auf den nächsten Werktag (§ 23 AußStrG, § 126 ZPO: ‚gesetzliche und richterliche Fristen‘). Diese Lesart ist gewählt; die Gegenlesart
  lässt das Ende am rechnerischen Tag (`ubgEntscheidung_frist_wochenende`).

## Befunde

* **Ein Wochenende verlängert die Frist der Ausfertigung** (`ubgEntscheidung_frist_wochenende`): Nach der gewählten Lesart endet eine am Samstag
  ablaufende Frist am Montag.
* **Revisionsrekurs: zwei Zeitpunkte** (`ubgEntscheidung_revision_zwei_zeitpunkte`): Die Beantwortung hängt am Tag des angefochtenen Beschlusses,
  die Aufhebung nach Unzulässigerklärung am Tag dieser Erklärung.

**Annahmen:**

* **„Noch andauert“** und **„noch untergebracht“** sind Eingaben. Ohne Fortdauer gibt es nach § 27 Satz 1 und § 29 Abs 1 keine Frist; ob eine
  Ausfertigung sonst nötig ist, regelt diese Stelle nicht.
* **§§ 27 und 29:** neue Fassung nur bei Verfahren, die nach dem 30. Juni 2023 anhängig werden (§ 42 Abs 5 Z 3); § 29 Abs 2 Satz 3 allein nach
  § 42 Abs 6 für Verhandlungen ab dem 14. Juli 2023.
* **§ 29a** hat zwei Fälle mit eigenem Zeitpunkt (§ 42 Abs 3): § 28 Abs 3, wenn der angefochtene Beschluss nach dem 30. Juni 2010 ergangen ist;
  § 29 Abs 3, wenn das Gericht die Unterbringung nach dem 30. Juni 2010 für unzulässig erklärt. Die Verweisung auf § 28 Abs 3 ist die
  Rekursbeantwortung (`UbG.Kontrolle.beantwortung`).

## Nicht modelliert

* @nicht-modelliert p29/abs2/satz1: Ergänzen oder neu durchführen, „soweit es dies für erforderlich hält“: reine Wertung des Gerichts ohne weitere
  Voraussetzung.
* @nicht-modelliert p29/abs2/satz2: Befugnis, den persönlichen Eindruck durch ein Mitglied des Senats zu verschaffen, ohne Voraussetzung.
* Rekursrecht und Rekursfrist nach § 28 (`UbG.Kontrolle`); die alten Fassungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27, 29, 29a UbG (Ausfertigung, Rekursgericht, Revisionsrekurs) | `ubgEntscheidung_ausfertigung_nur_bei_fortdauer`, `ubgEntscheidung_unzulaessig_aufheben`, `ubgEntscheidung_frist_wochenende`, `ubgEntscheidung_revision_zwei_zeitpunkte`, `ubgEntscheidung_beispiele`

namespace AustrianLawLean.UbG.Entscheidung

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.UbG.Geltung (Lage Zeitlich anwenden)
open AustrianLawLean.UbG.Fristen (fristendeTage rohEnde)
open AustrianLawLean.UbG.Kontrolle (Beteiligter Recht beantwortung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UbG.Verfahren (Krise Video videoverhandlung)

/-- § 27 Satz 1 UbG: Der letzte Tag der Frist für die schriftliche Ausfertigung, nur solange die Unterbringung andauert. Lesart wie
    `UbG.Fristen`: Ein Ende am freien Tag verschiebt sich auf den nächsten Werktag, auch für diese Frist des Gerichts.

    @key 10002936/p27/t1/satz1 -/
def ausfertigungsFrist (l : Lage) (dauertAn : Bool) (verkuendet : Nat) : Zeitlich (Option Nat) :=
  anwenden .verfahren l (if dauertAn = true then some (fristendeTage verkuendet 7) else none)

/-- § 27 Satz 2 UbG: Wem der Beschluss mit Zustellnachweis zuzustellen ist. -/
inductive Empfaenger where
  /-- Patient. -/
  | patient
  /-- Vertreter. -/
  | vertreter
  /-- Abteilungsleiter. -/
  | abteilungsleiter
  deriving DecidableEq, Repr

/-- § 27 Satz 2 UbG.

    @key 10002936/p27/t1/satz2 -/
def zustellEmpfaenger (l : Lage) (ausgefertigt : Bool) : Zeitlich (List Empfaenger) :=
  anwenden .verfahren l (if ausgefertigt = true then [.patient, .vertreter, .abteilungsleiter] else [])

/-- § 29 Abs 1 UbG: Der letzte Tag für die Entscheidung der zweiten Instanz, nur solange noch untergebracht. Lesart zum Wochenende wie bei
    `ausfertigungsFrist`.

    @key 10002936/p29/abs1 -/
def rekursEntscheidungsFrist (l : Lage) (nochUntergebracht : Bool) (aktenEingelangt : Nat) : Zeitlich (Option Nat) :=
  anwenden .verfahren l (if nochUntergebracht = true then some (fristendeTage aktenEingelangt 14) else none)

/-- § 29 Abs 2 Satz 3 UbG: § 25 Abs 3 sinngemäß, ab dem 14. Juli 2023 (§ 42 Abs 6).

    @key 10002936/p29/abs2/satz3 -/
def rekursVideo (verhandlung : Datum) (k : Krise) : Option Video :=
  videoverhandlung verhandlung k

/-- Was die zweite Instanz nach einer Unzulässigerklärung tun muss. -/
structure Unzulaessig where
  /-- Unverzüglich Abteilungsleiter und Patientenanwalt verständigen. -/
  verstaendigen : Bool
  /-- Die Unterbringung sogleich aufheben. -/
  aufheben : Bool
  deriving DecidableEq, Repr

/-- § 29 Abs 3 UbG: nur, wenn auf unzulässig entschieden ist und die Unterbringung noch aufrecht ist.

    @key 10002936/p29/abs3/satz1
    @key 10002936/p29/abs3/satz2 -/
def abs3 (l : Lage) (unzulaessigBeschlossen aufrecht : Bool) : Zeitlich Unzulaessig :=
  anwenden .verfahren l ⟨unzulaessigBeschlossen && aufrecht, unzulaessigBeschlossen && aufrecht⟩

/-- § 29a: Die Teile, die im Revisionsrekursverfahren sinngemäß gelten. `none` heißt: Der Fall des § 42 Abs 3 liegt vor dem Stichtag. -/
structure Revisionsrekurs where
  /-- § 28 Abs 3 sinngemäß: Beantwortung. -/
  beantwortung : Option Recht
  /-- § 29 Abs 3 sinngemäß. -/
  unzulaessig : Option Unzulaessig
  deriving DecidableEq, Repr

/-- § 29a UbG mit § 42 Abs 3: § 28 Abs 3 sinngemäß, wenn der angefochtene Beschluss (`angefochten`) nach dem 30. Juni 2010 ergangen ist; § 29 Abs 3
    sinngemäß, wenn das Gericht die Unterbringung nach dem 30. Juni 2010 für unzulässig erklärt (`unzulaessigErklaertAm`, `none`: nicht erklärt) und
    sie noch aufrecht ist.

    @key 10002936/p29a/t1 -/
def revisionsrekurs (angefochten : Datum) (unzulaessigErklaertAm : Option Datum) (wer : Beteiligter) (zustellungDesRekurses : Nat)
    (aufrecht : Bool) : Revisionsrekurs :=
  ⟨if Datum.lt ⟨2010, 6, 30⟩ angefochten = true then some (beantwortung wer zustellungDesRekurses) else none,
    match unzulaessigErklaertAm with
    | none => some ⟨false, false⟩
    | some d => if Datum.lt ⟨2010, 6, 30⟩ d = true then some ⟨aufrecht, aufrecht⟩ else none⟩

/-- § 27 Satz 1 und § 29 Abs 1: Ohne Fortdauer keine Frist. -/
theorem ubgEntscheidung_ausfertigung_nur_bei_fortdauer (n : Nat) :
    ausfertigungsFrist Geltung.neu false n = .geprueft none ∧ rekursEntscheidungsFrist Geltung.neu false n = .geprueft none :=
  ⟨rfl, rfl⟩

/-- § 29 Abs 3: Verständigen und Aufheben nur bei beiden Voraussetzungen. -/
theorem ubgEntscheidung_unzulaessig_aufheben (b a : Bool) :
    abs3 Geltung.neu b a = .geprueft ⟨b && a, b && a⟩ := rfl

/-- § 27 Satz 1 und § 29 Abs 1 in der gewählten Lesart: Endet die Frist rechnerisch am Samstag, 9. März 2024, ist der letzte Tag Montag,
    11. März; ohne Verschiebung wäre es der 9. März. -/
theorem ubgEntscheidung_frist_wochenende :
    ausfertigungsFrist Geltung.neu true (tagNr 2024 3 2) = .geprueft (some (tagNr 2024 3 11)) ∧
    rohEnde (tagNr 2024 3 2) 7 = tagNr 2024 3 9 ∧
    rekursEntscheidungsFrist Geltung.neu true (tagNr 2024 3 2) = .geprueft (some (tagNr 2024 3 18)) ∧
    rohEnde (tagNr 2024 3 2) 14 = tagNr 2024 3 16 := by
  decide

/-- § 29a mit § 42 Abs 3: Jeder der zwei Fälle hängt an seinem eigenen Zeitpunkt, beide Grenztage. -/
theorem ubgEntscheidung_revision_zwei_zeitpunkte :
    (revisionsrekurs ⟨2010, 6, 30⟩ (some ⟨2010, 7, 1⟩) .vertreter 100 true).beantwortung = none ∧
    (revisionsrekurs ⟨2010, 6, 30⟩ (some ⟨2010, 7, 1⟩) .vertreter 100 true).unzulaessig = some ⟨true, true⟩ ∧
    (revisionsrekurs ⟨2010, 7, 1⟩ (some ⟨2010, 6, 30⟩) .abteilungsleiter 100 true).beantwortung = some .keinRecht ∧
    (revisionsrekurs ⟨2010, 7, 1⟩ (some ⟨2010, 6, 30⟩) .abteilungsleiter 100 true).unzulaessig = none := by
  decide

/-- Beispiele: 7 und 14 Tage (ab Dienstag, 5. März 2024); § 29a an der Grenze 30. Juni/1. Juli 2010 und nur bei beiden Voraussetzungen. -/
theorem ubgEntscheidung_beispiele :
    ausfertigungsFrist Geltung.neu true (tagNr 2024 3 5) = .geprueft (some (tagNr 2024 3 12)) ∧
    rekursEntscheidungsFrist Geltung.neu true (tagNr 2024 3 5) = .geprueft (some (tagNr 2024 3 19)) ∧
    zustellEmpfaenger Geltung.neu true = .geprueft [.patient, .vertreter, .abteilungsleiter] ∧
    (revisionsrekurs ⟨2024, 1, 2⟩ (some ⟨2024, 1, 5⟩) .abteilungsleiter 100 true).unzulaessig = some ⟨true, true⟩ ∧
    (revisionsrekurs ⟨2024, 1, 2⟩ (some ⟨2024, 1, 5⟩) .abteilungsleiter 100 false).unzulaessig = some ⟨false, false⟩ ∧
    (revisionsrekurs ⟨2024, 1, 2⟩ none .abteilungsleiter 100 true).unzulaessig = some ⟨false, false⟩ ∧
    (revisionsrekurs ⟨2024, 1, 2⟩ none .abteilungsleiter 100 true).beantwortung = some .keinRecht := by
  decide

end AustrianLawLean.UbG.Entscheidung
