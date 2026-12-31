import AustrianLawLean.Landesverfassung.Organe
import AustrianLawLean.Landesverfassung.Wahlrecht

/-!
# Wien: Gemeinderat als Landtag, Bürgermeister als Landeshauptmann, Untersuchungsantrag (Art 108 B-VG, §§ 8, 13, 113, 114, 129c WStV)

Fassung: RIS, Landesrecht Wien in der geltenden Fassung am 9. Dezember 2026, CC BY 4.0. Wiener Stadtverfassung (WStV, Gesetzesnummer
20000308): § 8 `LWI40016234`, § 13 `LWI40005607`, § 59a `LWI40014967`, § 113 `LWI40005749`, § 114 `LWI40005750`, § 129c
`LWI40014972`, § 129d `LWI40014973`, § 132 `LWI40005781`. Art 108 B-VG `NOR40045817` (nur verwiesen, der Wortlaut steht in `Organe`).

* **§ 8 WStV:** „Zur Besorgung der Aufgaben der Gemeinde sind als Organe berufen: 1. Der Gemeinderat, 2. der Stadtsenat, 3. der
  Bürgermeister, 4. die amtsführenden Stadträte, 5. die Gemeinderatsausschüsse, 6. die Kommissionen des Gemeinderates, 7. die
  Untersuchungskommission des Gemeinderates 8. die Bezirksvertretungen, 9. die Bezirksvorsteher, 10. die Ausschüsse der
  Bezirksvertretungen, 11. der Wiener Berufungssenat, 12. der Magistrat, 13. der Stadtrechnungshof.“
* **§ 13 Abs 1 und 2 WStV:** „Die Mitglieder des Gemeinderates werden auf fünf Jahre gewählt. (2) Sie bleiben bis zur Angelobung der
  neugewählten Gemeinderatsmitglieder im Amt. Dies gilt auch für den Fall der Auflösung, die unbeschadet der Bestimmung des Artikels 100
  des Bundes-Verfassungsgesetzes vom Gemeinderat vor Ablauf der Wahlperiode beschlossen werden kann.“
* **§ 113 WStV:** „(1) Der Gemeinderat der Stadt Wien ist auch Landtag für Wien. Die vom Gemeinderat eingerichteten Ausschüsse und
  Kommissionen sind auch Ausschüsse und Kommissionen des Landtages. (2) Die Gesetzgebungsperiode des Landtages fällt mit der
  Wahlperiode zusammen.“
* **§ 114 Abs 1 WStV:** „Der Bürgermeister ist auch Landeshauptmann, der Stadtsenat auch Landesregierung und der Magistratsdirektor
  auch Landesamtsdirektor für Wien im Sinne des Bundes-Verfassungsgesetzes. Der Wiener Magistrat ist für Wien auch Amt der
  Landesregierung.“
* **§ 129c Abs 2 Satz 1, 3 und 4 WStV:** „Ein Antrag auf Einsetzung eines Untersuchungsausschusses muss von mindestens 25 Mitgliedern des
  Landtages eingebracht werden und hat eine genaue Darlegung des behaupteten Missstandes zu enthalten. […] Jeder Abgeordnete darf pro
  Gesetzgebungsperiode nicht mehr als zwei Anträge unterstützen, wobei auch Anträge auf Einsetzung einer Untersuchungskommission des
  Gemeinderates mitzählen. Rechtzeitig im Sinne dieses Absatzes zurückgezogene Unterstützungen sowie Unterstützungen von Anträgen, auf
  Grund derer kein Untersuchungsausschuss bzw. keine Untersuchungskommission eingesetzt wird, zählen nicht mit.“
* **§ 129c Abs 3 Satz 1 WStV:** „Sobald ein Antrag gemäß Abs. 2 eingebracht wurde bzw. ein Untersuchungsausschuss eingesetzt und die
  Behandlung seines Berichtes durch den Landtag noch nicht beendet ist, ist ein Antrag auf Einsetzung weiterer Untersuchungsausschüsse
  unzulässig.“
