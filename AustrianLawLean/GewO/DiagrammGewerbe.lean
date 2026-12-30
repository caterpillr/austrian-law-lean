import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.GewO.Geltungsbereich2
import AustrianLawLean.GewO.Gewerbe
import AustrianLawLean.GewO.Voraussetzungen8
import AustrianLawLean.GewO.Anmeldung339
import AustrianLawLean.GewO.Geschaeftsfuehrer39

/-!
# Entscheidungsbaum ‚Brauche ich eine Gewerbeberechtigung, und welche?‘

Vier Bilder: (1) ob die Tätigkeit gewerblich ist (§ 1), (2) ob eine Ausnahme des § 2 greift, (3) ob die persönlichen Voraussetzungen passen (§§ 8, 13, 14, 39 Abs 1 zum Wohnsitz), (4) welches Gewerbe es ist und ab wann man anfangen darf
(§§ 5, 16, 94, 95, 339, 340 GewO). Fassung: RIS, Stand 30. Dezember 2026: § 1 (`NOR40204188`), § 2 (`NOR40282671`), § 5 (`NOR40194266`), § 8 (`NOR40032551`), § 13 (`NOR40263411`),
§ 14 (`NOR40204189`), § 16 (`NOR40058312`), § 19 (`NOR40224716`), § 39 (`NOR40215009`, auch Abs 1 zum Wohnsitz), § 2 GütbefG (`NOR40242602`), § 2 GelverkG (`NOR40147505`), § 94 (`NOR40194282`), § 95 (`NOR40084840`), § 111 (`NOR40194284`), § 340 (`NOR40272180`).
Am 1. Jänner 2027 sind alle gelesenen Bestimmungen der Gewerbeordnung unverändert.

## Befunde

* **Befund:** Nebenberuflich und klein ist nicht gewerbefrei: Wer selbstständig, wiederholt und auf Gewinn aus ist, braucht eine Berechtigung, außer eine Ausnahme des § 2 greift (`ueberhaupt_wie_modell`).
* **Befund:** Beim freien und beim reglementierten Gewerbe darf man ab der vollständigen Anmeldung anfangen, bei den Gewerben des § 95 erst mit dem rechtskräftigen Bescheid (`beginn_wie_modell`).

## Zweifel

* **Zimmer vermieten:** Ob die Vermietung Vermögensverwaltung, häusliche Nebenbeschäftigung (Privatzimmervermietung, Landesrecht) oder Gastgewerbe ist, hängt von den Umständen ab. Der Baum endet
  bei ‚Offen‘. Zur Abgrenzung wurden nur Rechtssätze zur häuslichen Nebenbeschäftigung gelesen (VwGH Ro 2021/05/0012, Ra 2023/05/0246), zur Vermögensverwaltung keine. Ra 2023/05/0246 erging zur Vermietung.
* **Ausschlussgründe:** Die Fragen nennen Insolvenz mangels Vermögens und Entziehung; die übrigen Gründe (Versicherungs- und Kreditvermittlung, § 13 Abs 4; Feststellungsbescheid, Abs 8) stehen
  in der Liste auf der Seite. Vergleichbare Taten im Ausland und die Gewerbe mit Sonderausschlüssen stehen im Modell (`Gewerbe.ausschlussW`), im Bild führt jeder Zweifel zu ‚Offen‘.
* **Wohnsitz:** Wer nicht in Österreich wohnt und keine der Ausnahmen des § 39 Abs 1 Z 2 und 3 hat, endet bei ‚Offen‘, auch wenn ein Übereinkommen nach Z 1 die Vollstreckung sichert.
* **Teilgewerbe (§ 31):** Die 1. Teilgewerbe-Verordnung ist außer Kraft (§ 376 Z 62). Eine andere Verordnung wurde nicht gefunden (Suche im RIS, nicht erschöpfend); das Bild fragt deshalb nicht danach.
* **Güterbeförderung:** Die Konzessionspflicht des § 2 GütbefG greift bei Kraftfahrzeugen über 3,5 t, grenzüberschreitend ab über 2,5 t (§ 1 Abs 1), und hat Ausnahmen (§ 4). Die Frage trennt das nicht, der Kasten ist ‚Offen‘.

## Nicht modelliert

