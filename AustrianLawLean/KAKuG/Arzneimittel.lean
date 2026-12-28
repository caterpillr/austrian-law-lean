import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Arzneimittel im Spital (§§ 19a, 20 KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 19a (`NOR40258575`), § 20 (`NOR40258576`).

* **Arzneimittelliste:** Eine Kommission legt fest, welche Arzneimittel das Spital verwendet. Ihre Mitglieder sind an keine Weisungen gebunden.
* **Andere Arzneimittel:** Braucht ein Patient etwas, das nicht auf der Liste steht, ist das im Einzelfall möglich, wenn es medizinisch notwendig ist. Das Spital muss es der Kommission nachträglich begründen.
* **Kosten:** Zuerst zählt der Gesundheitszustand. Sind mehrere Mittel gleichwertig, soll das günstigste genommen werden.
* **Öffentliche Spitäler ohne eigene Apotheke:** Sie brauchen einen Vorrat und müssen aus einer Apotheke im Europäischen Wirtschaftsraum beziehen. Selbst zubereiten dürfen sie nichts.
* **Kontrolle:** Der Amtsarzt prüft den Vorrat mindestens alle zwei Jahre, ein Konsiliarapotheker mindestens jedes Vierteljahr.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** §§ 19a und 20 gelten in dieser Fassung seit 1. Jänner 2024. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `KAKuG §19a` und `§20`. Der einzige Treffer betrifft die Umlage der Apothekerkammer.

## Zweifel

* **Teures Mittel ohne gleichwertiges:** § 19a Abs 4 regelt nur die Wahl zwischen gleichwertigen Mitteln. Sonst ist das Ergebnis `offen`.
* **„mindestens einmal vierteljährlich“:** Das Modell rechnet drei Monate ab der letzten Prüfung. Man kann es auch als einmal in jedem Kalendervierteljahr lesen, dann wäre oft auch eine spätere Prüfung rechtzeitig. Bei „mindestens einmal in zwei Jahren“ (Abs 2) ist es ebenso. Das Modell nimmt jeweils die vorsichtige Lesart.

## Nicht modelliert

* @nicht-modelliert 10010285/p19a/abs1: Einrichtung der Kommission, auch gemeinsam für mehrere Spitäler.
* @nicht-modelliert 10010285/p19a/abs2: Aufgaben der Kommission, „insbesondere“.
* @nicht-modelliert 10010285/p19a/abs3/satz1: Einleitung, Empfehlungen des Bewertungsboards.
* @nicht-modelliert 10010285/p19a/abs3/z3: „gebotene Versorgung“, medizinische Beurteilung.
* @nicht-modelliert 10010285/p19a/abs3/z4: Forschung und Lehre an Universitätsspitälern.
* @nicht-modelliert 10010285/p19a/abs4/satz1: Einleitung, Zweckmäßigkeit und Wirtschaftlichkeit.
* @nicht-modelliert 10010285/p19a/abs4/z2: andere Maßnahmen statt Arzneimitteln, medizinische Beurteilung.
* § 19a Abs 4 Z 3, zweiter Teil: Beim Rezept für die Zeit nach der Entlassung sind der Erstattungskodex und die Richtlinien für ökonomisches Verschreiben zu berücksichtigen, „wenn medizinisch vertretbar“. Das ist eine medizinische Beurteilung.
* § 20 Abs 2 und 5, übrige Teile: Der Amtsarzt kann das Bundesinstitut für Arzneimittel beiziehen. Der Konsiliarapotheker meldet Mängel dem ärztlichen Leiter und berät ihn, ohne Frist.
* @nicht-modelliert 10010285/p19a/abs6/satz2: Die Länder können mehr regeln, reine Möglichkeit.
* @nicht-modelliert 10010285/p19a/abs7/satz1: Geschäftsordnung der Kommission, ohne nähere Regel zum Inhalt.
* @nicht-modelliert 10010285/p19a/abs7/satz2: Auftrag an die Länder, Weisungen auszuschließen.
* @nicht-modelliert 10010285/p20/abs1/satz2: Bezeichnung und Verwahrung wie in ärztlichen Hausapotheken, die Regeln stehen in anderen Vorschriften.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 19a, 20 KAKuG: Arzneimittelliste und Abweichung im Einzelfall, günstigeres gleichwertiges Mittel, Vorrat ohne Anstaltsapotheke, Prüfungen | `mittel_ausserhalb_der_liste`, `guenstiger_nur_wenn_gleichwertig`, `vorrat_pruefen`

namespace AustrianLawLean.KAKuG.Arzneimittel

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Arzneimittelkommission (§ 19a) -/

/-- Was für ein Arzneimittel im Spital nach der Liste gilt. -/
inductive Verwendung where
  /-- Es steht auf der Liste. -/
  | nachListe
  /-- Abweichung im Einzelfall. Sie ist der Kommission nachträglich zur Kenntnis zu bringen und zu begründen. -/
  | mitBegruendung
  /-- Die Liste steht der Anwendung entgegen. -/
  | listeStehtEntgegen
  | offen
  deriving DecidableEq, Repr

/-- § 19a Abs 5: Was gilt für dieses Mittel? `notwendig`: Es ist in diesem Einzelfall medizinisch notwendig.
    * @key 10010285/p19a/abs5 -/
def verwendung (aufDerListe : Bool) (notwendig : Wertung) : Verwendung :=
  if aufDerListe then .nachListe
  else match notwendig with
    | .ja => .mitBegruendung
    | .nein => .listeStehtEntgegen
    | .offen => .offen

/-- **Mittel, das nicht auf der Liste steht:** Ist es medizinisch notwendig, kann es der Patient trotzdem bekommen. Das Spital begründet es nachträglich. -/
theorem mittel_ausserhalb_der_liste :
    verwendung false .ja = .mitBegruendung ∧ verwendung false .nein = .listeStehtEntgegen ∧ verwendung false .offen = .offen ∧ verwendung true .nein = .nachListe := by decide

/-- Worauf es bei der Anwendung ankommt. -/
inductive Grund where
  | gesundheitszustand
  /-- Kasse, Klasse oder Vermögen des Patienten. -/
  | versicherungOderKlasse
  /-- Anerkannte Methode der medizinischen und pharmazeutischen Wissenschaft. -/
  | anerkannteMethode
  deriving DecidableEq, Repr

/-- § 19a Abs 3 Z 1 und 2: Darf dieser Grund über die Anwendung eines Arzneimittels entscheiden?
    * @key 10010285/p19a/abs3/z1
    * @key 10010285/p19a/abs3/z2 -/
def grundZulaessig : Grund → Bool
  | .gesundheitszustand | .anerkannteMethode => true
  | .versicherungOderKlasse => false

/-- § 19a Abs 4 Z 1 und 3: Soll das günstigere Mittel genommen werden? Das gilt im Spital und beim Rezept für die Zeit nach der Entlassung. `gleichwertig`: Es ist therapeutisch gleichwertig. Den Erstattungskodex (Z 3) rechnet das Modell nicht.
    * @key 10010285/p19a/abs4/z1
    * @key 10010285/p19a/abs4/z3 -/
def guenstigeresNehmen (gleichwertig : Wertung) : Wertung := if gleichwertig = .ja then .ja else .offen

/-- **Günstigeres Mittel:** Wirkt es gleich gut, soll es genommen werden. Sonst sagt Abs 4 nichts. Welche Versicherung oder Klasse jemand hat, darf nicht entscheiden. -/
theorem guenstiger_nur_wenn_gleichwertig :
    guenstigeresNehmen .ja = .ja ∧ guenstigeresNehmen .nein = .offen ∧ guenstigeresNehmen .offen = .offen ∧
    [Grund.gesundheitszustand, .anerkannteMethode, .versicherungOderKlasse].map grundZulaessig = [true, true, false] := by decide

/-- § 19a Abs 6 Satz 1: Passt die Besetzung der Kommission zum KAKuG? `abstimmung`: Die Geschäftsordnung sieht vor, dass Verordnungen für die Zeit nach der Entlassung mit dem Vertreter der Sozialversicherung abzustimmen sind.
    * @key 10010285/p19a/abs6/satz1 -/
def kommissionPasst (vertreterDerSozialversicherung abstimmung : Bool) : Bool := vertreterDerSozialversicherung && abstimmung

/-- **Arzneimittelkommission:** Die Sozialversicherung muss vertreten sein und bei Rezepten für die Zeit nach der Entlassung mitreden. -/
theorem sozialversicherung_in_der_kommission :
    kommissionPasst true true = true ∧ kommissionPasst false true = false ∧ kommissionPasst true false = false := by decide

/-! ## Öffentliche Spitäler ohne Anstaltsapotheke (§ 20) -/

/-- Was ein Spital ohne eigene Apotheke tun könnte. -/
inductive Handlung where
  /-- Einen Vorrat der üblichen Arzneimittel halten. -/
  | vorratHalten
  /-- Arzneimittel bei einer Apotheke im Europäischen Wirtschaftsraum beziehen. -/
  | beziehenImEWR
  /-- Sie anderswo beziehen. -/
  | beziehenAnderswo
  /-- Arzneien selbst anfertigen oder zubereiten. -/
  | zubereiten
  /-- Arzneien verabreichen. `arztVerantwortlich`: unter der Verantwortung eines Arztes. -/
  | verabreichen (arztVerantwortlich : Bool)
  deriving DecidableEq, Repr

/-- Wie das Gesetz die Handlung sieht. -/
inductive Regel where
  | vorgeschrieben
  | verboten
  /-- § 20 steht nicht entgegen, andere Vorschriften gelten weiter. -/
  | nichtVerboten
  deriving DecidableEq, Repr

/-- § 20 Abs 1 und 3: Was gilt für ein öffentliches Spital ohne Anstaltsapotheke?
    * @key 10010285/p20/abs1/satz1
    * @key 10010285/p20/abs1/satz3
    * @key 10010285/p20/abs1/satz4
    * @key 10010285/p20/abs3 -/
def regel : Handlung → Regel
  | .vorratHalten | .beziehenImEWR => .vorgeschrieben
  | .beziehenAnderswo | .zubereiten | .verabreichen false => .verboten
  | .verabreichen true => .nichtVerboten

/-- **Ohne eigene Apotheke:** Vorrat ja, selbst zubereiten nein. Verabreicht wird nur unter der Verantwortung eines Arztes. -/
theorem spital_ohne_apotheke :
    [Handlung.vorratHalten, .beziehenImEWR].all (fun h => regel h == .vorgeschrieben) = true ∧ [Handlung.beziehenAnderswo, .zubereiten, .verabreichen false].all (fun h => regel h == .verboten) = true ∧ regel (.verabreichen true) = .nichtVerboten := by decide

/-- § 20 Abs 4 Satz 1: Braucht das Spital einen Konsiliarapotheker? `apothekeUebernimmt`: Die liefernde Apotheke gewährleistet die Prüfung und Beratung nach Abs 5. Für private Spitäler sagt § 20 nichts, das Ergebnis ist `offen`. `nein` heißt nur, dass § 20 es nicht verlangt.
    * @key 10010285/p20/abs4/satz1 -/
def konsiliarapothekerNoetig (oeffentlich anstaltsapotheke : Bool) (apothekeUebernimmt : Wertung) : Wertung :=
  if !oeffentlich then .offen else if anstaltsapotheke then .nein else apothekeUebernimmt.nicht

/-- § 20 Abs 4 Satz 2 und 3: Darf diese Person Konsiliarapotheker werden? `berechtigt`: Magister der Pharmazie mit Berechtigung nach der praktischen Ausbildung. `ueberwiegendInApotheke`: Sie arbeitet überwiegend in einer Apotheke in Österreich. `genehmigt`: Die Landesregierung hat zugestimmt.
    * @key 10010285/p20/abs4/satz2
    * @key 10010285/p20/abs4/satz3 -/
def konsiliarapothekerPasst (berechtigt ueberwiegendInApotheke genehmigt : Bool) (faehig : Wertung) : Wertung := und (ofBool (berechtigt && ueberwiegendInApotheke && genehmigt)) faehig

/-- **Konsiliarapotheker:** Ein öffentliches Spital ohne eigene Apotheke braucht einen, wenn die liefernde Apotheke die Aufgaben nicht übernimmt. Für private Spitäler sagt § 20 nichts. -/
theorem wann_ein_konsiliarapotheker :
    konsiliarapothekerNoetig true false .nein = .ja ∧ konsiliarapothekerNoetig true false .ja = .nein ∧ konsiliarapothekerNoetig true true .nein = .nein ∧ konsiliarapothekerNoetig false false .nein = .offen ∧ konsiliarapothekerNoetig false true .nein = .offen ∧
    konsiliarapothekerPasst true true true .ja = .ja ∧ konsiliarapothekerPasst false true true .ja = .nein ∧ konsiliarapothekerPasst true false true .ja = .nein ∧ konsiliarapothekerPasst true true false .ja = .nein ∧ konsiliarapothekerPasst true true true .nein = .nein := by decide

/-- Wer den Vorrat prüft. -/
inductive Pruefer where
  | amtsarzt
  | konsiliarapotheker
  deriving DecidableEq, Repr

/-- § 20 Abs 2 und 5: Bis wann ist der Vorrat spätestens wieder zu prüfen? Vorsichtige Lesart ab der letzten Prüfung. Rechnet man nach Kalendervierteljahren oder festen Abschnitten von zwei Jahren, wäre auch später rechtzeitig.
    * @key 10010285/p20/abs2
    * @key 10010285/p20/abs5 -/
def naechstePruefung (zuletzt : Datum) : Pruefer → Datum
  | .amtsarzt => zuletzt.plusJahre 2
  | .konsiliarapotheker => zuletzt.plusMonate 3

/-- **Vorrat prüfen:** der Amtsarzt spätestens nach zwei Jahren, der Konsiliarapotheker nach drei Monaten. -/
theorem vorrat_pruefen :
    naechstePruefung ⟨2026, 3, 10⟩ .amtsarzt = ⟨2028, 3, 10⟩ ∧ naechstePruefung ⟨2026, 3, 10⟩ .konsiliarapotheker = ⟨2026, 6, 10⟩ := by decide

end AustrianLawLean.KAKuG.Arzneimittel
