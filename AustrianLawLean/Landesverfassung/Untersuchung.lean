import AustrianLawLean.Landesverfassung.Wien

/-!
# Untersuchungsausschüsse: Wann eine Minderheit die Einsetzung erzwingen kann (Landesverfassungen)

Fassung: RIS, Landesrecht in der geltenden Fassung am 9. Dezember 2026, CC BY 4.0. Eine künftige Fassung (ab 1. 1. 2027 oder später) dieser
Bestimmungen gibt es am Stichtag nicht. Dokumentnummern: Wien § 129c `LWI40014972` (Untersuchungsausschuss) und § 59a `LWI40014967`
(Untersuchungskommission des Gemeinderates); Oberösterreich Art 35a `LOO12009767`; Niederösterreich Art 33 `LNO40025597`; Tirol Art 23 `LTI40037472`;
Steiermark Art 24 `LST40020247`; Salzburg Art 28 `LSB40029494`; Kärnten Art 69 `LKT40019465`; Vorarlberg Art 66 `LVB40000071`. Im Burgenland steht im
Landes-Verfassungsgesetz (Gesetzesnummer 10000141) keine Bestimmung zum Untersuchungsausschuss (Suche nach „Untersuchung“ ohne Treffer).

**Wortlaut:**
* **Wien § 129c Abs 2:** „Ein Antrag auf Einsetzung eines Untersuchungsausschusses muss von mindestens 25 Mitgliedern des Landtages
  eingebracht werden und hat eine genaue Darlegung des behaupteten Missstandes zu enthalten.“ (Der Landtag hat 100 Mitglieder, siehe `Organe`.)
* **Oberösterreich Art 35a Abs 1 und 2:** „Der Landtag kann zur Prüfung behaupteter Mißstände in der Verwaltung des Landes von Fall zu Fall
  durch Beschluß eine Untersuchungskommission einsetzen. […] Besitzt eine Partei im Landtag mindestens die Hälfte der Mandate, ist eine
  Untersuchungskommission auch dann einzusetzen, wenn ein Antrag auf Einsetzung einer Untersuchungskommission von mindestens einem Drittel
  der Abgeordneten in der Sitzung des Landtages unterstützt wird.“
* **Niederösterreich Art 33 Abs 1:** „Untersuchungsausschüsse sind durch Beschluß oder auf schriftlichen Antrag eines Drittels der
  Mitglieder des Landtages einzusetzen.“
* **Tirol Art 23 Abs 8:** „Der Landtag kann in Angelegenheiten der Verwaltung des Landes fallweise durch Beschluß Untersuchungsausschüsse
  einsetzen. Ein solcher Beschluß bedarf der Zustimmung von mindestens zehn Abgeordneten.“
* **Steiermark Art 24 Abs 1:** „Zur Untersuchung von Angelegenheiten des selbstständigen Wirkungsbereiches des Landes ist auf Antrag eines
  Drittels der Mitglieder des Landtages ein Untersuchungsausschuss einzusetzen.“
* **Salzburg Art 28 Abs 5:** „Zur Untersuchung bestimmter Gegenstände des selbstständigen Wirkungsbereiches des Landes kann ein Viertel der
  Mitglieder des Landtages fallweise die Einsetzung eines Untersuchungsausschusses verlangen. Ein derartiges Verlangen kann auch von jeder
  Landtagspartei einmal in einer Gesetzgebungsperiode gestellt werden.“
* **Kärnten Art 69 Abs 1:** „[…] ist auf schriftliches Verlangen eines Viertels der Mitglieder des Landtages ein Untersuchungsausschuss
  einzusetzen. Darüber hinaus ist ein Untersuchungsausschuss auf schriftliches Verlangen eines Klubs einzusetzen, wobei dies je Klub nur
  einmal in der Gesetzgebungsperiode erfolgen darf; für ein solches Verlangen ist die Unterschrift aller im Klub zusammengeschlossenen
  Mitglieder des Landtages erforderlich.“
* **Vorarlberg Art 66 Abs 1 und 2:** „Der Landtag kann zur Prüfung behaupteter Missstände in der Verwaltung des Landes von Fall zu Fall
  Untersuchungsausschüsse einsetzen. […] Weiters können wenigstens drei Abgeordnete einer im Landtag vertretenen Partei zur Prüfung
  behaupteter Missstände in der Verwaltung des Landes fallweise die Einsetzung eines Untersuchungsausschusses verlangen. Ein derartiges
  Verlangen darf je Partei nur einmal während der Funktionsdauer des Landtages gestellt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine Entscheidung abgefragt und keine zitiert. Das Minderheitsrecht beruht hier allein auf dem Wortlaut der Landesverfassungen.