* Ob eine Tätigkeit unter eine bestimmte Ziffer des § 94 fällt; ob sie eine einfache Tätigkeit nach § 31 Abs 1 ist; Industriebetriebe (§ 7); Fortbetrieb, Pacht, Nebenrechte, juristische
  Personen und Gesellschaften; Verbote nach anderen Gesetzen; die Gesetze für Personen- und Güterbeförderung; Sozialversicherung, Steuern und die Betriebsanlage (eigener Baum).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gewerbeberechtigung als Entscheidungsbaum | `gewerbsmaessig_wie_modell`, `ueberhaupt_weiss_nicht`, `ueberhaupt_wie_modell`, `voraussetzungen_wie_modell`, `voraussetzungen_wohnsitz`, `beginn_wie_modell`, `beginn_p95`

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
  /-- Auch Nebengewerbe und Buschenschank. -/
  landForst : Wertung
  freierBeruf : Wertung
  /-- Eigenschöpferische Kunst, musikalische und literarische Darbietungen (§ 2 Abs 1 Z 17), Unterricht. -/
  kunstUnterricht : Wertung
  haeuslichOderEinfach : Wertung
  /-- Bank, Zahlungsdienst, Versicherung, Wetten, Theater, Kino, Schausteller, Zeitung, Stromerzeuger, Berg- oder Schiführer, Bahn, Schiff, Flug, Linienbus. -/
  eigenesGesetz : Wertung

inductive Blatt where
  | keinGewerbe
  | zimmerOffen
  | ausgenommen
  | hausOffen
  | gewerblich
  | eigenesOffen
  | gewerbe
  | nachfragen
  /- Bild 2 -/
  | nichtEigenberechtigt
  | auslandOffen
  | ausschlussOffen
  | voraussetzungenDa
  | wohnsitzOffen
  /- Bild 3 -/
  | befoerderungOffen
  | listeOffen
  | befaehigungOffen
  | anfangen
  | bescheidAbwarten
  | eintragungAbwarten
  deriving DecidableEq, Repr

