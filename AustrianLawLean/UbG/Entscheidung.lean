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

### Frist in Tagen nach der allgemeinen Regel

`ausfertigungsFrist` und `rekursEntscheidungsFrist` rechnen die Tagesfristen mit `UbG.Fristen.fristendeTage` (§ 23 AußStrG, Verschiebung auf
den nächsten Werktag). Ob diese Verschiebung für eine Frist des Gerichts gilt, ist nicht entschieden; diese Lesart ist offen.

## Befunde

**Annahmen:**

* **„Noch andauert“** und **„noch untergebracht“** sind Eingaben. Ohne Fortdauer gibt es nach § 27 Satz 1 und § 29 Abs 1 keine Frist; ob eine
  Ausfertigung sonst nötig ist, regelt diese Stelle nicht.
* **§§ 27 und 29:** neue Fassung nur bei Verfahren, die nach dem 30. Juni 2023 anhängig werden (§ 42 Abs 5 Z 3); § 29 Abs 2 Satz 3 erst für
  Verhandlungen ab dem 14. Juli 2023.
* **§ 29a** gilt, wenn der angefochtene Beschluss nach dem 30. Juni 2010 gefasst wurde (§ 42 Abs 3); die Novelle 2022 hat ihn nicht geändert.
  Seine Verweisung auf § 28 Abs 3 ist die Rekursbeantwortung (`UbG.Kontrolle.beantwortung`).

## Nicht modelliert

* Rekursrecht und Rekursfrist nach § 28 (`UbG.Kontrolle`); die alten Fassungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27, 29, 29a UbG (Ausfertigung, Rekursgericht, Revisionsrekurs) | `ubgEntscheidung_ausfertigung_nur_bei_fortdauer`, `ubgEntscheidung_unzulaessig_aufheben`, `ubgEntscheidung_beispiele`

namespace AustrianLawLean.UbG.Entscheidung

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.UbG.Geltung (Lage Zeitlich anwenden)
open AustrianLawLean.UbG.Fristen (fristendeTage)
open AustrianLawLean.UbG.Kontrolle (Beteiligter Recht beantwortung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UbG.Verfahren (Krise Video videoverhandlung)

/-- § 27 Satz 1 UbG: Der letzte Tag der Frist für die schriftliche Ausfertigung, nur solange die Unterbringung andauert.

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

/-- § 29 Abs 1 UbG: Der letzte Tag für die Entscheidung der zweiten Instanz, nur solange noch untergebracht.

    @key 10002936/p29/abs1 -/
def rekursEntscheidungsFrist (l : Lage) (nochUntergebracht : Bool) (aktenEingelangt : Nat) : Zeitlich (Option Nat) :=
  anwenden .verfahren l (if nochUntergebracht = true then some (fristendeTage aktenEingelangt 14) else none)

/-- Ob das Verfahren vor der zweiten Instanz zu ergänzen ist. -/
structure Ergaenzung where
  /-- Selbst ergänzen oder neu durchführen, soweit erforderlich. -/
  pflicht : Wertung
  /-- Den persönlichen Eindruck darf auch ein Mitglied des Senats verschaffen. -/
  eindruckDurchMitglied : Bool
  deriving DecidableEq, Repr

/-- § 29 Abs 2 Satz 1 und 2 UbG.

    @key 10002936/p29/abs2/satz1
    @key 10002936/p29/abs2/satz2 -/
def ergaenzung (l : Lage) (erforderlich : Wertung) : Zeitlich Ergaenzung :=
  anwenden .verfahren l ⟨erforderlich, true⟩

/-- § 29 Abs 2 Satz 3 UbG: § 25 Abs 3 sinngemäß, ab dem 14. Juli 2023.

    @key 10002936/p29/abs2/satz3 -/
def rekursVideo (l : Lage) (verhandlung : Datum) (k : Krise) : Zeitlich (Option Video) :=
  videoverhandlung l verhandlung k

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

/-- § 29a: Die Teile, die im Revisionsrekursverfahren sinngemäß gelten. -/
structure Revisionsrekurs where
  /-- § 28 Abs 3 sinngemäß: Beantwortung. -/
  beantwortung : Recht
  /-- § 29 Abs 3 sinngemäß. -/
  unzulaessig : Unzulaessig
  deriving DecidableEq, Repr

/-- § 29a UbG: nur, wenn der angefochtene Beschluss nach dem 30. Juni 2010 gefasst wurde (§ 42 Abs 3).

    @key 10002936/p29a/t1 -/
def revisionsrekurs (beschluss : Datum) (wer : Beteiligter) (zustellungDesRekurses : Nat) (unzulaessigBeschlossen aufrecht : Bool) :
    Option Revisionsrekurs :=
  if Datum.lt ⟨2010, 6, 30⟩ beschluss = true then
    some ⟨beantwortung wer zustellungDesRekurses, ⟨unzulaessigBeschlossen && aufrecht, unzulaessigBeschlossen && aufrecht⟩⟩
  else none

/-- § 27 Satz 1 und § 29 Abs 1: Ohne Fortdauer keine Frist. -/
theorem ubgEntscheidung_ausfertigung_nur_bei_fortdauer (n : Nat) :
    ausfertigungsFrist Geltung.neu false n = .geprueft none ∧ rekursEntscheidungsFrist Geltung.neu false n = .geprueft none :=
  ⟨rfl, rfl⟩

/-- § 29 Abs 3: Verständigen und Aufheben nur bei beiden Voraussetzungen. -/
theorem ubgEntscheidung_unzulaessig_aufheben (b a : Bool) :
    abs3 Geltung.neu b a = .geprueft ⟨b && a, b && a⟩ := rfl

/-- Beispiele: 7 und 14 Tage (ab Dienstag, 5. März 2024); § 29a an der Grenze 30. Juni/1. Juli 2010 und nur bei beiden Voraussetzungen. -/
theorem ubgEntscheidung_beispiele :
    ausfertigungsFrist Geltung.neu true (tagNr 2024 3 5) = .geprueft (some (tagNr 2024 3 12)) ∧
    rekursEntscheidungsFrist Geltung.neu true (tagNr 2024 3 5) = .geprueft (some (tagNr 2024 3 19)) ∧
    zustellEmpfaenger Geltung.neu true = .geprueft [.patient, .vertreter, .abteilungsleiter] ∧
    ergaenzung Geltung.neu .offen = .geprueft ⟨.offen, true⟩ ∧
    revisionsrekurs ⟨2010, 6, 30⟩ .vertreter 100 true true = none ∧
    (revisionsrekurs ⟨2010, 7, 1⟩ .abteilungsleiter 100 true true).map (·.unzulaessig) = some ⟨true, true⟩ ∧
    (revisionsrekurs ⟨2024, 1, 2⟩ .abteilungsleiter 100 true false).map (·.unzulaessig) = some ⟨false, false⟩ ∧
    (revisionsrekurs ⟨2024, 1, 2⟩ .abteilungsleiter 100 false true).map (·.unzulaessig) = some ⟨false, false⟩ ∧
    (revisionsrekurs ⟨2024, 1, 2⟩ .abteilungsleiter 100 true true).map (·.beantwortung) = some .keinRecht := by
  decide

end AustrianLawLean.UbG.Entscheidung
