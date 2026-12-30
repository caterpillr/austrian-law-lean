import AustrianLawLean.Grundlagen.Datum

/-!
# Ingenieurgesetz-Durchführungsverordnung 2018: Zertifizierungstaxe und ihre Aufteilung (§ 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Ingenieurgesetz-Durchführungsverordnung 2018 (Gesetzesnummer 20010222), in Kraft seit 19. Juni 2018.
Fassung: § 3 (`NOR40203825`).

Zitate:
* **§ 3 Satz 1 IngG-DV 2018:** „Der Antragsteller/die Antragstellerin hat zur Deckung der Zertifizierungskosten eine Zertifizierungstaxe in Höhe eines Zehntels des Referenzbetrages gemäß § 3 Abs. 4 GehG 1956, auf jeweils den nächsthöheren Zehnerbetrag gerundet, zu entrichten.“
* **§ 3 Satz 2 bis 4 IngG-DV 2018:** „50% der Zertifizierungstaxe sind zu gleichen Teilen als Funktionsentschädigungen gemäß § 6 Abs. 3 Z 5 des Ingenieurgesetzes 2017 auf die beiden Mitglieder der Zertifizierungskommission aufzuteilen. 45% der Zertifizierungstaxe dienen der Deckung des Aufwandes der Hochschule für Agrar- und Umweltpädagogik inklusive des Kostenersatzes gemäß § 4. 5% der Zertifizierungstaxe sind für Maßnahmen des übergeordneten Qualitätsmanagements rückzustellen.“

## Geltungsbeginn

Die Verordnung gilt seit 19. Juni 2018 (§ 5 Abs 1). Für Anträge, die vor dem Inkrafttreten des Ingenieurgesetzes 2017 (1. Mai 2017) beim Bundesministerium eingelangt sind, gilt die Verordnung zum Ingenieurgesetz 2006 weiter (§ 5 Abs 2 Satz 2); das Modell beantwortet diese Altfälle nicht (`none`).

## Annahmen (Lesart)

* **Geltungsbereich:** § 3 Satz 2 bis 4 verteilt die Taxe auf die Kommission und auf die Hochschule für Agrar- und Umweltpädagogik, die nach § 6 IngG 2017 das Verfahren für land- und forstwirtschaftliche Fachrichtungen führt (§ 3 Satz 4 und § 6 Abs 3 IngG 2017). Die Taxe nach § 3 gilt daher für das Verfahren nach § 6 IngG 2017. Für Anträge nach § 5 IngG 2017 setzt die Taxe das Bundesministerium per Verordnung nach § 9 Abs 1 IngG 2017 fest; das Modell rechnet sie nicht.
* **Referenzbetrag:** Der Wert nach § 3 Abs 4 GehG 1956 ist eine Eingabe in Cent (`referenzbetragCent`). Das Modell kennt den Wert für kein Jahr; es nennt keinen Betrag.
* **Aufrunden:** „auf jeweils den nächsthöheren Zehnerbetrag gerundet“ liest das Modell als Aufrunden auf das nächste Vielfache von 10 Euro. Ein Zehntel, das schon genau ein Vielfaches von 10 Euro ist, bleibt unverändert (**Lesart**). Die Gegenlesart („streng höher“) gäbe um 10 Euro mehr; der Unterschied steht im Beispiel `taxe_grenzfall`.
* **Ganze Cent:** Die Taxe ist in ganzen Euro, die Prozentsätze ergeben daher ganze Cent. Die Aufteilung ist exakt (keine Rundung).

## Rechtsprechung

Keine. Eine Suche nach dem Titel der Verordnung ergab keinen Rechtssatz (Vwgh, Lvwg, Vfgh). Die Taxe wird in den Verfahren zum Ingenieurgesetz 2017 nicht gesondert entschieden.

## Befunde

* Die Taxe ist ein Vielfaches von 1 000 Cent (10 Euro) und liegt zwischen dem Zehntel des Referenzbetrags und diesem Zehntel zuzüglich 10 Euro (`taxe_untere_schranke`, `taxe_obere_schranke`).
* Die drei Anteile (50 %, 45 %, 5 %) ergeben zusammen genau die Taxe (`taxe_aufteilung_vollstaendig`); der Funktionsanteil teilt sich in zwei Teile, denn nach § 3 Satz 2 IngG-DV 2018 ist er „zu gleichen Teilen“ auf die beiden Mitglieder aufzuteilen (`funktion_je_mitglied_haelfte`, entfaltet nur die Definition).