def bild1 : Baum Lage1 Blatt :=
  .fragen3 "selbst" "Arbeiten Sie auf eigene\nRechnung und Gefahr?" Lage1.selbststaendig "NOR40204188" (linkG `gewerbsmaessig)
    (.fragen3 "oft" "Öfter, länger, vielen\nangeboten (Inserat, Website)\noder in einer Ausschreibung,\noder wollen Sie es\nwieder tun?" Lage1.wiederholt "NOR40204188" (linkB `anbietenGleich)
      (.fragen3 "ertrag" "Wollen Sie Ertrag oder einen\nwirtschaftlichen Vorteil\n(auch für einen guten Zweck)?" Lage1.ertrag "NOR40204188" (linkG `gewerbsmaessig)
        (.blatt .gewerblich) (.blatt .keinGewerbe) (.blatt .nachfragen))
      (.blatt .keinGewerbe) (.blatt .nachfragen))
    (.blatt .keinGewerbe) (.blatt .nachfragen)

/-- Die Ausnahmen, wenn die Tätigkeit nach Bild 1 gewerbsmäßig ist. -/
def bild1b : Baum Lage1 Blatt :=
  .fragen3 "eigenes" "Bank, Zahlungsdienst,\nVersicherung, Wetten,\nTheater, Kino, Schausteller,\nZeitung, Stromerzeuger,\nBerg- oder Skiführer, Bahn,\nSchiff, Flug, Linienbus?" Lage1.eigenesGesetz "NOR40282671" (linkB `ausnahme2)
    (.blatt .eigenesOffen)
    (.fragen3 "zimmer" "Geht es ums Vermieten\nvon Zimmern, Wohnungen\noder Ferienwohnungen?" Lage1.zimmer "NOR40194284" (linkB `ausnahme2)
      (.blatt .zimmerOffen)
      (.fragen2 "land" "Land- oder Forstwirtschaft,\nauch Nebengewerbe oder\nBuschenschank, und halten\nSie deren Grenzen ein\n(Liste unten)?" Lage1.landForst "NOR40282671" (linkB `ausnahme2) .nachfragen
        (.blatt .ausgenommen)
        (.fragen2 "beruf" "Gesetzlich geregelter\nGesundheitsberuf (etwa\nArzt, Psychotherapie, Pflege\nmit Ausbildung, Hebamme,\nTierarzt, Apotheke), Anwalt,\nNotar, Ziviltechniker,\nbestellte Steuerberatung\noder Buchhaltung?" Lage1.freierBeruf "NOR40282671" (linkB `ausnahme2) .nachfragen
          (.blatt .ausgenommen)
          (.fragen2 "kunst" "Selbst geschaffene Kunst\noder Literatur, Auftritte\nmit Musik oder Lesungen,\nPrivatunterricht,\nErziehung?" Lage1.kunstUnterricht "NOR40282671" (linkB `ausnahme2) .nachfragen
            (.blatt .ausgenommen)
            (.fragen3 "haus" "Wie Hausarbeit, nebenbei,\nnur von den Leuten im\nHaushalt, oder einfachste\nLohnarbeit?" Lage1.haeuslichOderEinfach "NOR40282671" (linkB `ausnahme2)
              (.blatt .hausOffen) (.blatt .gewerbe) (.blatt .hausOffen)))))
      (.blatt .nachfragen))
    (.blatt .eigenesOffen)

/-! ## Bild 2: Persönliche Voraussetzungen -/

structure Lage2 where
  eigenberechtigt : Wertung
  /-- Staatsvertrag (EU, EWR, Schweiz und andere) oder erlaubter Aufenthalt mit Erwerbstätigkeit. -/
  auslandPasst : Wertung
  /-- Nicht getilgte Gerichtsstrafe oder Finanzstrafe, die ausschließt. -/
  strafe : Wertung
  /-- § 13 Abs 3 und 5: Insolvenz mangels Vermögens, noch in der Insolvenzdatei, auch bei einer Gesellschaft unter maßgebendem Einfluss. -/
  insolvenz : Wertung
  /-- § 13 Abs 4, 6 und 8 und die übrigen Gründe der Liste: Entziehung, Aberkennung, Sperre. -/
  entzug : Wertung
  /-- § 39 Abs 1: Wohnsitz in Österreich. -/
  inland : Wertung
  /-- § 39 Abs 1 Z 2 und 3: EWR-Bürger mit Wohnsitz im EWR oder Schweizer mit Wohnsitz in der Schweiz oder im EWR. -/
  ausnahme39 : Wertung

def bild2 : Baum Lage2 Blatt :=
  .fragen3 "eigen" "Volljährig und Geschäfte\nselbst führen dürfen?" Lage2.eigenberechtigt "NOR40032551" (linkV `eigenberechtigung8)
    (.fragen2 "ausland" "Österreich, EU, EWR,\nSchweiz oder Staatsvertrag,\nFamilie mit EU-Aufent-\nhaltsrecht, oder Aufent-\nhalt (auch Asyl), der\nselbstständige Arbeit\nerlaubt?" Lage2.auslandPasst "NOR40204189" (linkV `auslaenderDarf) .auslandOffen
      (.fragen2 "strafe" "Ausschließende Strafe aus\nder Liste unten (Gericht:\nnicht getilgt, Finanzstrafe:\nkeine 5 Jahre her)?" Lage2.strafe "NOR40263411" (linkG `ausschlussW) .ausschlussOffen
        (.blatt .ausschlussOffen)
        (.fragen2 "insolvenz" "Insolvenz mangels Vermögens,\nnoch in der Insolvenzdatei,\nbei Ihnen oder einer Firma,\nauf die Sie maßgebend Einfluss\nhaben oder hatten?" Lage2.insolvenz "NOR40263411" (linkG `ausschlussW) .ausschlussOffen
          (.blatt .ausschlussOffen)
          (.fragen2 "entzug" "Gewerbe entzogen oder\naberkannt, oder ein anderer\nGrund aus der Liste unten\n(etwa Insolvenz bei Versiche-\nrungs-, Kreditvermittlung)?" Lage2.entzug "NOR40263411" (linkG `ausschlussW) .ausschlussOffen
            (.blatt .ausschlussOffen)
            (.fragen2 "wohnsitz" "Wohnen Sie in Österreich?" Lage2.inland "NOR40215009" (docs `AustrianLawLean.GewO.Geschaeftsfuehrer39 `AustrianLawLean.GewO.Geschaeftsfuehrer39.bestellpflicht) .wohnsitzOffen
              (.blatt .voraussetzungenDa)
              (.fragen2 "ausnahme39" "EWR-Staatsangehörigkeit und\nWohnsitz im EWR, oder\nSchweizer Staatsangehörigkeit\nund Wohnsitz in der Schweiz\noder im EWR?" Lage2.ausnahme39 "NOR40215009" (docs `AustrianLawLean.GewO.Geschaeftsfuehrer39 `AustrianLawLean.GewO.Geschaeftsfuehrer39.wohnsitzPflichtEntfaellt) .wohnsitzOffen
                (.blatt .voraussetzungenDa) (.blatt .wohnsitzOffen))))))
      (.blatt .auslandOffen))
    (.blatt .nichtEigenberechtigt) (.blatt .nachfragen)

/-! ## Bild 3: Welches Gewerbe, und ab wann? -/

structure Lage3 where
  /-- Personen oder Güter mit Kraftfahrzeugen befördern (Gelegenheitsverkehrs-Gesetz, Güterbeförderungsgesetz; nicht im Modell). -/
  befoerderung : Wertung
  /-- In § 94 angeführt oder ein Teilgewerbe nach § 31. -/
  liste : Wertung
  befaehigung : Wertung
  /-- Ein Gewerbe des § 95 oder die sicherheitsrelevante Arbeit der Rauchfangkehrer. -/
  bescheidGewerbe : Wertung
  /-- Versicherungs-, Wertpapier- oder Kreditvermittlung. -/
  vermittlung : Wertung

def bild3 : Baum Lage3 Blatt :=
  .fragen3 "auto" "Personen oder Güter mit\ndem Auto befördern (Taxi,\nMietwagen, Lieferfahrten)?" Lage3.befoerderung "NOR40147505" (docs `AustrianLawLean.GewO.DiagrammGewerbe `AustrianLawLean.GewO.DiagrammGewerbe.bild3)
    (.blatt .befoerderungOffen)
    (.fragen3 "liste" "Reglementiertes Gewerbe\n(Liste unten)?" Lage3.liste "NOR40194282" (linkG `einordnung)
      (.fragen2 "nachweis" "Befähigung nachweisbar\n(Prüfung, Schule, Praxis)?" Lage3.befaehigung "NOR40058312" (linkG `befaehigungsnachweis) .befaehigungOffen
        (.fragen2 "p95" "Gewerbe mit Bescheid\nvor Beginn (Liste\nunten)?" Lage3.bescheidGewerbe "NOR40084840" (linkA `darfBeginnen) .listeOffen
          (.blatt .bescheidAbwarten)
          (.fragen2 "vermittlung" "Versicherungs-, Wertpapier-\noder Kreditvermittlung?" Lage3.vermittlung "NOR40272180" (linkA `darfBeginnen) .listeOffen
            (.blatt .eintragungAbwarten) (.blatt .anfangen)))
        (.blatt .befaehigungOffen))
      (.blatt .anfangen)
      (.blatt .listeOffen))
    (.blatt .befoerderungOffen)