* **§ 129d Abs 1 Satz 1, 2 und 6 WStV:** „Über die Zulässigkeit eines Antrages auf Einsetzung eines Untersuchungsausschusses entscheidet der Präsident des
  Landtages. Kommt der Präsident zu dem Ergebnis, dass der Antrag auf Einsetzung eines Untersuchungsausschusses zur Gänze zulässig ist, ist er mit der
  Einladung zur Landtagssitzung, spätestens jedoch bis zu 4 Tage vor der Sitzung, zu versenden. […] Der Untersuchungsausschuss ist in der Folge gemäß § 129e
  einzusetzen.“ (Abs 3 Satz 6: ebenso, „entsprechend der Entscheidung des Präsidenten“, wenn der Antrag zumindest teilweise zulässig ist.)
* **§ 59a Abs 2 Satz 1 WStV** (Untersuchungskommission des Gemeinderates, gleichlautend): „Ein Antrag auf Einsetzung einer
  Untersuchungskommission muss von mindestens 25 Mitgliedern des Gemeinderates eingebracht werden und hat eine genaue Darlegung des
  behaupteten Missstandes zu enthalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "B-VG Art108" --gericht Vfgh` (6 Treffer; Rechtssätze zu Verordnungen des Magistrats, Stadtsenats und zum
Verwaltungsverfahren in Wien, nur die Normenlisten gelesen). Keine Entscheidung zur Doppelrolle der Organe als solcher gefunden und
nicht weiter gelesen; die Zuordnung steht im Wortlaut des Art 108 B-VG und des § 114 WStV, nicht in einer Auslegung.

## Befunde

* **Die fünf Organe sind eins zu eins zugeordnet (`alsGemeindeorgan_alsLandesorgan`, `alsLandesorgan_alsGemeindeorgan`):** Wien hat kein
  eigenes Landesorgan neben dem Gemeindeorgan. Der Gemeinderat ist der Landtag (`landtag_ist_gemeinderat`: 100 Mitglieder, § 10 Abs 2
  WStV), der Stadtsenat die Landesregierung, der Bürgermeister der Landeshauptmann. Die Wahlperiode (fünf Jahre, § 13 Abs 1 WStV) ist
  zugleich die Gesetzgebungsperiode (§ 113 Abs 2).
* **Ein Untersuchungsantrag braucht 25 Unterstützer, jeder darf aber nur zwei Anträge unterstützen (`hoechstzahl_antraege`):** Wer
  `n` Mitglieder des Landtages hinter sich hat, kann in einer Gesetzgebungsperiode höchstens `2 * n / 25` Anträge durchbringen, auf Grund derer ein
  Untersuchungsausschuss (oder eine Untersuchungskommission) eingesetzt wird; denn jeder solche Antrag braucht 25 Unterstützungen, und es gibt
  höchstens `2 * n`. Anträge, die nicht zur Einsetzung führen, und zurückgezogene Unterstützungen zählen nach § 129c Abs 2 Satz 4 nicht mit; wie viele
  solche Anträge es geben darf, begrenzt der Wortlaut nicht (nur nacheinander, Abs 3). Die Zahl ist eine Obergrenze, keine Aussage darüber, dass sie
  erreichbar ist.
* **Das Untersuchungsrecht des Gemeinderates (Untersuchungskommission, § 59a) und des Landtages (Untersuchungsausschuss, § 129c) teilt
  sich einen Vorrat an Unterstützungen:** Beide Absätze zählen die Anträge des jeweils anderen mit.

**Annahmen:** (1) Die Zahl der Unterstützer ist die Zahl der Mitglieder des Landtages, die den Antrag einbringen. Über die Einsetzung entscheidet der Landtag nicht:
Ist der Antrag zulässig (Entscheidung des Präsidenten, § 129d Abs 1 und 3), „ist“ der Untersuchungsausschuss einzusetzen (Debatte, aber kein Beschluss); das ist
ein Minderheitsrecht nach dem Wortlaut, nicht nur eine Lesart (Review AP 160 a). (2) Wer in dieser
Gesetzgebungsperiode schon zwei zählende Anträge unterstützt hat, kann keinen weiteren unterstützen; das Modell zieht sie von der Zahl der
Unterstützer ab. (3) „Anhängig“ ist ein Verfahren, solange ein Antrag eingebracht, die Einsetzung nicht entschieden oder die Behandlung des
Berichts nicht beendet ist (Abs 3 Satz 1); das Modell nimmt das als Parameter.

## Novellen

LGBl. für Wien Nr. 41/2026 (9. November 2026) ändert die §§ 86, 86a, 88, 97, 101, 103 und 109 der Wiener Stadtverfassung
(Fristen und Befugnisse im Haushalt, Schülertransporte, Bezirke); keine dieser Bestimmungen ist hier modelliert.

## Nicht modelliert

* Die Darlegung des Missstandes und der Zehn-Jahres-Bezug (Abs 2 Satz 2), die Sieben-Tage-Frist vor der Sitzung (Abs 2 Satz 5), das
  Zurückziehen bis zu Beginn der Sitzung (Satz 6), die Zusammensetzung des Ausschusses und das Verfahren vor dem Ausschuss (weitere
  Bestimmungen des Abschnitts, nicht gelesen).
* Die Wahl des Bürgermeisters, die Magistratsorganisation, die Bezirke und der Stadtrechnungshof als Landesrechnungshof (§ 114 Abs 2).
* Die Auflösung des Gemeinderates (§ 13 Abs 2) und ihre Folgen: siehe `Landesverfassung.Aufloesung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 108 B-VG; §§ 8, 13, 59a, 113, 114, 129c WStV (Gemeinderat als Landtag, Stadtsenat als Landesregierung, Bürgermeister als Landeshauptmann; Antrag auf Untersuchungsausschuss mit 25 Unterstützern) | `alsGemeindeorgan_alsLandesorgan`, `alsLandesorgan_alsGemeindeorgan`, `alsLandesorgan_injektiv`, `landtag_ist_gemeinderat`, `hoechstzahl_antraege`, `antragsurteil_drei_ausgaenge`