## Nicht modelliert

* § 1 (Höhere land- und forstwirtschaftliche Lehranstalten und berufsbildende höhere Schulen mit umweltbezogenem Ausbildungszweig): Aufzählung der Lehranstalten mit Schlussteil „Sonderformen“ und eigener Rechtsfolge für § 2 Z 1 lit a IngG 2017. Das Modell nennt die Liste nicht; die Zugehörigkeit einer Schule ist eine Eingabe (Wertung im Ingenieurgesetz-Modul).
* § 2 (Praxistätigkeiten, Tabelle der Arbeitsbereiche): Katalog. § 2 Abs 1 verlangt, dass das Wissen aus der Reifeprüfung angewandt und mit Berufserfahrung verknüpft wird; § 2 Abs 2 nennt die Arbeitsbereiche, in denen ein wesentlicher Teil nachzuweisen ist. Das Modell entscheidet das nicht; es führt die Fachbezogenheit als Wertung (`Praxis.fachbezogen` im Ingenieurgesetz-Modul).
* § 4 (Kostenersatz für Fahrtkosten der Fachexpertinnen und Fachexperten): Reisegebühren nach der Reisegebührenvorschrift 1955, nicht als Rechenregel übernommen.
* § 9 Abs 1 IngG 2017 und Taxe für das Verfahren nach § 5 (Bundesministerium, eigene Verordnung): nicht modelliert.
* Die Höhe des Referenzbetrags (GehG 1956, § 3 Abs 4) und die Kundmachungen zu seiner Anpassung.

Keine Rechtsauskunft. Siehe README.

* @nicht-modelliert 20010222/p3/t1/satz5: Zuständigkeit der Hochschule für Einhebung, Zahlung und Rückstellung.
-/

-- Modultabelle: § 3 IngG-DV 2018 (Zertifizierungstaxe, Rundung, Aufteilung 50/45/5) | `taxe_untere_schranke`, `taxe_aufteilung_vollstaendig`

namespace AustrianLawLean.IngG.Durchfuehrung2018

/-- @key 20010222/p3/t1/satz1

§ 3 Satz 1: die Zertifizierungstaxe in Cent. Ein Zehntel des Referenzbetrags (Cent), aufgerundet auf das nächste Vielfache von 10 Euro (= 1 000 Cent). Lesart: ein Zehntel, das schon ein Vielfaches ist, bleibt. -/
def taxe (referenzbetragCent : Nat) : Nat :=
  1000 * ((referenzbetragCent + 9999) / 10000)

/-- Die Verordnung gilt seit dem 19. Juni 2018 (§ 5 Abs 1 erster Satz; Datum laut RIS-Angabe „seit“). -/
def giltAb : AustrianLawLean.Grundlagen.Datum := ⟨2018, 6, 19⟩

/-- Die Taxe nach § 3 für einen Antrag, der am Tag `eingang` einlangt (Verfahren nach § 6 IngG 2017; die Taxe ist nach § 9 Abs 2 IngG 2017 mit Eingang des Antrags fällig): `none` vor dem Inkrafttreten der Verordnung. Ob die Verordnung zum Ingenieurgesetz 2006 weitergilt (§ 5 Abs 2 Satz 2, nur für Anträge vor dem Inkrafttreten des Ingenieurgesetzes 2017), ist nicht modelliert; das Modell antwortet dann nicht. -/
def taxeAm (eingang : AustrianLawLean.Grundlagen.Datum) (referenzbetragCent : Nat) : Option Nat :=
  if AustrianLawLean.Grundlagen.Datum.lt eingang giltAb then none else some (taxe referenzbetragCent)

/-- @key 20010222/p3/t1/satz2

§ 3 Satz 2: Funktionsentschädigungen insgesamt (50 %). -/
def funktionsanteil (taxeCent : Nat) : Nat := taxeCent / 2