def Blatt.kasten : Blatt → Kasten
  | .keinGewerbe => ⟨"keins", "Keine Gewerbeberechtigung:\nEs fehlt Selbstständigkeit,\nWiederholung oder Vorteil.\nDie Tatsachen zählen.", .ende, "NOR40204188", linkG `gewerbsmaessig⟩
  | .zimmerOffen => ⟨"zimmer-offen", "Offen: Bloßes Vermieten ist\noft kein Gewerbe, Zimmer\nmit Leistungen oft Gast-\ngewerbe. Vorher bei der\nBehörde fragen.", .ende, "NOR40194284", linkB `ausnahme2⟩
  | .ausgenommen => ⟨"ausgenommen", "Nicht nach der Gewerbe-\nordnung, soweit die Ausnahme\nwirklich passt. Betreuung,\nMassage, Fußpflege, Lebens-,\nSozial- und Unternehmens-\nberatung sind Gewerbe. Eigene\nGesetze und Kammern: klären,\nob Sie dürfen.", .ende, "NOR40282671", linkB `ausnahme2⟩
  | .hausOffen => ⟨"haus-offen", "Offen, vielleicht\nausgenommen. Bei der\nWirtschaftskammer fragen,\nbis dahin nicht anfangen.", .ende, "NOR40282671", linkB `ausnahme2⟩
  | .gewerblich => ⟨"gewerblich", "Gewerblich. Jetzt die\nAusnahmen prüfen:\nBild 2.", .ende, "NOR40204188", linkG `gewerbsmaessig⟩
  | .eigenesOffen => ⟨"eigenes-offen", "Offen: Nicht nach der\nGewerbeordnung, aber eigene\nGesetze verlangen oft eine\nKonzession oder Erlaubnis.\nVor dem Anfangen klären.", .ende, "NOR40282671", linkB `ausnahme2⟩
  | .gewerbe => ⟨"gewerbe", "Gewerbeberechtigung nötig.\nWeiter mit Bild 3.", .ende, "NOR40204188", linkG `einordnung⟩
  | .nachfragen => ⟨"nachfragen", "Offen: Vor dem\nAnfangen bei\nBehörde oder\nWirtschafts-\nkammer fragen.", .ende, "NOR40204188", linkG `einordnung⟩
  | .nichtEigenberechtigt => ⟨"nichteigen", "Selbst anmelden\ngeht nicht. Im\nErbfall gibt es\neinen Weg mit\nVertreter und\nGeschäftsführer.", .ende, "NOR40032551", linkV `anmeldungTrotzdem8⟩
  | .auslandOffen => ⟨"ausland-offen", "Offen: Nicht\nanfangen. Ob\nAufenthalt oder\nVertrag selbst-\nständige Arbeit\nerlauben, bei der\nBehörde klären.", .ende, "NOR40204189", linkV `auslaenderDarf⟩
  | .ausschlussOffen => ⟨"aus-offen", "Vermutlich ausgeschlossen.\nNicht anfangen, bei der\nBehörde fragen. Nachsicht\ngibt es nicht bei jedem\nGrund.", .ende, "NOR40263411", linkG `ausschlussW⟩
  | .voraussetzungenDa => ⟨"voraus-ja", "Persönlich passt es.\nWeiter mit Bild 4.", .ende, "NOR40263411", linkG `ausschlussW⟩
  | .wohnsitzOffen => ⟨"wohnsitz-offen", "Offen: Meist brauchen Sie\neinen Geschäftsführer. Vorher\nnicht anfangen, bei der\nBehörde fragen.", .ende, "NOR40215009", docs `AustrianLawLean.GewO.Geschaeftsfuehrer39 `AustrianLawLean.GewO.Geschaeftsfuehrer39.bestellpflicht⟩
  | .befoerderungOffen => ⟨"fahrten", "Offen: Eigene Gesetze.\nPersonen brauchen eine\nKonzession, Güter oft\n(Ausnahmen). Wirtschafts-\nkammer fragen, vorher\nnicht anfangen.", .ende, "NOR40147505", docs `AustrianLawLean.GewO.DiagrammGewerbe `AustrianLawLean.GewO.DiagrammGewerbe.bild3⟩
  | .listeOffen => ⟨"liste-offen", "Offen: Wirtschaftskammer\noder Behörde fragen. Bis\ndahin nicht anfangen.", .ende, "NOR40194282", linkG `einordnung⟩
  | .befaehigungOffen => ⟨"befaeh-offen", "Noch nicht anfangen:\nBefähigung feststellen lassen\noder Geschäftsführer\nanstellen (mindestens halbe\nArbeitszeit, voll versichert;\nbei manchen Gewerben mit\nGenehmigung). Nicht bei\nRauchfangkehrern.", .ende, "NOR40224716", linkG `befaehigungsnachweis⟩
  | .anfangen => ⟨"anfangen", "Anfangen, wenn alle Voraus-\nsetzungen wirklich erfüllt\nsind und Anmeldung samt\nNachweisen eingelangt ist.\nFehlt etwas: Untersagung,\nStrafe möglich. Lokal oder\nWerkstatt: erst Betriebs-\nanlage prüfen.", .ende, "NOR40272180", linkA `tagDerAnmeldung⟩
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
def lage1 (selbst oft ertrag zimmer land beruf kunst haus : Bool) (eigenes : Bool := false) : Lage1 :=
  ⟨.ofBool selbst, .ofBool oft, .ofBool ertrag, .ofBool zimmer, .ofBool land, .ofBool beruf, .ofBool kunst, .ofBool haus, .ofBool eigenes⟩

/-- Die Tätigkeit zum Modell: öfter, oder vielen angeboten. -/
def taetigkeitZu (selbst oft ertrag : Bool) : Gewerbe.Taetigkeit := { selbstaendig := selbst, regelmaessig := oft, ertragsabsicht := ertrag }

/-- **Satz:** Bild 1 führt genau dann zu ‚Gewerblich‘, wenn die Tätigkeit nach dem Modell gewerbsmäßig ist (selbstständig, regelmäßig oder angeboten, mit Ertragsabsicht). -/
theorem gewerbsmaessig_wie_modell : ∀ selbst oft ertrag : Bool,
    auswerten (lage1 selbst oft ertrag false false false false false) bild1 = .gewerblich ↔ Gewerbe.gewerbsmaessig (taetigkeitZu selbst oft ertrag) = true := by
  decide +kernel

/-- **Satz:** Ohne Zimmervermietung führt Bild 2 genau dann zu ‚Gewerbeberechtigung nötig‘, wenn keine der gefragten Ausnahmen des § 2 greift. Die Ausnahme-Merkmale sind Eingaben. -/
theorem ueberhaupt_wie_modell : ∀ eigenes land beruf kunst haus : Bool,
    auswerten (lage1 true true true false land beruf kunst haus eigenes) bild1b = .gewerbe ↔
      Geltungsbereich2.ausnahme2 heute (.eigenesRecht (.ofBool eigenes)) = some .nein ∧
      Geltungsbereich2.ausnahme2 heute (.landForst (.ofBool land)) = some .nein ∧
      Geltungsbereich2.ausnahme2 heute (.freierBeruf (.ofBool beruf)) = some .nein ∧
      Geltungsbereich2.ausnahme2 heute (.kunst (.ofBool kunst)) = some .nein ∧
      Geltungsbereich2.ausnahme2 heute (.haeuslich (.ofBool haus) .ja) = some .nein := by
  decide +kernel

/-- **Satz:** Wird die Leistung vielen oder bei Ausschreibungen angeboten, gilt das nach dem Modell als Ausübung; ein einmaliges, nicht angebotenes Geschäft endet bei ‚keine Gewerbeberechtigung‘. -/
theorem ueberhaupt_anbieten :
    Geltungsbereich2.anbietenGleich heute .ja .nein .nein = some .ja ∧
    Geltungsbereich2.anbietenGleich heute .nein .ja .nein = some .ja ∧
    auswerten (lage1 true true true false false false false false) bild1 = .gewerblich ∧
    auswerten (lage1 true false true false false false false false) bild1 = .keinGewerbe := by
  decide +kernel

/-- **Satz:** ‚Weiß nicht‘ in Bild 1 (Wiederholung, Vorteil) und in Bild 2 führt nie zu ‚keine Gewerbeberechtigung‘ oder ‚ausgenommen‘, sondern zu ‚Offen‘. -/
theorem ueberhaupt_weiss_nicht :
    auswerten (⟨.ja, .offen, .ja, .nein, .nein, .nein, .nein, .nein, .nein⟩ : Lage1) bild1 = .nachfragen ∧
    auswerten (⟨.ja, .ja, .offen, .nein, .nein, .nein, .nein, .nein, .nein⟩ : Lage1) bild1 = .nachfragen ∧
    auswerten (⟨.ja, .ja, .ja, .nein, .nein, .nein, .nein, .nein, .offen⟩ : Lage1) bild1b = .eigenesOffen ∧
    auswerten (⟨.ja, .ja, .ja, .nein, .offen, .nein, .nein, .nein, .nein⟩ : Lage1) bild1b = .nachfragen ∧
    auswerten (⟨.ja, .ja, .ja, .nein, .nein, .offen, .nein, .nein, .nein⟩ : Lage1) bild1b = .nachfragen ∧
    auswerten (⟨.ja, .ja, .ja, .nein, .nein, .nein, .offen, .nein, .nein⟩ : Lage1) bild1b = .nachfragen := by
  decide +kernel

/-- **Satz:** Zimmer vermieten endet bei ‚Offen‘, gleich was die übrigen Antworten sind. -/
theorem ueberhaupt_zimmer : ∀ land beruf kunst haus : Bool,
    auswerten (lage1 true true true true land beruf kunst haus) bild1b = .zimmerOffen := by decide +kernel

def lage2 (eigen ausland strafe insolvenz : Bool) (entzug : Bool := false) (inland : Bool := true) (ausnahme : Bool := false) : Lage2 :=
  ⟨.ofBool eigen, .ofBool ausland, .ofBool strafe, .ofBool insolvenz, .ofBool entzug, .ofBool inland, .ofBool ausnahme⟩

/-- Die Eingaben des Modells zu den Antworten in Bild 2. -/
def ausschlussZu (strafe insolvenz : Bool) (entzug : Bool := false) : Gewerbe.Ausschluss :=
  { verurteilungen := if strafe then [{ freiheitsstrafeTage := 91 }] else [], insolvenzMangelsVermoegenUndEinsichtLaeuft := insolvenz,
    weitere := if entzug then [⟨.entziehung, .jedesGewerbe, .ja⟩] else [] }

def auslaenderZu (passt : Bool) : Voraussetzungen8.Auslaender14 :=
  { staatsvertrag := .ofBool passt, erwerbsaufenthalt := .nein, familie := none, eigenesAufenthaltsrechtImEwr := false }

/-- **Satz:** Bild 2 führt genau dann zu ‚Persönlich passt es‘, wenn die Person eigenberechtigt ist (§ 8), als Ausländer wie ein Inländer ausüben darf (§ 14) und kein Ausschluss nach § 13 vorliegt. -/
theorem voraussetzungen_wie_modell : ∀ eigen ausland strafe insolvenz entzug : Bool,
    auswerten (lage2 eigen ausland strafe insolvenz entzug) bild2 = .voraussetzungenDa ↔
      Voraussetzungen8.eigenberechtigung8 heute .natuerlich eigen = some .erfuellt ∧
      Voraussetzungen8.auslaenderDarf heute (auslaenderZu ausland) = some .wieInlaender ∧
      Gewerbe.ausschlussW .freiesGewerbe (ausschlussZu strafe insolvenz entzug) = .nein := by
  decide +kernel

/-- Die Antworten zum Wohnsitz nach den Merkmalen des § 39 Abs 1. -/
def wohnsitzZu (b : Geschaeftsfuehrer39.Buergerschaft) (w : Geschaeftsfuehrer39.Wohnsitz) : Lage2 :=
  lage2 true true false false false (decide (w = .inland)) (Geschaeftsfuehrer39.wohnsitzPflichtEntfaellt false b w)

/-- **Satz:** Ohne Übereinkommen sagt Bild 3 genau dann ‚Persönlich passt es‘, wenn wegen des Wohnsitzes kein Geschäftsführer zu bestellen ist (Befähigung vorausgesetzt), für jede Staatsangehörigkeit und jeden Wohnsitz;
    sonst ‚Offen‘. -/
theorem voraussetzungen_wohnsitz :
    ([.ewr, .schweiz, .drittstaat true, .drittstaat false] : List Geschaeftsfuehrer39.Buergerschaft).all (fun b =>
      ([.inland, .ewr, .schweiz, .anderswo] : List Geschaeftsfuehrer39.Wohnsitz).all fun w =>
        auswerten (wohnsitzZu b w) bild2 == (if Geschaeftsfuehrer39.bestellpflichtig false false b w then .wohnsitzOffen else .voraussetzungenDa)) = true := by
  decide +kernel

/-- **Satz:** Jeder der drei Wege, die die Ausländerfrage nennt (Staatsvertrag, erlaubter Erwerbsaufenthalt, Familie mit EU-Aufenthaltsrecht), genügt nach dem Modell. -/
theorem voraussetzungen_auslaender_wege :
    Voraussetzungen8.auslaenderDarf heute (auslaenderZu true) = some .wieInlaender ∧
    Voraussetzungen8.auslaenderDarf heute { staatsvertrag := .nein, erwerbsaufenthalt := .ja, familie := none, eigenesAufenthaltsrechtImEwr := false } = some .wieInlaender ∧
    Voraussetzungen8.auslaenderDarf heute { staatsvertrag := .nein, erwerbsaufenthalt := .nein, familie := some .ehegatteOderPartner, eigenesAufenthaltsrechtImEwr := true } = some .wieInlaender := by
  decide +kernel

/-- **Satz:** Genau 90 Tage Freiheitsstrafe schließen nicht aus, 91 Tage schon (Schwelle in der Frage: über drei Monate). -/
theorem voraussetzungen_schwelle :
    Gewerbe.ausschlussW .freiesGewerbe { verurteilungen := [{ freiheitsstrafeTage := 90 }] } = .nein ∧
    Gewerbe.ausschlussW .freiesGewerbe (ausschlussZu true false) = .ja ∧
    Gewerbe.finanzAusschluss { geldstrafeCent := 72600, jahreSeitBestrafung := 0 } = false ∧
    Gewerbe.finanzAusschluss { geldstrafeCent := 72601, jahreSeitBestrafung := 4 } = true ∧
    Gewerbe.finanzAusschluss { geldstrafeCent := 72601, jahreSeitBestrafung := 5 } = false := by
  decide +kernel

def lage3 (liste befaehigung bescheid vermittlung : Bool) (auto : Bool := false) : Lage3 := ⟨.ofBool auto, .ofBool liste, .ofBool befaehigung, .ofBool bescheid, .ofBool vermittlung⟩

/-- **Satz:** Ohne Beförderungsfahrten folgt Bild 4 an drei Proben der Einordnung: Nicht angeführt ist ein freies Gewerbe (ohne Befähigungsnachweis), angeführt braucht den Nachweis.
    Die Vorfrage nach den Fahrten ist nicht im Modell. -/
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

/-- **Satz:** Fahrten mit Personen oder Gütern und ‚weiß nicht‘ dazu enden bei ‚Offen‘, gleich was die übrigen Antworten sind. -/
theorem beginn_fahrten : ∀ l b p v : Bool,
    auswerten (lage3 l b p v true) bild3 = .befoerderungOffen ∧
    auswerten (⟨.offen, .ofBool l, .ofBool b, .ofBool p, .ofBool v⟩ : Lage3) bild3 = .befoerderungOffen := by
  decide +kernel

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem gewerbe_jedes_blatt :
    [lage1 false true true false false false false false, lage1 true true true false false false false false, ⟨.offen, .ja, .ja, .nein, .nein, .nein, .nein, .nein, .nein⟩].map (auswerten · bild1) =
      [.keinGewerbe, .gewerblich, .nachfragen] ∧
    [lage1 true true true false false false false false true, lage1 true true true true false false false false, lage1 true true true false true false false false,
      lage1 true true true false false false false true, lage1 true true true false false false false false, ⟨.ja, .ja, .ja, .offen, .nein, .nein, .nein, .nein, .nein⟩].map (auswerten · bild1b) =
      [.eigenesOffen, .zimmerOffen, .ausgenommen, .hausOffen, .gewerbe, .nachfragen] ∧
    [lage2 false true false false, lage2 true false false false, lage2 true true true false, lage2 true true false false, ⟨.offen, .ja, .nein, .nein, .nein, .ja, .nein⟩,
      lage2 true true false false false false false].map (auswerten · bild2) =
      [.nichtEigenberechtigt, .auslandOffen, .ausschlussOffen, .voraussetzungenDa, .nachfragen, .wohnsitzOffen] ∧
    [lage3 false false false false true, ⟨.nein, .offen, .ja, .nein, .nein⟩, lage3 true false false false, lage3 false false false false, lage3 true true true false,
      lage3 true true false true].map (auswerten · bild3) =
      [.befoerderungOffen, .listeOffen, .befaehigungOffen, .anfangen, .bescheidAbwarten, .eintragungAbwarten] := by
  decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘ steht in einem Bild. -/
theorem gewerbe_offen_sichtbar : offeneGezeichnet (L := Lage1) Blatt.kasten [bild1, bild1b] = true ∧ offeneGezeichnet Blatt.kasten [bild2] = true ∧ offeneGezeichnet Blatt.kasten [bild3] = true := by
  decide +kernel

/-- **Satz:** Die Bilder beginnen bei der ersten Frage. -/
theorem gewerbe_anfang :
    (diagramm1.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["selbst"] ∧
    (diagramm1b.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["eigenes"] ∧
    (diagramm2.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["eigen"] ∧
    (diagramm3.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["auto"] := by decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem gewerbe_verlinkt : alleKnotenVerlinkt diagramm1 = true ∧ alleKnotenVerlinkt diagramm1b = true ∧ alleKnotenVerlinkt diagramm2 = true ∧ alleKnotenVerlinkt diagramm3 = true := by
  decide +kernel

/-- **Satz:** Die Bilder sind wohlgeformt. -/
theorem gewerbe_wohlgeformt : diagramm1.Wohlgeformt ∧ diagramm1b.Wohlgeformt ∧ diagramm2.Wohlgeformt ∧ diagramm3.Wohlgeformt := by decide +kernel

end AustrianLawLean.GewO.DiagrammGewerbe