namespace AustrianLawLean.Landesverfassung.Wien

open Tabelle
open Organe

/-- Die fünf Organe der Gemeinde Wien, die zugleich Landesorgane sind (Art 108 B-VG, § 114 Abs 1 WStV; Gemeinderat, Stadtsenat, Bürgermeister und Magistrat
    stehen auch in § 8 WStV, der Magistratsdirektor nur dort, wo Art 108 B-VG und § 114 Abs 1 ihn nennen). -/
inductive Gemeindeorgan where
  /-- Der Gemeinderat (§ 8 Z 1). -/
  | gemeinderat
  /-- Der Stadtsenat (§ 8 Z 2). -/
  | stadtsenat
  /-- Der Bürgermeister (§ 8 Z 3). -/
  | buergermeister
  /-- Der Magistrat (§ 8 Z 12). -/
  | magistrat
  /-- Der Magistratsdirektor (Art 108 B-VG, § 114 Abs 1). -/
  | magistratsdirektor
  deriving DecidableEq, Repr

/-- Die fünf Landesorgane, die Art 108 B-VG und § 114 WStV Wien zuordnen. -/
inductive Landesorgan where
  /-- Der Landtag. -/
  | landtag
  /-- Die Landesregierung. -/
  | landesregierung
  /-- Der Landeshauptmann. -/
  | landeshauptmann
  /-- Das Amt der Landesregierung. -/
  | amtDerLandesregierung
  /-- Der Landesamtsdirektor. -/
  | landesamtsdirektor
  deriving DecidableEq, Repr

/-- Art 108 B-VG, § 113 Abs 1, § 114 Abs 1 WStV: die Funktion, die ein Gemeindeorgan Wiens als Land hat. -/
def alsLandesorgan : Gemeindeorgan → Landesorgan
  | .gemeinderat => .landtag
  | .stadtsenat => .landesregierung
  | .buergermeister => .landeshauptmann
  | .magistrat => .amtDerLandesregierung
  | .magistratsdirektor => .landesamtsdirektor