## Befunde

* **Ein Minderheitsrecht auf Einsetzung steht in sieben Landesverfassungen (`minderheitsrecht_laender`):** Wien, Oberösterreich (nur wenn
  eine Partei die Hälfte der Mandate hat), Niederösterreich, Salzburg, Steiermark, Kärnten und Vorarlberg. Tirol kennt nur den
  Beschluss des Landtages, für den zehn Zustimmende nötig sind; das Burgenland hat im Verfassungstext keine Regelung.
* **Die Schwelle ist verschieden hoch (`bruchteil_ist_minderheit`):** ein Viertel der Mitglieder (Salzburg, Kärnten), ein Drittel
  (Niederösterreich, Steiermark, Oberösterreich bedingt), 25 von 100 Mitgliedern in Wien (genau ein Viertel, `wien_ein_viertel`). Jede
  Schwelle liegt unter der Hälfte der Mitglieder: Das ist ein Minderheitsrecht und braucht keine Mehrheit.
* **Drei Länder geben auch einer Partei ein Recht:** Salzburg (jede Landtagspartei einmal je Gesetzgebungsperiode), Kärnten (jeder Klub
  einmal je Gesetzgebungsperiode, alle Klubmitglieder müssen unterschreiben) und Vorarlberg (wenigstens drei Abgeordnete einer Partei,
  einmal je Partei in der Funktionsdauer). In Vorarlberg ist das der einzige Weg ohne Mehrheitsbeschluss.
* **Wien zählt Unterstützungen:** Jeder Abgeordnete darf pro Gesetzgebungsperiode höchstens zwei Anträge unterstützen, auch solche auf
  eine Untersuchungskommission des Gemeinderates (siehe `Wien.hoechstzahl_antraege`).
* **Mindestzahl ohne Rundung (`bruchteil_iff_mindestzahl`):** Ein Drittel von 56 sind 18⅔ Mitglieder, also genügen 19, nicht 18
  (`ein_drittel_noe`). Das Modell rechnet `z * Mitglieder ≤ n * Unterstützer`; die aufgerundete Mindestzahl ist gleichbedeutend.

**Annahmen:** (1) Der Wiener Wortlaut regelt, wie viele Abgeordnete den Antrag einbringen müssen; wie der Landtag über den Antrag
entscheidet, steht in den hier nicht gelesenen Folgebestimmungen. Das Modell liest die 25 Unterstützer als Minderheitsrecht (Lesart). (2)
Tirols Beschluss braucht mindestens zehn zustimmende Abgeordnete; das Modell liest das als Mindestzustimmung zu einem Mehrheitsbeschluss,
nicht als Verlangensrecht (Lesart: Es kann auch anders gelesen werden). (3) Für Oberösterreich ist die Untersuchungskommission des
Art 35a gemeint, die den Untersuchungsausschüssen der anderen Länder entspricht.

## Nicht modelliert

* Gegenstand und Umfang der Untersuchung (Landesverwaltung), Zusammensetzung und Verfahren des Ausschusses, Beweisaufnahme, Frist der
  Tätigkeit (Vorarlberg: 15 Monate), die Sperre bei laufendem Ausschuss (Wien § 129c Abs 3, Salzburg Art 28 Abs 5, Kärnten Art 69 Abs 1,
  Vorarlberg Art 66 Abs 3: nur ein Untersuchungsausschuss zur gleichen Zeit; Steiermark Art 24 Abs 1: wer einen Antrag unterstützt hat, darf bis
  zum Ende dieses Ausschusses keinen weiteren unterstützen), die Zurückweisung durch den Präsidenten (Kärnten Art 69 Abs 3).
* Das Burgenland (nicht geregelt) und die Geschäftsordnungen der Landtage.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Landesverfassung.Untersuchung

open Grundlagen
open Tabelle
open Organe

/-- Ein Weg, einen Untersuchungsausschuss einzusetzen. -/
inductive Weg where
  /-- Der Landtag beschließt (ohne besondere Mindestzahl im Text). -/
  | beschluss
  /-- Der Landtag beschließt mit der Zustimmung von mindestens `n` Abgeordneten (Tirol). -/
  | beschlussMitMindestzustimmung (n : Nat)
  /-- Mindestens `n` Abgeordnete verlangen oder beantragen (Wien). -/
  | abgeordnete (n : Nat)
  /-- Ein Bruchteil `zaehler/nenner` der Mitglieder des Landtages verlangt. -/
  | bruchteil (zaehler nenner : Nat)
  /-- Ein Bruchteil `zaehler/nenner`, aber nur wenn eine Partei mindestens die Hälfte der Mandate hat (Oberösterreich). -/
  | bruchteilNurBeiParteiMitHaelfte (zaehler nenner : Nat)
  /-- Mindestens `n` Abgeordnete einer Partei, einmal je Partei (Vorarlberg). -/
  | partei (n : Nat)
  /-- Jede Landtagspartei einmal je Gesetzgebungsperiode (Salzburg). -/
  | parteiEinmal
  /-- Ein Klub einmal je Gesetzgebungsperiode, alle Klubmitglieder unterschreiben (Kärnten). -/
  | klubEinmalAlleMitglieder
  deriving DecidableEq, Repr