/-- § 3 Satz 2 (je Kommissionsmitglied): die Hälfte des Funktionsanteils. -/
def funktion_je_mitglied (taxeCent : Nat) : Nat := funktionsanteil taxeCent / 2

/-- @key 20010222/p3/t1/satz3

§ 3 Satz 3: Aufwand der Hochschule (45 %). -/
def hochschulanteil (taxeCent : Nat) : Nat := taxeCent * 45 / 100

/-- @key 20010222/p3/t1/satz4

§ 3 Satz 4: Rückstellung für übergeordnetes Qualitätsmanagement (5 %). -/
def rueckstellung (taxeCent : Nat) : Nat := taxeCent / 20

/-- § 3 Satz 2 bis 4: Die drei Anteile ergeben zusammen die Taxe, wenn die Taxe ein Vielfaches von 1 000 Cent ist (durch 1 000 teilbar, wie `taxe` sie liefert). -/
theorem taxe_aufteilung_vollstaendig (k : Nat) :
    funktionsanteil (1000 * k) + hochschulanteil (1000 * k) + rueckstellung (1000 * k) = 1000 * k := by
  unfold funktionsanteil hochschulanteil rueckstellung
  omega

/-- Die Taxe ist ein Vielfaches von 10 Euro (1 000 Cent). -/
theorem taxe_vielfaches (r : Nat) : taxe r % 1000 = 0 := by
  unfold taxe
  simp [Nat.mul_mod_right]

/-- Untere Schranke: Die Taxe deckt mindestens ein Zehntel des Referenzbetrags. -/
theorem taxe_untere_schranke (r : Nat) : r ≤ 10 * taxe r := by
  unfold taxe
  omega

/-- Obere Schranke: Die Taxe liegt weniger als 10 Euro über einem Zehntel des Referenzbetrags. -/
theorem taxe_obere_schranke (r : Nat) : 10 * taxe r < r + 10000 := by
  unfold taxe
  omega

/-- Die Hälfte des Funktionsanteils ist der Anteil je Mitglied (bei durch 1 000 teilbarer Taxe sind alle Anteile ganze Cent). -/
theorem funktion_je_mitglied_haelfte (k : Nat) :
    funktion_je_mitglied (1000 * k) * 2 = funktionsanteil (1000 * k) := by
  unfold funktion_je_mitglied funktionsanteil
  omega

/-- Für einen Eingang vor dem 19. Juni 2018 rechnet das Modell keine Taxe nach dieser Verordnung. -/
theorem taxeAm_vor_inkrafttreten (eingang : AustrianLawLean.Grundlagen.Datum) (r : Nat)
    (h : AustrianLawLean.Grundlagen.Datum.lt eingang giltAb = true) : taxeAm eingang r = none := by
  simp [taxeAm, h]

/-- Beispiele (Nicht-Leerheit und Grenzfall). Die Referenzbeträge sind Rechenbeispiele, keine Werte des GehG. Referenzbetrag 10 000,00 Euro: ein Zehntel sind 1 000 Euro, genau ein Vielfaches von 10 Euro, also 1 000 Euro Taxe (Lesart). Referenzbetrag 10 000,01 Euro: ein Zehntel ist 1 000,001 Euro, aufgerundet 1 010 Euro. Aufteilung von 1 000 Euro: Funktionsentschädigung 500 Euro (je Mitglied 250 Euro), Hochschule 450 Euro, Rückstellung 50 Euro. -/
theorem beispiel_taxe :
    taxe 1000000 = 100000 ∧
    taxe 1000001 = 101000 ∧
    funktionsanteil 100000 = 50000 ∧
    funktion_je_mitglied 100000 = 25000 ∧
    hochschulanteil 100000 = 45000 ∧
    rueckstellung 100000 = 5000 := by
  decide

/-- Grenzfall der Aufrundung: Ein Zehntel von genau 10 000 Euro Referenzbetrag bleibt 1 000 Euro (Lesart). Die Gegenlesart („streng höher“) gäbe 1 010 Euro; sie wird hier nicht gerechnet (ein Einzelwert, entfaltet nur die Definition). -/
theorem taxe_grenzfall : taxe 1000000 = 100000 := by
  decide

end AustrianLawLean.IngG.Durchfuehrung2018
