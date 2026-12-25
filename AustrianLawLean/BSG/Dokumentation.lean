import AustrianLawLean.BSG.Einrichtung

/-!
# Blutspende: Dokumentation, Aufbewahrung, Meldung und Verschwiegenheit (§§ 11, 13 BSG 1999)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Blutsicherheitsgesetz 1999 (BSG 1999), Gesetzesnummer `10011145`:
§ 11 (`NOR40061668`), § 13 (`NOR12143071`), § 29 (`NOR40217469`).

Frühere Fassung, gelesen am 25. Dezember 2026: § 11 bis 30. Dezember 2004 (`NOR12143069`): Die Dokumentation war „durch mindestens zehn
Jahre“ bereitzuhalten.

Zitat (RIS, geltende Fassung):
* **§ 11 Abs 5 BSG 1999:** „Die Dokumentation ist durch mindestens fünfzehn Jahre - jene Teile, die für die lückenlose
  Nachvollziehbarkeit der Transfusionskette unerlässlich sind durch mindestens dreißig Jahre - zur jederzeitigen Einsichtnahme durch die
  nach diesem Bundesgesetz zuständigen Kontrollorgane bereitzuhalten.“
* **§ 11 Abs 6 BSG 1999:** „jeden ernsten Zwischenfall und jede ernste unerwünschte Reaktion im Zusammenhang mit der Gewinnung oder
  Testung von Blut und Blutbestandteilen, bei denen der Verdacht besteht, dass sie Einfluss auf die Qualität des Produktes oder die
  Sicherheit des Empfängers haben können, unverzüglich“ zu melden.
* **§ 13 Abs 2 BSG 1999:** „Die Verschwiegenheitspflicht besteht nicht, wenn 1. die durch die Offenbarung des Geheimnisses bedrohte
  Person die in der Blutspendeeinrichtung tätige oder tätig gewesene Person von der Geheimhaltung entbunden hat oder 2. die Offenbarung
  des Geheimnisses nach Art und Inhalt zum Schutz höherwertiger Interessen der öffentlichen Gesundheitspflege oder der Rechtspflege
  unbedingt erforderlich ist.“

## Rechtsprechung

Suchweg am 25. Dezember 2026: Suchworte ‚Blutsicherheitsgesetz‘ und ‚Blutspendeeinrichtung‘ bei allen Gerichten, Normen ‚BSG 1999 § 11‘
und ‚BSG 1999 § 13‘ bei `Justiz` (keine Treffer). Keine Entscheidung zu Dokumentation, Aufbewahrung oder Verschwiegenheit.

## Geltungsbeginn

§ 29 Abs 1: Anwendung auf Sachverhalte nach dem 10. März 1999. § 11 in der geltenden Fassung seit 31. Dezember 2004; die Fassung davor
verlangte zehn Jahre. Ob die längere Frist auch für vorher angelegte Dokumentationen gilt, sagt das gelesene Gesetz nicht; das Modell
lässt die Zeit zwischen zehn und fünfzehn bzw. dreißig Jahren für solche Dokumentationen `offen`.

## Befunde

* Die Fristen sind Mindestfristen: Vor ihrem Ende ist die Aufbewahrung sicher Pflicht, danach verlangt § 11 Abs 5 nichts
  (`bsg_aufbewahrung_grenze`); andere Gesetze können länger verlangen.
* Bei Dokumentationen von vor dem 31. Dezember 2004 ist zwischen dem zehnten und dem neuen Fristende offen, ob sie noch aufbewahrt werden müssen
  (`alt_offen`).
* Ein Zwischenfall ohne den Verdacht eines Einflusses ist nach § 11 Abs 6 nicht zu melden (`meldung_faelle`).

## Nicht modelliert

* Ab wann die Aufbewahrungsfrist läuft, nennt das Gesetz nicht: Der Tag `beginn` ist eine Eingabe (Lesart: der Tag der Dokumentation).
* Welche Teile für die Nachvollziehbarkeit der Transfusionskette unerlässlich sind (Tatfrage, Eingabe).
* § 11 Abs 4 (Form der Dokumentation), § 11a (`BSG/Einrichtung.lean`), § 13 Abs 1 Halbsatz über andere Verschwiegenheitspflichten als
  eigener Rechtsgrund.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 13 BSG 1999: Inhalt und Aufbewahrung der Spenderdokumentation, Meldung, Verschwiegenheit | `bsg_aufbewahrung_grenze`, `alt_offen`

