import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.GewO.Geltungsbereich2
import AustrianLawLean.GewO.Gewerbe
import AustrianLawLean.GewO.Voraussetzungen8
import AustrianLawLean.GewO.Anmeldung339

/-!
# Entscheidungsbaum ‚Brauche ich eine Gewerbeberechtigung, und welche?‘

Vier Bilder: (1) ob die Tätigkeit gewerblich ist (§ 1), (2) ob eine Ausnahme des § 2 greift, (3) ob die persönlichen Voraussetzungen passen (§§ 8, 13, 14), (4) welches Gewerbe es ist und ab wann man anfangen darf
(§§ 5, 16, 94, 95, 339, 340 GewO). Fassung: RIS, Stand 30. Dezember 2026: § 1 (`NOR40204188`), § 2 (`NOR40282671`), § 5 (`NOR40194266`), § 8 (`NOR40032551`), § 13 (`NOR40263411`),
§ 14 (`NOR40204189`), § 16 (`NOR40058312`), § 19 (`NOR40224716`), § 39 (`NOR40215009`), § 94 (`NOR40194282`), § 95 (`NOR40084840`), § 111 (`NOR40194284`), § 340 (`NOR40272180`).
Am 1. Jänner 2027 sind alle gelesenen Bestimmungen der Gewerbeordnung unverändert.

## Befunde

* **Befund:** Nebenberuflich und klein ist nicht gewerbefrei: Wer selbstständig, wiederholt und auf Gewinn aus ist, braucht eine Berechtigung, außer eine Ausnahme des § 2 greift (`ueberhaupt_wie_modell`).
* **Befund:** Beim freien und beim reglementierten Gewerbe darf man ab der vollständigen Anmeldung anfangen, bei den Gewerben des § 95 erst mit dem rechtskräftigen Bescheid (`beginn_wie_modell`).

## Zweifel

* **Zimmer vermieten:** Ob die Vermietung Vermögensverwaltung, häusliche Nebenbeschäftigung (Privatzimmervermietung, Landesrecht) oder Gastgewerbe ist, hängt von den Umständen ab. Der Baum endet
  bei ‚Offen‘. Zur Abgrenzung wurden nur Rechtssätze zur häuslichen Nebenbeschäftigung gelesen (VwGH Ro 2021/05/0012, Ra 2023/05/0246), zur Vermögensverwaltung keine.
* **Ausschlussgründe:** Die Frage nennt nur die häufigen Fälle; vergleichbare Taten im Ausland, maßgebender Einfluss (§ 13 Abs 5) und die Gewerbe mit Sonderausschlüssen stehen im Modell
  (`Gewerbe.ausschlussW`), im Bild führt jeder Zweifel zu ‚Offen‘.
* **Teilgewerbe (§ 31):** Die Liste steht in einer Verordnung, die nicht geprüft wurde; das Bild fragt danach mit ‚unklar‘.

## Nicht modelliert

* Ob eine Tätigkeit unter eine bestimmte Ziffer des § 94 fällt; ob sie eine einfache Tätigkeit nach § 31 Abs 1 ist; Industriebetriebe (§ 7); Fortbetrieb, Pacht, Nebenrechte, juristische
  Personen und Gesellschaften; Verbote nach anderen Gesetzen; Sozialversicherung, Steuern und die Betriebsanlage (eigener Baum).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gewerbeberechtigung als Entscheidungsbaum | `gewerbsmaessig_wie_modell`, `ueberhaupt_wie_modell`, `voraussetzungen_wie_modell`, `beginn_wie_modell`, `beginn_p95`

set_option autoImplicit false

namespace AustrianLawLean.GewO.DiagrammGewerbe

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Grundlagen (Datum)

/-- Der Tag, an dem die Vergleichssätze rechnen. -/
def heute : Datum := ⟨2026, 12, 30⟩