/-- Der Sachverhalt eines Verlangens (fiktive Eingabewerte; Vorgabe 0 oder `false`). -/
structure Lage where
  /-- Die Zahl der Mitglieder des Landtages. -/
  mitglieder : Nat := 0
  /-- Die Zahl der Abgeordneten, die verlangen oder zustimmen. -/
  unterstuetzer : Nat := 0
  /-- Hat der Landtag beschlossen? -/
  beschlossen : Bool := false
  /-- Hat eine Partei im Landtag mindestens die Hälfte der Mandate? -/
  parteiHatHaelfteDerMandate : Bool := false
  /-- Davon aus einer Partei (für die Parteirechte). -/
  unterstuetzerEinerPartei : Nat := 0
  /-- Verlangt eine Landtagspartei oder ein Klub? -/
  parteiVerlangt : Bool := false
  /-- Haben alle Klubmitglieder unterschrieben? -/
  alleKlubmitglieder : Bool := false
  /-- Hat diese Partei in der Gesetzgebungsperiode schon verlangt? -/
  parteiHatSchonVerlangt : Bool := false
  deriving Repr

/-- Ist der Weg im Sachverhalt erfüllt? Bruchteile ohne Rundung: `z * Mitglieder ≤ n * Unterstützer`. -/
def erreicht : Weg → Lage → Bool
  | .beschluss, s => s.beschlossen
  | .beschlussMitMindestzustimmung n, s => s.beschlossen && n ≤ s.unterstuetzer
  | .abgeordnete n, s => n ≤ s.unterstuetzer
  | .bruchteil z n, s => z * s.mitglieder ≤ n * s.unterstuetzer
  | .bruchteilNurBeiParteiMitHaelfte z n, s => z * s.mitglieder ≤ n * s.unterstuetzer && s.parteiHatHaelfteDerMandate
  | .partei n, s => n ≤ s.unterstuetzerEinerPartei && !s.parteiHatSchonVerlangt
  | .parteiEinmal, s => s.parteiVerlangt && !s.parteiHatSchonVerlangt
  | .klubEinmalAlleMitglieder, s => s.parteiVerlangt && s.alleKlubmitglieder && !s.parteiHatSchonVerlangt

/-- Ist der Weg ein Minderheitsrecht, kann ihn also eine Minderheit gegen die Mehrheit gehen? -/
def istMinderheitsrecht : Weg → Bool
  | .beschluss => false
  | .beschlussMitMindestzustimmung _ => false
  | _ => true

/-- Die Wege zum Untersuchungsausschuss in den neun Ländern (`none`: im Verfassungstext nicht geregelt). -/
def einsetzung : Land → Zelle (List Weg)
  | .burgenland => zelle none "keine Bestimmung im Bgld. L-VG gefunden (Gesetzesnummer 10000141)" "10000141" 2026 12 9
  | .kaernten => zelle (some [.bruchteil 1 4, .klubEinmalAlleMitglieder]) "Art 69 Abs 1 K-LVG" "LKT40019465" 2024 3 8
  | .niederoesterreich => zelle (some [.beschluss, .bruchteil 1 3]) "Art 33 Abs 1 NÖ LV 1979" "LNO40025597" 2018 3 22
  | .oberoesterreich => zelle (some [.beschluss, .bruchteilNurBeiParteiMitHaelfte 1 3]) "Art 35a Abs 1, 2 Oö. L-VG (Untersuchungskommission)" "LOO12009767" 2000 1 1
  | .salzburg => zelle (some [.bruchteil 1 4, .parteiEinmal]) "Art 28 Abs 5 Sbg. L-VG 1999" "LSB40029494" 2025 9 1
  | .steiermark => zelle (some [.bruchteil 1 3]) "Art 24 Abs 1 Stmk. L-VG 2010" "LST40020247" 2016 8 19
  | .tirol => zelle (some [.beschlussMitMindestzustimmung 10]) "Art 23 Abs 8 Tiroler Landesordnung 1989" "LTI40037472" 2015 9 1
  | .vorarlberg => zelle (some [.beschluss, .partei 3]) "Art 66 Abs 1, 2 Vlbg. LV" "LVB40000071" 2014 7 18
  | .wien => zelle (some [.abgeordnete Wien.mindestUnterstuetzer]) "§ 129c Abs 2 WStV" "LWI40014972" 2021 12 4