namespace AustrianLawLean.BSG.Dokumentation

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Inhalte des § 11 Abs 3 Z 1 bis 12. -/
inductive Inhalt where
  | personendaten
  | einwilligung
  | bestaetigungAufklaerung
  | anamnese
  | gewinnungsdaten
  | eignungsuntersuchung
  | spenderausschluss
  | zwischenfaelle
  | laboruntersuchungen
  | informationWerte
  | medizinprodukte
  | personal
  deriving DecidableEq, Repr

/-- § 11 Abs 3: alle Pflichtinhalte. Z 7 (Spenderausschluss), Z 8 (Zwischenfälle) und Z 10 (Information über Werte) setzen voraus,
dass es etwas zu vermerken gibt (bei Z 7 Lesart); `ausschluss`, `zwischenfall` und `informationAnlass` sind dafür die Eingaben. -/
def verlangt (ausschluss zwischenfall informationAnlass : Bool) : List Inhalt :=
  [.personendaten, .einwilligung, .bestaetigungAufklaerung, .anamnese, .gewinnungsdaten, .eignungsuntersuchung]
  ++ (if ausschluss then [.spenderausschluss] else [])
  ++ (if zwischenfall then [.zwischenfaelle] else []) ++ [.laboruntersuchungen]
  ++ (if informationAnlass then [.informationWerte] else []) ++ [.medizinprodukte, .personal]

/-- Die verlangten Inhalte, die in der Dokumentation fehlen. -/
def fehlend (ausschluss zwischenfall informationAnlass : Bool) (vorhanden : List Inhalt) : List Inhalt :=
  (verlangt ausschluss zwischenfall informationAnlass).filter fun i => !vorhanden.contains i

/-- Beginn der geltenden Fassung des § 11 (31. Dezember 2004). -/
def neueFristAb : Datum := { jahr := 2004, monat := 12, tag := 31 }

/-- Mindestdauer in Jahren nach der geltenden Fassung: dreißig für die Teile der Transfusionskette, sonst fünfzehn. -/
def jahre (transfusionskette : Bool) : Nat := if transfusionskette then 30 else 15

/-- § 11 Abs 5: Muss die Dokumentation, die ab `beginn` aufzubewahren ist, am `stichtag` noch bereitgehalten werden? Bei `beginn` ab dem
31. Dezember 2004 nach der geltenden Frist; bei früherem Beginn (ab 11. März 1999) sicher zehn Jahre, nach dem neuen Fristende nicht
mehr, dazwischen `offen`. `none` für frühere Tage und für einen Stichtag vor dem Beginn. -/
def aufzubewahren (beginn stichtag : Datum) (transfusionskette : Bool) : Option Wertung :=
  if !Datum.lt BSG.Einrichtung.anwendbarNach beginn || Datum.lt stichtag beginn then none
  else
    let neu : Bool := Datum.le stichtag (beginn.plusJahre (jahre transfusionskette))
    if Datum.lt beginn neueFristAb then
      some (if Datum.le stichtag (beginn.plusJahre 10) then .ja else if neu then .offen else .nein)
    else some (Wertung.ofBool neu)

/-- § 11 Abs 6: Meldepflicht für ernste Zwischenfälle und Reaktionen mit Verdacht eines Einflusses auf Qualität oder Sicherheit.
`ernst` und `verdachtEinfluss` sind Wertungen. `none` vor der gelesenen Fassung. -/
def meldepflicht (stichtag : Datum) (ernst verdachtEinfluss : Wertung) : Option Wertung :=
  if Datum.lt stichtag neueFristAb then none else some (ernst.und verdachtEinfluss)

/-- § 13: ob die Verschwiegenheitspflicht gegenüber der Offenbarung besteht. `inEinrichtung` heißt tätig oder tätig gewesen,
`entbunden` die Entbindung durch die bedrohte Person, `hoeherwertig` die Wertung des Abs 2 Z 2. `none` vor der Anwendbarkeit. Annahme: Keine andere Vorschrift verlangt schon Verschwiegenheit (nur dann greift diese Pflicht nach dem Wortlaut); `nein`
heißt nur, dass nach diesem Gesetz keine besteht. -/
def verschwiegen (stichtag : Datum) (inEinrichtung entbunden : Bool) (hoeherwertig : Wertung) : Option Wertung :=
  if !Datum.lt BSG.Einrichtung.anwendbarNach stichtag then none
  else some (if !inEinrichtung || entbunden then .nein else hoeherwertig.nicht)