/-- Umkehrung: das Gemeindeorgan, das ein Landesorgan Wiens ist. -/
def alsGemeindeorgan : Landesorgan → Gemeindeorgan
  | .landtag => .gemeinderat
  | .landesregierung => .stadtsenat
  | .landeshauptmann => .buergermeister
  | .amtDerLandesregierung => .magistrat
  | .landesamtsdirektor => .magistratsdirektor

/-- Wer Gemeindeorgan ist, ist über das Landesorgan wieder dasselbe Gemeindeorgan. -/
theorem alsGemeindeorgan_alsLandesorgan (o : Gemeindeorgan) : alsGemeindeorgan (alsLandesorgan o) = o := by
  cases o <;> rfl

/-- Wer Landesorgan ist, ist über das Gemeindeorgan wieder dasselbe Landesorgan. -/
theorem alsLandesorgan_alsGemeindeorgan (o : Landesorgan) : alsLandesorgan (alsGemeindeorgan o) = o := by
  cases o <;> rfl

/-- Verschiedene Gemeindeorgane haben verschiedene Landesfunktionen: Die Zuordnung ist eine Eins-zu-eins-Zuordnung. -/
theorem alsLandesorgan_injektiv (a b : Gemeindeorgan) (h : alsLandesorgan a = alsLandesorgan b) : a = b := by
  cases a <;> cases b <;> simp_all [alsLandesorgan]

/-- Der Landtag Wiens ist der Gemeinderat mit 100 Mitgliedern (§ 10 Abs 2 iVm § 113 Abs 1 WStV). -/
theorem landtag_ist_gemeinderat :
    alsGemeindeorgan .landtag = .gemeinderat ∧ (landtagsmitglieder .wien).wert = some 100 := by
  exact ⟨rfl, rfl⟩

/-- Die Wahlperiode (Jahre) des Gemeinderates, zugleich die Gesetzgebungsperiode des Landtages (§ 13 Abs 1, § 113 Abs 2 WStV). -/
def wahlperiodeJahre : Nat := 5

/-- Die Zahl ist dieselbe wie in der Tabelle `Wahlrecht.wahlperiode` (keine zweite, abweichende Quelle). -/
theorem wahlperiode_wie_tabelle : (Wahlrecht.wahlperiode .wien).wert = some wahlperiodeJahre := rfl

/-! ## Untersuchungsantrag (§ 129c WStV) -/

/-- Mindestzahl der Mitglieder des Landtages, die einen Antrag auf Einsetzung eines Untersuchungsausschusses einbringen
    (§ 129c Abs 2 Satz 1 WStV). -/
def mindestUnterstuetzer : Nat := 25

/-- Ein Antrag auf Einsetzung eines Untersuchungsausschusses (nur die gezählten Umstände). -/
structure Antrag where
  /-- Zahl der Mitglieder des Landtages, die den Antrag einbringen. -/
  unterstuetzer : Nat
  /-- Davon Mitglieder, die in dieser Gesetzgebungsperiode schon zwei zählende Anträge unterstützt haben. -/
  davonSchonZweimal : Nat
  /-- Ist ein anderer Antrag eingebracht oder ein Ausschuss (oder eine Kommission) eingesetzt und der Bericht noch nicht behandelt
      (§ 129c Abs 3)? -/
  verfahrenAnhaengig : Bool
  deriving Repr

/-- Das Urteil über den Antrag nach den gezählten Umständen. -/
inductive Antragsurteil where
  /-- Die Zahl der Unterstützer genügt und kein Verfahren steht entgegen. -/
  | zahlGenuegt
  /-- Es fehlen Unterstützer (weniger als 25 wirksame). -/
  | zuWenigeUnterstuetzer
  /-- Ein anderes Verfahren ist anhängig (§ 129c Abs 3). -/
  | unzulaessigWegenAnhaengigemVerfahren
  deriving DecidableEq, Repr

/-- Rechenregel zu § 129c Abs 2 und 3 WStV: Zuerst entscheidet das anhängige Verfahren (Abs 3), dann zählen die Unterstützer, die nicht
    schon zwei Anträge unterstützt haben. „Zahl genügt“ heißt nicht, dass der Antrag zulässig ist (Darlegung, Frist, Präsident). -/
