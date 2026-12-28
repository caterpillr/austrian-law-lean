import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kraftfahrbeirat, Verkehrssicherheitsfonds und Oldtimer-Beirat (§§ 130, 131a, 131b KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 130 (`NOR40277060`), § 131a (`NOR40277061`), § 131b (`NOR40277062`).

* **Wunschkennzeichen:** Das Geld dafür fließt in den Verkehrssicherheitsfonds. 40 % bekommt der Bund, 60 % bekommen die Länder.
* **Wofür der Fonds zahlt:** für Projekte, Forschung und Planung zur Verkehrssicherheit. Einen Anspruch auf Geld aus dem Fonds hat niemand.
* **Oldtimer:** Wer sein Auto auf der Liste der historischen Fahrzeuge haben will, kann den Antrag direkt beim Beirat stellen. Der Beirat darf ein Gutachten verlangen.
* **Kraftfahrbeirat:** Er berät den Minister bei Gesetzen und Verordnungen zum Kraftfahrwesen. Mitglieder müssen österreichische Staatsbürger sein und bekommen kein Geld.
* **Seit wann:** Alle drei Paragraphen gelten in dieser Fassung seit 24. April 2026. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH `KFG 1967 §130` und `§131b` keine Treffer. VfGH `§131a` 1, gelesen; VwGH und OGH `§131a` keine.

* **VfGH KR 1/2014, 9. 10. 2014** (`ECLI:AT:VFGH:2014:KR1.2014`): Der Rechnungshof prüfte den Fonds. Den ganzen E-Mail-Verkehr des Ministeriums darf er dafür nicht ohne Begründung verlangen.

## Zweifel

* **Nur Österreicher im Kraftfahrbeirat:** § 124 stellt bei den Sachverständigen EWR-Bürger gleich, § 130 nicht. Ob das mit dem EU-Recht vereinbar ist, prüft das Modell nicht.
* **Alte Begriffe:** § 130 spricht noch von Entmündigung und vom Ausgleichsverfahren. Beides gibt es nicht mehr. Das Modell übernimmt die Gründe so, wie sie dastehen.
* **Aufteilung auf die Länder:** Sie richtet sich nach den „zugewiesenen oder reservierten“ Wunschkennzeichen im Land. Wie gerundet wird, sagt das Gesetz nicht. Das Modell rundet auf ganze Cent ab.

## Nicht modelliert

* @nicht-modelliert 10011384/p130/abs1: Bestellung des Kraftfahrbeirats und seine Aufgabe.
* @nicht-modelliert 10011384/p130/abs2: Welche Interessengruppen im Beirat vertreten sind.
* @nicht-modelliert 10011384/p130/abs3: Wer Mitglieder vorschlägt.
* @nicht-modelliert 10011384/p130/abs5: Gelöbnis, Verschwiegenheit und Ehrenamt.
* @nicht-modelliert 10011384/p130/abs6: Vorsitz, Abstimmung und Geschäftsordnung.
* @nicht-modelliert 10011384/p130/abs7: Vertreter von Ministerien und Ländern in den Sitzungen.
* @nicht-modelliert 10011384/p131a/abs1: Einrichtung des Fonds.
* @nicht-modelliert 10011384/p131a/abs2: Verwaltung des Fonds durch den Minister.
* @nicht-modelliert 10011384/p131a/abs3: Einnahmen des Fonds.
* @nicht-modelliert 10011384/p131a/abs5/satz2: Anlage der Mittel.
* @nicht-modelliert 10011384/p131a/abs5/satz3: Kein Anspruch auf Leistungen.
* @nicht-modelliert 10011384/p131a/abs6/satz3: Kontrolle durch den Bund.
* @nicht-modelliert 10011384/p131a/abs6/satz4: Jährliche Besprechung mit den Ländern.
* @nicht-modelliert 10011384/p131a/abs7: Beirat des Fonds.
* @nicht-modelliert 10011384/p131b/abs1/satz1: Der Beirat hilft dem Minister bei der Liste.
* @nicht-modelliert 10011384/p131b/abs1/satz2: Empfehlungen des Beirats; die Umwelt ist zu berücksichtigen.
* @nicht-modelliert 10011384/p131b/abs2/satz1: Der Beirat tagt bei Bedarf.
* @nicht-modelliert 10011384/p131b/abs3: Mitglieder des Oldtimer-Beirats.
* @nicht-modelliert 10011384/p131b/abs4: Keine Entschädigung für Mitglieder.
* @nicht-modelliert 10011384/p131b/abs5: Weitere Sachverständige, Sitzungen, Geschäftsordnung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 130, 131a, 131b KFG: Kraftfahrbeirat (Mitglieder, Widerruf), Verkehrssicherheitsfonds aus Wunschkennzeichen (40 zu 60), Antrag beim Oldtimer-Beirat | `fonds_aufteilung`, `fonds_verwendung`, `oldtimer_beirat`, `kraftfahrbeirat_widerruf`

namespace AustrianLawLean.KFG.Beiraete

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ### Kraftfahrbeirat (§ 130) -/

/-- § 130 Abs 4 Satz 1: Darf die Person Mitglied werden? Nur Österreicher, vertrauenswürdig und besonders geeignet.
    * @key 10011384/p130/abs4/satz1 -/
def mitgliedMoeglich (oesterreicher : Bool) (vertrauenswuerdig geeignet : Wertung) : Wertung := Wertung.und (Wertung.ofBool oesterreicher) (Wertung.und vertrauenswuerdig geeignet)

/-- § 130 Abs 4 Satz 2: Wann endet die Bestellung spätestens? Nach fünf Jahren.
    * @key 10011384/p130/abs4/satz2 -/
def mitgliedBis (bestellt : Datum) : Datum := bestellt.plusJahre 5

/-- Was gegen ein Mitglied vorliegt. -/
inductive Vorfall where
  /-- Rechtskräftiges Urteil eines Strafgerichts. `monate`: Dauer der Strafe; `bereicherung`: mit Bereicherungsvorsatz. -/
  | verurteilung (monate : Nat) (bereicherung : Bool)
  /-- Voll oder beschränkt entmündigt. -/
  | entmuendigt
  /-- Konkurs oder Ausgleich eröffnet, oder Konkurs mangels Vermögens nicht eröffnet. -/
  | insolvenz
  /-- Die Interessenvertretung, die vorgeschlagen hat, beantragt den Widerruf. -/
  | antragDerVertretung
  deriving DecidableEq, Repr

/-- § 130 Abs 4 Satz 3: Muss der Minister die Bestellung widerrufen? Sonst darf er es jederzeit.
    * @key 10011384/p130/abs4/satz3
    * @key 10011384/p130/abs4/lita
    * @key 10011384/p130/abs4/litb
    * @key 10011384/p130/abs4/litc -/
def mussWiderrufen : Vorfall → Bool
  | .verurteilung monate bereicherung => decide (6 < monate) || bereicherung
  | .entmuendigt | .insolvenz | .antragDerVertretung => true

/-! ### Verkehrssicherheitsfonds (§ 131a) -/

/-- § 131a Abs 5 Satz 1: Anteil des Bundes an den Einnahmen, in Cent.
    * @key 10011384/p131a/abs5/satz1 -/
def anteilBundCent (einnahmenCent : Nat) : Nat := einnahmenCent * 40 / 100

/-- § 131a Abs 5 Satz 1: Anteil eines Landes in Cent. Die Länder teilen sich 60 % nach der Zahl der Wunschkennzeichen (`imLand` von `gesamt`). Ohne Kennzeichen oder mit mehr im Land als insgesamt gibt es kein Ergebnis.
    * @key 10011384/p131a/abs5/satz1 -/
def anteilLandCent (einnahmenCent imLand gesamt : Nat) : Option Nat := if gesamt == 0 || decide (gesamt < imLand) then none else some (einnahmenCent * 60 * imLand / (100 * gesamt))

/-- Wofür das Geld ausgegeben wird. -/
inductive Zweck where
  /-- lit a: Projekte und Verkehrserziehung. -/
  | projekte
  /-- lit b: Studien und Forschung. -/
  | forschung
  /-- lit c: Planung. -/
  | planung
  /-- lit d: Verwaltung der Kennzeichen und Werbung für Wunschkennzeichen. -/
  | kennzeichenverwaltung
  /-- lit e: Verwaltung des Fonds. -/
  | fondsverwaltung
  /-- Etwas anderes, zum Beispiel eine Straßensanierung. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 131a Abs 4 und Abs 6 Satz 1: Darf das Geld dafür ausgegeben werden? `land`: aus dem Anteil eines Landes, sonst aus dem Fonds.
    * @key 10011384/p131a/abs4/satz1
    * @key 10011384/p131a/abs4/lita
    * @key 10011384/p131a/abs4/litb
    * @key 10011384/p131a/abs4/litc
    * @key 10011384/p131a/abs4/litd
    * @key 10011384/p131a/abs4/lite
    * @key 10011384/p131a/abs6/satz1 -/
def zweckErlaubt (land : Bool) : Zweck → Bool
  | .projekte | .forschung | .planung => true
  | .kennzeichenverwaltung | .fondsverwaltung => !land
  | .anderes => false

/-- § 131a Abs 6 Satz 2: Bis wann berichtet das Land über ein Jahr? Bis 30. Juni des folgenden Jahres.
    * @key 10011384/p131a/abs6/satz2 -/
def berichtBis (jahr : Nat) : Datum := ⟨jahr + 1, 6, 30⟩

/-! ### Beirat für historische Fahrzeuge (§ 131b) -/

/-- Was der Besitzer eines Oldtimers will. -/
inductive Anliegen where
  /-- Aufnahme des Fahrzeugs in die Liste. -/
  | aufListe
  /-- Empfehlung für ein Fahrzeug, das nicht auf der Liste steht. -/
  | empfehlung
  /-- Ausnahmegenehmigung nach § 34. -/
  | genehmigung
  deriving DecidableEq, Repr

/-- Wo der Antrag eingebracht wird. -/
inductive Stelle where
  | beirat
  | landeshauptmann
  deriving DecidableEq, Repr

/-- § 131b Abs 2 Satz 2 und 3, § 34 Abs 2: Wo kann der Antrag eingebracht werden, und kann der Beirat dazu ein Gutachten verlangen?
    * @key 10011384/p131b/abs2/satz2
    * @key 10011384/p131b/abs2/satz3 -/
def antrag : Anliegen → Stelle × Bool
  | .aufListe | .empfehlung => (.beirat, true)
  | .genehmigung => (.landeshauptmann, false)

/-! ### Sätze -/

/-- **Aufteilung:** Von 1.000 Euro bekommt der Bund 400 und bekommen die Länder zusammen 600. Ein Land mit einem Viertel der Wunschkennzeichen erhält 150 Euro. -/
theorem fonds_aufteilung : anteilBundCent 100000 = 40000 ∧ anteilLandCent 100000 1 1 = some 60000 ∧ anteilLandCent 100000 25 100 = some 15000 ∧ anteilLandCent 100000 0 100 = some 0 ∧ anteilLandCent 100000 0 0 = none ∧ anteilLandCent 100000 2 1 = none := by decide

/-- **Verwendung:** Die Länder dürfen das Geld nur für Projekte, Forschung und Planung zur Verkehrssicherheit ausgeben, nicht für Verwaltung. Bericht bis 30. Juni. -/
theorem fonds_verwendung :
    [Zweck.projekte, .forschung, .planung].all (fun z => zweckErlaubt true z && zweckErlaubt false z) = true ∧ [Zweck.kennzeichenverwaltung, .fondsverwaltung].all (fun z => !zweckErlaubt true z && zweckErlaubt false z) = true ∧
    zweckErlaubt true .anderes = false ∧ zweckErlaubt false .anderes = false ∧ berichtBis 2026 = ⟨2027, 6, 30⟩ := by decide

/-- **Oldtimer:** Für die Liste oder eine Empfehlung geht der Antrag direkt an den Beirat, der ein Gutachten verlangen darf. Genehmigt wird das Auto vom Landeshauptmann. -/
theorem oldtimer_beirat : antrag .aufListe = (.beirat, true) ∧ antrag .empfehlung = (.beirat, true) ∧ antrag .genehmigung = (.landeshauptmann, false) := by decide

/-- **Kraftfahrbeirat:** nur Österreicher, für fünf Jahre. Bei mehr als sechs Monaten Strafe, Bereicherungsvorsatz oder Insolvenz muss die Bestellung widerrufen werden. -/
theorem kraftfahrbeirat_widerruf :
    mitgliedMoeglich true .ja .ja = .ja ∧ mitgliedMoeglich false .ja .ja = .nein ∧ mitgliedMoeglich true .nein .ja = .nein ∧ mitgliedMoeglich true .ja .offen = .offen ∧ mitgliedBis ⟨2027, 1, 15⟩ = ⟨2032, 1, 15⟩ ∧
    mussWiderrufen (.verurteilung 6 false) = false ∧ mussWiderrufen (.verurteilung 7 false) = true ∧ mussWiderrufen (.verurteilung 1 true) = true ∧ [Vorfall.entmuendigt, .insolvenz, .antragDerVertretung].all mussWiderrufen = true := by decide +kernel

end AustrianLawLean.KFG.Beiraete