/-! ## Sätze -/

/-- Ein Eintrag ohne Anlass hat nichts Fehlendes; Ausschluss, Zwischenfall und auffällige Werte verlangen je ihren Vermerk. -/
theorem vollstaendig_und_luecke :
    fehlend false false false (verlangt false false false) = [] ∧
    fehlend true false false (verlangt false false false) = [.spenderausschluss] ∧
    fehlend false true false (verlangt false false false) = [.zwischenfaelle] ∧
    fehlend false false true (verlangt false false false) = [.informationWerte] ∧
    fehlend false false false (verlangt false false false |>.erase .einwilligung) = [.einwilligung] := by decide

/-- Am Tag des Beginns ist aufzubewahren; für einen Stichtag davor gibt es keine Antwort. -/
theorem bsg_aufbewahrung_beginn :
    aufzubewahren ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ false = some .ja ∧ aufzubewahren ⟨2026, 1, 15⟩ ⟨2026, 1, 14⟩ false = none := by
  decide

/-- 15 und 30 Jahre, am Jahrestag noch Pflicht, am Tag danach nicht. -/
theorem bsg_aufbewahrung_grenze :
    aufzubewahren ⟨2026, 1, 15⟩ ⟨2041, 1, 15⟩ false = some .ja ∧ aufzubewahren ⟨2026, 1, 15⟩ ⟨2041, 1, 16⟩ false = some .nein ∧
    aufzubewahren ⟨2026, 1, 15⟩ ⟨2056, 1, 15⟩ true = some .ja ∧ aufzubewahren ⟨2026, 1, 15⟩ ⟨2056, 1, 16⟩ true = some .nein ∧
    aufzubewahren ⟨2024, 2, 29⟩ ⟨2039, 2, 28⟩ false = some .ja ∧ aufzubewahren ⟨2024, 2, 29⟩ ⟨2039, 3, 1⟩ false = some .nein := by
  decide

/-- Alte Dokumentationen: zehn Jahre sicher, zwischen zehn und fünfzehn Jahren offen, vor dem 11. März 1999 kein Ergebnis. -/
theorem alt_offen :
    aufzubewahren ⟨2004, 12, 30⟩ ⟨2014, 12, 30⟩ false = some .ja ∧ aufzubewahren ⟨2004, 12, 30⟩ ⟨2014, 12, 31⟩ false = some .offen ∧
    aufzubewahren ⟨2004, 12, 30⟩ ⟨2019, 12, 31⟩ false = some .nein ∧ aufzubewahren ⟨2004, 12, 30⟩ ⟨2034, 12, 30⟩ true = some .offen ∧
    aufzubewahren ⟨2004, 12, 31⟩ ⟨2019, 12, 31⟩ false = some .ja ∧ aufzubewahren ⟨1999, 3, 10⟩ ⟨2000, 1, 1⟩ false = none := by decide

/-- Meldung nur bei ernst und Verdacht; offen, solange eine Wertung offen ist und die andere nicht ausscheidet. -/
theorem meldung_faelle :
    meldepflicht ⟨2026, 1, 1⟩ .ja .ja = some .ja ∧ meldepflicht ⟨2026, 1, 1⟩ .ja .nein = some .nein ∧
    meldepflicht ⟨2026, 1, 1⟩ .nein .offen = some .nein ∧ meldepflicht ⟨2026, 1, 1⟩ .ja .offen = some .offen ∧
    meldepflicht ⟨2004, 12, 30⟩ .ja .ja = none := by decide

/-- Die Entbindung beendet die Pflicht unabhängig von der Erforderlichkeit; sonst entscheidet diese. -/
theorem verschwiegenheit_faelle :
    verschwiegen ⟨2026, 1, 1⟩ true true .nein = some .nein ∧ verschwiegen ⟨2026, 1, 1⟩ true false .nein = some .ja ∧
    verschwiegen ⟨2026, 1, 1⟩ true false .ja = some .nein ∧ verschwiegen ⟨2026, 1, 1⟩ true false .offen = some .offen ∧
    verschwiegen ⟨2026, 1, 1⟩ false false .nein = some .nein ∧ verschwiegen ⟨1999, 3, 10⟩ true false .nein = none := by decide

end AustrianLawLean.BSG.Dokumentation