def linkG (n : Lean.Name) : String := docs `AustrianLawLean.GewO.Gewerbe (`AustrianLawLean.GewO.Gewerbe ++ n)
def linkB (n : Lean.Name) : String := docs `AustrianLawLean.GewO.Geltungsbereich2 (`AustrianLawLean.GewO.Geltungsbereich2 ++ n)
def linkV (n : Lean.Name) : String := docs `AustrianLawLean.GewO.Voraussetzungen8 (`AustrianLawLean.GewO.Voraussetzungen8 ++ n)
def linkA (n : Lean.Name) : String := docs `AustrianLawLean.GewO.Anmeldung339 (`AustrianLawLean.GewO.Anmeldung339 ++ n)

/-! ## Bild 1: Gilt die Gewerbeordnung? -/

structure Lage1 where
  selbststaendig : Wertung
  /-- Öfter, länger, oder vielen angeboten. -/
  wiederholt : Wertung
  /-- Ertrag oder sonstiger wirtschaftlicher Vorteil gewollt. -/
  ertrag : Wertung
  zimmer : Wertung
  landForst : Wertung
  freierBeruf : Wertung
  kunstUnterricht : Wertung
  haeuslichOderEinfach : Wertung

inductive Blatt where
  | keinGewerbe
  | zimmerOffen
  | ausgenommen
  | hausOffen
  | gewerbe
  | nachfragen
  /- Bild 2 -/
  | nichtEigenberechtigt
  | auslandOffen
  | ausschlussOffen
  | voraussetzungenDa
  /- Bild 3 -/
  | listeOffen
  | befaehigungOffen
  | anfangen
  | bescheidAbwarten
  | eintragungAbwarten
  deriving DecidableEq, Repr

def bild1 : Baum Lage1 Blatt :=
  .fragen3 "selbst" "Arbeiten Sie auf eigene\nRechnung und Gefahr?" Lage1.selbststaendig "NOR40204188" (linkG `gewerbsmaessig)
    (.fragen2 "oft" "Öfter, länger, oder vielen\nangeboten (Inserat,\nWebsite)?" Lage1.wiederholt "NOR40204188" (linkB `anbietenGleich) .nachfragen
      (.fragen2 "ertrag" "Wollen Sie Gewinn oder\neinen anderen Vorteil?" Lage1.ertrag "NOR40204188" (linkG `gewerbsmaessig) .nachfragen
        (.blatt .gewerbe) (.blatt .keinGewerbe))
      (.blatt .keinGewerbe))
    (.blatt .keinGewerbe) (.blatt .nachfragen)

/-- Die Ausnahmen, wenn die Tätigkeit nach Bild 1 gewerbsmäßig ist. -/
def bild1b : Baum Lage1 Blatt :=
  .fragen3 "zimmer" "Geht es ums Vermieten\nvon Zimmern, Wohnungen\noder Ferienwohnungen?" Lage1.zimmer "NOR40194284" (linkB `ausnahme2)
    (.blatt .zimmerOffen)
    (.fragen2 "land" "Land- oder Forstwirtschaft\n(auch Nebengewerbe)?" Lage1.landForst "NOR40282671" (linkB `ausnahme2) .nachfragen
      (.blatt .ausgenommen)
      (.fragen2 "beruf" "Heilberuf, Pflege, Anwalt,\nNotar, Ziviltechniker,\nSteuerberatung, Buchhaltung?" Lage1.freierBeruf "NOR40282671" (linkB `ausnahme2) .nachfragen
        (.blatt .ausgenommen)
        (.fragen2 "kunst" "Eigene Kunst oder Texte,\nUnterricht, Erziehung?" Lage1.kunstUnterricht "NOR40282671" (linkB `ausnahme2) .nachfragen
          (.blatt .ausgenommen)
          (.fragen3 "haus" "Nebenbeschäftigung im\neigenen Haushalt, oder\neinfachste Lohnarbeit?" Lage1.haeuslichOderEinfach "NOR40282671" (linkB `ausnahme2)
            (.blatt .hausOffen) (.blatt .gewerbe) (.blatt .hausOffen)))))
    (.blatt .nachfragen)