/-- Das Ergebnis der Prüfung: drei Ausgänge. -/
inductive Einsetzungsurteil where
  /-- Das Land regelt den Untersuchungsausschuss nicht im Verfassungstext. -/
  | nichtGeregelt
  /-- Kein Weg ist erfüllt. -/
  | nichtErreicht
  /-- Der erste erfüllte Weg der Tabelle. -/
  | erreichtDurch (w : Weg)
  deriving DecidableEq, Repr

/-- Prüft die Wege des Landes gegen den Sachverhalt. -/
def urteil (l : Land) (s : Lage) : Einsetzungsurteil :=
  match (einsetzung l).wert with
  | none => .nichtGeregelt
  | some ws =>
    match ws.find? (fun w => erreicht w s) with
    | some w => .erreichtDurch w
    | none => .nichtErreicht

/-- Wie `urteil`, aber die Zahl der Mitglieder des Landtages wird aus der Tabelle `Organe.landtagsmitglieder` genommen. -/
def urteilMitTabelle (l : Land) (s : Lage) : Einsetzungsurteil :=
  urteil l { s with mitglieder := (landtagsmitglieder l).wert.getD 0 }

/-- Die aufgerundete Mindestzahl eines Bruchteils: `⌈zaehler * Mitglieder / nenner⌉`. -/
def mindestzahl (z n m : Nat) : Nat := (z * m + (n - 1)) / n

/-! ## Sätze -/

/-- Ein Bruchteil gleichbedeutend mit der aufgerundeten Mindestzahl. -/
theorem bruchteil_iff_mindestzahl (z n m u : Nat) (hn : 0 < n) :
    z * m ≤ n * u ↔ mindestzahl z n m ≤ u := by
  unfold mindestzahl
  rw [Nat.div_le_iff_le_mul_add_pred hn]
  have : 0 < n := hn
  constructor <;> intro h <;> omega

/-- Ein Drittel von 56 Mitgliedern: 19 genügen, 18 nicht. -/
theorem ein_drittel_noe : mindestzahl 1 3 56 = 19 := by decide

/-- Wien: 25 von 100 Mitgliedern sind genau ein Viertel. -/
theorem wien_ein_viertel : (landtagsmitglieder .wien).wert = some 100 ∧ Wien.mindestUnterstuetzer * 4 = 100 := by
  exact ⟨rfl, rfl⟩

/-- Wien: Die Tabelle nimmt die Zahl aus dem Wiener Modul. -/
theorem wien_tabelle_aus_wien_modul :
    (einsetzung .wien).wert = some [.abgeordnete Wien.mindestUnterstuetzer] := rfl

/-- Jeder Bruchteil der Tabelle liegt unter der Hälfte der Mitglieder: Es ist ein Minderheitsrecht (zaehler/nenner < 1/2). -/
theorem bruchteil_ist_minderheit (l : Land) (ws : List Weg) (hl : (einsetzung l).wert = some ws) (z n : Nat)
    (h : Weg.bruchteil z n ∈ ws ∨ Weg.bruchteilNurBeiParteiMitHaelfte z n ∈ ws) : 2 * z < n := by
  cases l <;> simp [einsetzung, zelle] at hl <;> subst hl <;> simp at h <;> omega

/-- Ein Minderheitsrecht (ein Weg der Tabelle, der keine Beschlussmehrheit verlangt) gibt es in sieben Ländern; nicht in Tirol und im
    Burgenland. -/
theorem minderheitsrecht_laender (l : Land) :
    (∃ ws, (einsetzung l).wert = some ws ∧ ∃ w ∈ ws, istMinderheitsrecht w = true) ↔ l ≠ .burgenland ∧ l ≠ .tirol := by
  cases l <;> simp [einsetzung, zelle, istMinderheitsrecht]

/-- Mehr Unterstützer lassen ein erreichtes Minderheitsrecht nach Zahl oder Bruchteil erreicht bleiben. -/
theorem erreicht_monoton (w : Weg) (s : Lage) (k : Nat) (h : erreicht w s = true)
    (hw : (∃ n, w = .abgeordnete n) ∨ (∃ z n, w = .bruchteil z n)) :
    erreicht w { s with unterstuetzer := s.unterstuetzer + k } = true := by
  rcases hw with ⟨n, rfl⟩ | ⟨z, n, rfl⟩ <;> simp [erreicht] at h ⊢
  · omega
  · have : n * s.unterstuetzer ≤ n * (s.unterstuetzer + k) := Nat.mul_le_mul_left n (by omega)
    omega