def antragsurteil (a : Antrag) : Antragsurteil :=
  if a.verfahrenAnhaengig then .unzulaessigWegenAnhaengigemVerfahren
  else if a.unterstuetzer - a.davonSchonZweimal < mindestUnterstuetzer then .zuWenigeUnterstuetzer
  else .zahlGenuegt

/-- Höchstzahl der Anträge, die zur Einsetzung führen (nur solche zählen, § 129c Abs 2 Satz 4) und die `n` Mitglieder des Landtages in einer
    Gesetzgebungsperiode tragen können: Jeder Antrag braucht 25 Unterstützungen, und jedes Mitglied hat höchstens zwei (Obergrenze nach dem Wortlaut
    von § 129c Abs 2). Über die Zahl erfolgloser Anträge sagt die Zahl nichts. -/
def hoechstzahlAntraege (n : Nat) : Nat := 2 * n / mindestUnterstuetzer

/-- Obergrenze: Braucht jeder zählende Antrag mindestens 25 Unterstützungen und ist die Zahl aller zählenden Unterstützungen höchstens `2 * n`, so gibt es
    höchstens `2 * n / 25` zählende Anträge. -/
theorem hoechstzahl_antraege (us : List Nat) (hmin : ∀ u ∈ us, mindestUnterstuetzer ≤ u) (n : Nat) (hsum : us.sum ≤ 2 * n) :
    us.length ≤ hoechstzahlAntraege n := by
  have hm : mindestUnterstuetzer = 25 := rfl
  have h : ∀ vs : List Nat, (∀ u ∈ vs, 25 ≤ u) → 25 * vs.length ≤ vs.sum := by
    intro vs
    induction vs with
    | nil => intro _; simp
    | cons x xs ih =>
      intro hv
      have hx := hv x (by simp)
      have hxs := ih (fun u hu => hv u (by simp [hu]))
      simp only [List.length_cons, List.sum_cons]
      omega
  have h := h us (fun u hu => by have := hmin u hu; omega)
  unfold hoechstzahlAntraege
  rw [hm]
  exact (Nat.le_div_iff_mul_le (by decide)).2 (by omega)

/-- Wer weniger als 25 Mitglieder hinter sich hat, kann keinen Antrag stellen. -/
theorem keine_antraege_unter_25 (n : Nat) (h : n < 13) : hoechstzahlAntraege n = 0 := by
  unfold hoechstzahlAntraege mindestUnterstuetzer
  omega

/-- Beispiel: Ein Klub mit 34 Mitgliedern des Landtages kann höchstens zwei zur Einsetzung führende Anträge in einer Gesetzgebungsperiode tragen
    (68 Unterstützungen, je Antrag 25). -/
example : hoechstzahlAntraege 34 = 2 := by decide

/-- Beispiel: Alle 100 Mitglieder könnten höchstens acht zählende Anträge tragen. -/
example : hoechstzahlAntraege 100 = 8 := by decide

/-- Alle drei Ausgänge des Antragsurteils kommen vor (Nicht-Leerheit). -/
theorem antragsurteil_drei_ausgaenge :
    antragsurteil ⟨25, 0, false⟩ = .zahlGenuegt ∧
    antragsurteil ⟨25, 1, false⟩ = .zuWenigeUnterstuetzer ∧
    antragsurteil ⟨30, 0, true⟩ = .unzulaessigWegenAnhaengigemVerfahren := by
  decide

/-- Beispiel: 27 Unterstützer, davon zwei, die schon zwei Anträge unterstützt haben: 25 wirksame, die Zahl genügt. -/
example : antragsurteil ⟨27, 2, false⟩ = .zahlGenuegt := by decide

/-- Beispiel: 24 Unterstützer genügen nicht. -/
example : antragsurteil ⟨24, 0, false⟩ = .zuWenigeUnterstuetzer := by decide

end AustrianLawLean.Landesverfassung.Wien