/-! ## Bild 2: Persönliche Voraussetzungen -/

structure Lage2 where
  eigenberechtigt : Wertung
  /-- Staatsvertrag (EU, EWR, Schweiz und andere) oder erlaubter Aufenthalt mit Erwerbstätigkeit. -/
  auslandPasst : Wertung
  /-- Nicht getilgte Gerichtsstrafe oder Finanzstrafe, die ausschließt. -/
  strafe : Wertung
  /-- Insolvenz mangels Vermögens in der Insolvenzdatei, Entziehung oder Sperre. -/
  insolvenz : Wertung

def bild2 : Baum Lage2 Blatt :=
  .fragen3 "eigen" "Volljährig und Geschäfte\nselbst führen dürfen?" Lage2.eigenberechtigt "NOR40032551" (linkV `eigenberechtigung8)
    (.fragen2 "ausland" "Österreich, EU, EWR, CH,\noder schon erlaubt\nerwerbstätig?" Lage2.auslandPasst "NOR40204189" (linkV `auslaenderDarf) .auslandOffen
      (.fragen3 "strafe" "Ausschließende Strafe,\nnicht getilgt\n(Liste unten)?" Lage2.strafe "NOR40263411" (linkG `ausschlussW)
        (.blatt .ausschlussOffen)
        (.fragen3 "insolvenz" "Insolvenz mangels\nVermögens in der Datei,\noder Gewerbe entzogen?" Lage2.insolvenz "NOR40263411" (linkG `ausschlussW)
          (.blatt .ausschlussOffen) (.blatt .voraussetzungenDa) (.blatt .ausschlussOffen))
        (.blatt .ausschlussOffen))
      (.blatt .auslandOffen))
    (.blatt .nichtEigenberechtigt) (.blatt .nachfragen)

/-! ## Bild 3: Welches Gewerbe, und ab wann? -/

structure Lage3 where
  /-- In § 94 angeführt oder ein Teilgewerbe nach § 31. -/
  liste : Wertung
  befaehigung : Wertung
  /-- Ein Gewerbe des § 95 oder die sicherheitsrelevante Arbeit der Rauchfangkehrer. -/
  bescheidGewerbe : Wertung
  /-- Versicherungs-, Wertpapier- oder Kreditvermittlung. -/
  vermittlung : Wertung

def bild3 : Baum Lage3 Blatt :=
  .fragen3 "liste" "Reglementiertes Gewerbe\n(Liste unten) oder\nTeilgewerbe?" Lage3.liste "NOR40194282" (linkG `einordnung)
    (.fragen2 "nachweis" "Befähigung nachweisbar\n(Prüfung, Schule, Praxis)?" Lage3.befaehigung "NOR40058312" (linkG `befaehigungsnachweis) .befaehigungOffen
      (.fragen2 "p95" "Gewerbe mit Bescheid\nvor Beginn (Liste\nunten)?" Lage3.bescheidGewerbe "NOR40084840" (linkA `darfBeginnen) .listeOffen
        (.blatt .bescheidAbwarten)
        (.fragen2 "vermittlung" "Versicherungs-, Wertpapier-\noder Kreditvermittlung?" Lage3.vermittlung "NOR40272180" (linkA `darfBeginnen) .listeOffen
          (.blatt .eintragungAbwarten) (.blatt .anfangen)))
      (.blatt .befaehigungOffen))
    (.blatt .anfangen)
    (.blatt .listeOffen)