/-! ## Beispiele (fiktive Zahlen, Mitglieder nach der Tabelle `Organe.landtagsmitglieder`) -/

/-- Niederösterreich (56 Mitglieder): 19 Abgeordnete verlangen einen Untersuchungsausschuss, 18 nicht. -/
example : urteilMitTabelle .niederoesterreich { unterstuetzer := 19 } = .erreichtDurch (.bruchteil 1 3) := by decide
example : urteilMitTabelle .niederoesterreich { unterstuetzer := 18 } = .nichtErreicht := by decide

/-- Salzburg (36 Mitglieder): Ein Viertel sind neun. -/
example : urteilMitTabelle .salzburg { unterstuetzer := 9 } = .erreichtDurch (.bruchteil 1 4) := by decide
example : urteilMitTabelle .salzburg { unterstuetzer := 8 } = .nichtErreicht := by decide

/-- Salzburg: Eine Landtagspartei verlangt einmal je Gesetzgebungsperiode; ein zweites Mal nicht mehr. -/
example : urteilMitTabelle .salzburg { unterstuetzer := 2, parteiVerlangt := true } = .erreichtDurch .parteiEinmal := by decide
example : urteilMitTabelle .salzburg { unterstuetzer := 2, parteiVerlangt := true, parteiHatSchonVerlangt := true } = .nichtErreicht := by decide

/-- Kärnten: Ein Klub verlangt, aber nicht alle Klubmitglieder haben unterschrieben: nicht erreicht. -/
example : urteilMitTabelle .kaernten { unterstuetzer := 4, parteiVerlangt := true } = .nichtErreicht := by decide
example : urteilMitTabelle .kaernten { unterstuetzer := 4, parteiVerlangt := true, alleKlubmitglieder := true } =
    .erreichtDurch .klubEinmalAlleMitglieder := by decide

/-- Vorarlberg: Drei Abgeordnete einer Partei reichen, zwei nicht. -/
example : urteilMitTabelle .vorarlberg { unterstuetzerEinerPartei := 3 } = .erreichtDurch (.partei 3) := by decide
example : urteilMitTabelle .vorarlberg { unterstuetzerEinerPartei := 2 } = .nichtErreicht := by decide

/-- Tirol: Zehn Zustimmende reichen nur, wenn der Landtag überhaupt beschließt (Mehrheit). Ein Drittel (12 von 36) hilft ohne Beschluss
    nicht. -/
example : urteilMitTabelle .tirol { unterstuetzer := 12 } = .nichtErreicht := by decide
example : urteilMitTabelle .tirol { unterstuetzer := 10, beschlossen := true } = .erreichtDurch (.beschlussMitMindestzustimmung 10) := by decide

/-- Oberösterreich (56 Mitglieder): Ein Drittel (19) wirkt nur, wenn eine Partei mindestens die Hälfte der Mandate hat. -/
example : urteilMitTabelle .oberoesterreich { unterstuetzer := 19 } = .nichtErreicht := by decide
example : urteilMitTabelle .oberoesterreich { unterstuetzer := 19, parteiHatHaelfteDerMandate := true } =
    .erreichtDurch (.bruchteilNurBeiParteiMitHaelfte 1 3) := by decide

/-- Wien: 25 Abgeordnete von 100: erreicht; 24 nicht. -/
example : urteilMitTabelle .wien { unterstuetzer := 25 } = .erreichtDurch (.abgeordnete 25) := by decide
example : urteilMitTabelle .wien { unterstuetzer := 24 } = .nichtErreicht := by decide

/-- Burgenland: im Verfassungstext nicht geregelt. -/
example : urteilMitTabelle .burgenland { unterstuetzer := 36 } = .nichtGeregelt := by decide

/-- Alle drei Ausgänge des Urteils kommen vor (Nicht-Leerheit). -/
theorem einsetzungsurteil_drei_ausgaenge :
    (∃ l s, urteil l s = .nichtGeregelt) ∧ (∃ l s, urteil l s = .nichtErreicht) ∧ (∃ l s w, urteil l s = .erreichtDurch w) :=
  ⟨⟨.burgenland, {}, by decide⟩, ⟨.wien, {}, by decide⟩, ⟨.wien, { mitglieder := 100, unterstuetzer := 25 }, .abgeordnete 25, by decide⟩⟩

end AustrianLawLean.Landesverfassung.Untersuchung