def Blatt.kasten : Blatt → Kasten
  | .keinGewerbe => ⟨"keins", "Keine Gewerbeberechtigung:\nEs fehlt Selbstständigkeit,\nWiederholung oder Vorteil.\nDie Tatsachen zählen.", .ende, "NOR40204188", linkG `gewerbsmaessig⟩
  | .zimmerOffen => ⟨"zimmer-offen", "Offen: Bloßes Vermieten ist\noft kein Gewerbe, Zimmer\nmit Leistungen oft Gast-\ngewerbe. Vorher bei der\nBehörde fragen.", .ende, "NOR40194284", linkB `ausnahme2⟩
  | .ausgenommen => ⟨"ausgenommen", "Nicht nach der Gewerbe-\nordnung, soweit die Ausnahme\nwirklich passt. Eigene Gesetze\nund Kammern gelten: dort\nklären, ob Sie dürfen.", .ende, "NOR40282671", linkB `ausnahme2⟩
  | .hausOffen => ⟨"haus-offen", "Offen, vielleicht\nausgenommen. Bei der\nWirtschaftskammer fragen,\nbis dahin nicht anfangen.", .ende, "NOR40282671", linkB `ausnahme2⟩
  | .gewerbe => ⟨"gewerbe", "Gewerbeberechtigung nötig.\nWeiter mit Bild 2.", .ende, "NOR40204188", linkG `einordnung⟩
  | .nachfragen => ⟨"nachfragen", "Offen: Vor dem Anfangen\nbei der Behörde oder der\nWirtschaftskammer fragen.", .ende, "NOR40204188", linkG `einordnung⟩
  | .nichtEigenberechtigt => ⟨"nichteigen", "Selbst anmelden geht nicht.\nIm Erbfall gibt es einen Weg\nmit Vertreter und\nGeschäftsführer.", .ende, "NOR40032551", linkV `anmeldungTrotzdem8⟩
  | .auslandOffen => ⟨"ausland-offen", "Offen: Nicht anfangen.\nBerechtigung zur\nselbstständigen Arbeit in\nÖsterreich klären.", .ende, "NOR40204189", linkV `auslaenderDarf⟩
  | .ausschlussOffen => ⟨"aus-offen", "Vermutlich ausgeschlossen.\nNicht anfangen. Bei der\nBehörde fragen, ob eine\nNachsicht möglich ist.", .ende, "NOR40263411", linkG `ausschlussW⟩
  | .voraussetzungenDa => ⟨"voraus-ja", "Persönlich passt es.\nWeiter mit Bild 4.", .ende, "NOR40263411", linkG `ausschlussW⟩
  | .listeOffen => ⟨"liste-offen", "Offen: Wirtschaftskammer\noder Behörde fragen. Bis\ndahin nicht anfangen.", .ende, "NOR40194282", linkG `einordnung⟩
  | .befaehigungOffen => ⟨"befaeh-offen", "Noch nicht anfangen:\nBefähigung feststellen lassen\noder einen Geschäftsführer\nbestellen (nicht bei\nRauchfangkehrern).", .ende, "NOR40224716", linkG `befaehigungsnachweis⟩
  | .anfangen => ⟨"anfangen", "Anfangen, sobald Anmeldung\nund alle Nachweise bei der\nBehörde eingelangt sind.\nWerkstatt, Lokal, Gäste:\nvorher Betriebsanlage prüfen.", .ende, "NOR40272180", linkA `tagDerAnmeldung⟩
  | .bescheidAbwarten => ⟨"bescheid", "Erst anfangen, wenn der\nBescheid rechtskräftig ist.\nVermittlung und Reisen:\nauch die Eintragung abwarten.", .ende, "NOR40084840", linkA `darfBeginnen⟩
  | .eintragungAbwarten => ⟨"eintragung", "Erst anfangen, wenn die\nTätigkeit im Gewerberegister\neingetragen ist.\nVersicherung nötig.", .ende, "NOR40272180", linkA `darfBeginnen⟩

def diagramm1 : Diagramm :=
  zeichnen "Gewerblich? (Bild 1 von 4)\nUnsicher? Vor dem Anfangen fragen." Blatt.kasten bild1

def diagramm1b : Diagramm :=
  zeichnen "Ausnahmen (Bild 2 von 4)\nUnsicher? Vor dem Anfangen fragen." Blatt.kasten bild1b

def diagramm2 : Diagramm :=
  zeichnen "Selbst anmelden? (Bild 3 von 4)\nUnsicher? Nicht anfangen, fragen." Blatt.kasten bild2

def diagramm3 : Diagramm :=
  zeichnen "Welches Gewerbe, ab wann? (Bild 4 von 4)\nUnsicher? Nicht anfangen, fragen." Blatt.kasten bild3

/-! ## Vergleich mit dem Modell -/

/-- Lage für Bild 1 aus den Antworten. -/
def lage1 (selbst oft ertrag zimmer land beruf kunst haus : Bool) : Lage1 :=
  ⟨.ofBool selbst, .ofBool oft, .ofBool ertrag, .ofBool zimmer, .ofBool land, .ofBool beruf, .ofBool kunst, .ofBool haus⟩

/-- Die Tätigkeit zum Modell: öfter, oder vielen angeboten. -/
def taetigkeitZu (selbst oft ertrag : Bool) : Gewerbe.Taetigkeit := { selbstaendig := selbst, regelmaessig := oft, ertragsabsicht := ertrag }

/-- **Satz:** Bild 1 führt genau dann zu ‚Gewerbeberechtigung nötig‘, wenn die Tätigkeit nach dem Modell gewerbsmäßig ist (selbstständig, regelmäßig oder angeboten, mit Ertragsabsicht). -/
theorem gewerbsmaessig_wie_modell : ∀ selbst oft ertrag : Bool,
    auswerten (lage1 selbst oft ertrag false false false false false) bild1 = .gewerbe ↔ Gewerbe.gewerbsmaessig (taetigkeitZu selbst oft ertrag) = true := by
  decide +kernel

/-- **Satz:** Ohne Zimmervermietung führt Bild 2 genau dann zu ‚Gewerbeberechtigung nötig‘, wenn keine der gefragten Ausnahmen des § 2 greift. -/
theorem ueberhaupt_wie_modell : ∀ land beruf kunst haus : Bool,
    auswerten (lage1 true true true false land beruf kunst haus) bild1b = .gewerbe ↔
      Geltungsbereich2.ausnahme2 heute (.landForst (.ofBool land)) = some .nein ∧
      Geltungsbereich2.ausnahme2 heute (.freierBeruf (.ofBool beruf)) = some .nein ∧
      Geltungsbereich2.ausnahme2 heute (.kunst (.ofBool kunst)) = some .nein ∧
      Geltungsbereich2.ausnahme2 heute (.haeuslich (.ofBool haus) .ja) = some .nein := by
  decide +kernel

/-- **Satz:** Wird die Leistung vielen angeboten, gilt das nach dem Modell als Ausübung; ein einmaliges, nicht angebotenes Geschäft endet bei ‚keine Gewerbeberechtigung‘. -/
theorem ueberhaupt_anbieten :
    Geltungsbereich2.anbietenGleich heute .ja = some .ja ∧
    auswerten (lage1 true true true false false false false false) bild1 = .gewerbe ∧
    auswerten (lage1 true false true false false false false false) bild1 = .keinGewerbe := by
  decide +kernel

/-- **Satz:** Zimmer vermieten endet bei ‚Offen‘, gleich was die übrigen Antworten sind. -/
theorem ueberhaupt_zimmer : ∀ land beruf kunst haus : Bool,
    auswerten (lage1 true true true true land beruf kunst haus) bild1b = .zimmerOffen := by decide +kernel

def lage2 (eigen ausland strafe insolvenz : Bool) : Lage2 := ⟨.ofBool eigen, .ofBool ausland, .ofBool strafe, .ofBool insolvenz⟩

/-- Die Eingaben des Modells zu den Antworten in Bild 2. -/
def ausschlussZu (strafe insolvenz : Bool) : Gewerbe.Ausschluss :=
  { verurteilungen := if strafe then [{ freiheitsstrafeTage := 91 }] else [], insolvenzMangelsVermoegenUndEinsichtLaeuft := insolvenz }

def auslaenderZu (passt : Bool) : Voraussetzungen8.Auslaender14 :=
  { staatsvertrag := .ofBool passt, erwerbsaufenthalt := .nein, familie := none, eigenesAufenthaltsrechtImEwr := false }

/-- **Satz:** Bild 2 führt genau dann zu ‚Persönlich passt es‘, wenn die Person eigenberechtigt ist (§ 8), als Ausländer wie ein Inländer ausüben darf (§ 14) und kein Ausschluss nach § 13 vorliegt. -/
theorem voraussetzungen_wie_modell : ∀ eigen ausland strafe insolvenz : Bool,
    auswerten (lage2 eigen ausland strafe insolvenz) bild2 = .voraussetzungenDa ↔
      Voraussetzungen8.eigenberechtigung8 heute .natuerlich eigen = some .erfuellt ∧
      Voraussetzungen8.auslaenderDarf heute (auslaenderZu ausland) = some .wieInlaender ∧
      Gewerbe.ausschlussW .freiesGewerbe (ausschlussZu strafe insolvenz) = .nein := by
  decide +kernel

/-- **Satz:** Genau 90 Tage Freiheitsstrafe schließen nicht aus, 91 Tage schon (Schwelle in der Frage: über drei Monate). -/
theorem voraussetzungen_schwelle :
    Gewerbe.ausschlussW .freiesGewerbe { verurteilungen := [{ freiheitsstrafeTage := 90 }] } = .nein ∧
    Gewerbe.ausschlussW .freiesGewerbe (ausschlussZu true false) = .ja ∧
    Gewerbe.finanzAusschluss { geldstrafeCent := 72600, jahreSeitBestrafung := 0 } = false ∧
    Gewerbe.finanzAusschluss { geldstrafeCent := 72601, jahreSeitBestrafung := 4 } = true ∧
    Gewerbe.finanzAusschluss { geldstrafeCent := 72601, jahreSeitBestrafung := 5 } = false := by
  decide +kernel

def lage3 (liste befaehigung bescheid vermittlung : Bool) : Lage3 := ⟨.ofBool liste, .ofBool befaehigung, .ofBool bescheid, .ofBool vermittlung⟩

/-- **Satz:** Bild 4 folgt der Einordnung: nicht angeführt ist ein freies Gewerbe (ohne Befähigungsnachweis), angeführt braucht den Nachweis. -/
theorem beginn_wie_modell : ∀ b p v : Bool,
    auswerten (lage3 false b p v) bild3 = .anfangen ∧
    Gewerbe.befaehigungsnachweis (Gewerbe.einordnung (taetigkeitZu true true true) none none) = some false ∧
    (auswerten (lage3 true false p v) bild3 = .befaehigungOffen ∧
      Gewerbe.befaehigungsnachweis (Gewerbe.einordnung (taetigkeitZu true true true) none (some (.reglementiert Gewerbe.zFriseur))) = some true) := by
  decide +kernel

/-- **Satz:** Für jede Ziffer des § 94 sagt das Modell: Ohne rechtskräftigen Bescheid darf nur ein Gewerbe außerhalb des § 95 nach der vollständigen Anmeldung beginnen; die Gewerbe des § 95 nicht.
    Das Bild fragt genau danach. -/
theorem beginn_p95 :
    (Gewerbe.reglementiertZiffern.all fun z =>
      Anmeldung339.darfBeginnen heute z .ja (some heute) none .gewoehnlich == some (.gilt (.ofBool (!Baumeister99.paragraf95Ziffern.contains z)))) = true ∧
    auswerten (lage3 true true true false) bild3 = .bescheidAbwarten ∧
    auswerten (lage3 true true false false) bild3 = .anfangen ∧
    Anmeldung339.darfBeginnen heute 5 .ja (some heute) (some heute) .gewoehnlich = some (.gilt .ja) ∧
    Anmeldung339.darfBeginnen heute 55 .ja (some heute) none (.sicherheitsrelevanteRauchfangkehrertaetigkeit none) = some (.gilt .nein) := by
  decide +kernel

/-- **Satz:** Versicherungs-, Wertpapier- und Kreditvermittlung beginnen erst mit der Eintragung; das Bild sagt ‚Eintragung abwarten‘. -/
theorem beginn_eintragung :
    auswerten (lage3 true true false true) bild3 = .eintragungAbwarten ∧
    Anmeldung339.darfBeginnen heute 76 .ja (some heute) none (.versicherungsvermittlung none) = some (.gilt .nein) ∧
    Anmeldung339.darfBeginnen heute 76 .ja (some heute) none (.versicherungsvermittlung (some heute)) = some (.gilt .ja) ∧
    Anmeldung339.darfBeginnen heute 77 .ja (some heute) none (.wertpapiervermittler none) = some (.gilt .nein) := by
  decide +kernel

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem gewerbe_jedes_blatt :
    [lage1 false true true false false false false false, lage1 true true true false false false false false, ⟨.offen, .ja, .ja, .nein, .nein, .nein, .nein, .nein⟩].map (auswerten · bild1) =
      [.keinGewerbe, .gewerbe, .nachfragen] ∧
    [lage1 true true true true false false false false, lage1 true true true false true false false false, lage1 true true true false false false false true,
      lage1 true true true false false false false false, ⟨.ja, .ja, .ja, .offen, .nein, .nein, .nein, .nein⟩].map (auswerten · bild1b) =
      [.zimmerOffen, .ausgenommen, .hausOffen, .gewerbe, .nachfragen] ∧
    [lage2 false true false false, lage2 true false false false, lage2 true true true false, lage2 true true false false, ⟨.offen, .ja, .nein, .nein⟩].map (auswerten · bild2) =
      [.nichtEigenberechtigt, .auslandOffen, .ausschlussOffen, .voraussetzungenDa, .nachfragen] ∧
    [(⟨.offen, .ja, .nein, .nein⟩ : Lage3), lage3 true false false false, lage3 false false false false, lage3 true true true false,
      lage3 true true false true].map (auswerten · bild3) =
      [.listeOffen, .befaehigungOffen, .anfangen, .bescheidAbwarten, .eintragungAbwarten] := by
  decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘ steht in einem Bild. -/
theorem gewerbe_offen_sichtbar : offeneGezeichnet (L := Lage1) Blatt.kasten [bild1, bild1b] = true ∧ offeneGezeichnet Blatt.kasten [bild2] = true ∧ offeneGezeichnet Blatt.kasten [bild3] = true := by
  decide +kernel

/-- **Satz:** Die Bilder beginnen bei der ersten Frage. -/
theorem gewerbe_anfang :
    (diagramm1.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["selbst"] ∧
    (diagramm1b.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["zimmer"] ∧
    (diagramm2.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["eigen"] ∧
    (diagramm3.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["liste"] := by decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem gewerbe_verlinkt : alleKnotenVerlinkt diagramm1 = true ∧ alleKnotenVerlinkt diagramm1b = true ∧ alleKnotenVerlinkt diagramm2 = true ∧ alleKnotenVerlinkt diagramm3 = true := by
  decide +kernel

/-- **Satz:** Die Bilder sind wohlgeformt. -/
theorem gewerbe_wohlgeformt : diagramm1.Wohlgeformt ∧ diagramm1b.Wohlgeformt ∧ diagramm2.Wohlgeformt ∧ diagramm3.Wohlgeformt := by decide +kernel

end AustrianLawLean.GewO.DiagrammGewerbe
