import AustrianLawLean.StbG.Verleihung
import AustrianLawLean.StGG.Aemter
import AustrianLawLean.BVG.Gleichheit
import AustrianLawLean.BVG.Gleichstellung

/-!
# Fall 7.14: Zugang zum Amt (fiktiver Fall)

**Dieser Fall ist erfunden.** Namen, Orte und Ereignisse sind nicht echt, und es gibt keine Aktenzahl und keinen Bescheid dazu. Er zeigt nur, wie `StGG.Aemter` (Art 3 StGG),
`BVG.Gleichheit` (Art 7 Abs 1 B-VG), `BVG.Gleichstellung` (Art 7 Abs 4 B-VG) und `StbG.Verleihung` (Staatsbürgerschaft) an einem Sachverhalt zusammenspielen.

## Sachverhalt

Herr Novak, 43, Staatsangehöriger eines Drittstaates, lebt seit elf Jahren rechtmäßig und niedergelassen in Österreich, sein Lebensunterhalt ist gesichert, er hat keine Verurteilungen. Er hat eine
Lernbehinderung und konnte deshalb weder den Deutschnachweis noch die Prüfung über die Grundkenntnisse erbringen. Er möchte in der Gemeindeverwaltung eine Stelle antreten, die hoheitliche Aufgaben
umfasst (Bescheidwesen), also ein öffentliches Amt im Sinn des Art 3 StGG. Die Gemeinde hat ihm gesagt, die Stelle gebe es nur für Staatsbürger. Er beantragt deshalb die Staatsbürgerschaft nach dem regulären Weg
(§ 10 StbG); die Landesregierung weist ab, weil die Nachweise nach § 10a StbG fehlen. Nach der Verleihung (Variante B) bewirbt er sich und wird wegen seiner Behinderung nicht zum Bewerbungsverfahren zugelassen
(Variante C). Daneben (Variante D): Eine Gemeindebedienstete kandidiert für den Nationalrat.

Kann Herr Novak das Amt antreten? Was gilt für die Abweisung wegen der fehlenden Nachweise? Was gilt, wenn er Staatsbürger ist und trotzdem abgewiesen wird? Und darf man öffentlich Bedienstete in ihren politischen Rechten beschränken?

## Was der Fall zeigt

* **Ohne Staatsbürgerschaft kein öffentliches Amt (`hauptfall_fremder`):** Ein Fremder bekommt bei einem öffentlichen Amt das Ergebnis `staatsbuergerschaftVorausgesetzt` (Art 3 Satz 2 StGG; VfGH B70/94). Das ist keine Ungleichbehandlung
  nach Satz 1; ob die Stelle ein „öffentliches Amt“ ist (hoheitliche Aufgaben), ist hier als `ja` **angenommen**.
* **Der Weg über die Staatsbürgerschaft (`weg_staatsbuergerschaft`, `weg_mit_ausnahme`):** Auf dem regulären Weg (Aufenthalt zehn Jahre, niedergelassen fünf, Lebensunterhalt, allgemeine Voraussetzungen erfüllt) fehlen allein
  die Nachweise (`fehlt .nachweise`). Wendet man die Ausnahme von den Nachweisen an (`ausnahme := true`), ist die Verleihung zulässig, ein Anspruch besteht auf dem regulären Weg nicht (`regulaer_nie_anspruch`).
* **Die Abweisung wegen der fehlenden Nachweise bei Behinderung (`behinderung_verboten`):** Art 7 Abs 1 Satz 3 B-VG gilt für „Jedermann“, auch für Herrn Novak als Nicht-Staatsbürger (E1909/2025). Das Modell
  nimmt an, dass die Benachteiligung nicht gerechtfertigt ist (`rechtfertigung := .nein`): **Annahme des Falls**, angelehnt an VfGH E151/2026 (Verletzung bei Abweisung wegen fehlender Deutsch- und Grundkenntnisnachweise),
  nicht eine Entscheidung. Mit offener Rechtfertigung bliebe das Ergebnis `offen`. Eine Entscheidung des VfGH ist nicht Herr Novaks Fall (`Praxisfaelle/StaatsbuergerschaftBehinderung.lean`).
* **Die Brücke zwischen den Normen (`bruecke`):** Ob Herr Novak Staatsbürger werden *kann*, hängt davon ab, ob die Nachweise-Ausnahme angewandt wird (`kannStaatsbuergerWerden`); erst danach ist er Staatsbürger im Sinn des Art 3
  Satz 1 und des Art 7 Abs 1 Satz 1. Wird sie nicht angewandt, bleibt es bei Variante A.
* **Variante C: Ungleicher Zugang trotz Staatsbürgerschaft (`variante_c_unsachlich`, `variante_c_sachlich`):** Ist der Zugang ungleich und unsachlich, ist das Ergebnis `unsachlich`; das Recht nach Art 3 ist nach WII-1/96 aber nur
  dann verletzt, wenn die Bewerbung verweigert wurde (`rechtVerletzt`). Wird nicht bestellt, obwohl die Bewerbung zugelassen war, ist das Recht nicht verletzt (G181/02: kein Anspruch auf Bestellung, `variante_c_kein_anspruch`).
  Ist die Differenzierung sachlich (etwa weil die Behinderung den Dienst unmöglich macht, hier Annahme), ist sie gerechtfertigt.
* **Variante D: Politische Rechte öffentlich Bediensteter (`variante_d`):** Art 7 Abs 4 B-VG gewährleistet die „ungeschmälerte“ Ausübung; eine Beschränkung ist geschmälert, außer sie ist verfassungsrechtlich geboten
  (B1202/02 betrifft einen Bediensteten, der Mitglied einer Landesregierung wurde und dem § 2 Abs 1 UnvereinbarkeitsG die Berufsausübung untersagt; für eine bloße Kandidatur trägt das nicht).
  Hier **angenommen**: geboten.

## Verwendete Normen

RIS, 10. Dezember 2026, CC BY 4.0. Der volle Wortlaut samt Rechtsprechung steht in den Modulen `StGG/Aemter.lean` (Art 3 StGG, `NOR12000060`), `BVG/Gleichheit.lean` (Art 7 Abs 1 B-VG, `NOR40152496`),
`BVG/Gleichstellung.lean` (Art 7 Abs 4) und `StbG/Verleihung.lean` (§§ 10, 10a StbG).

Judikatur: VfGH B70/94 (10. 10. 1995); WII-1/96 (14. 3. 1997); G181/02 (29. 11. 2002); E1909/2025 (7. 10. 2025); E151/2026 (2. 10. 2026); B1202/02 (10. 12. 2003). Zitate samt Geschäftszahlen in den Modulen.

## Nicht modelliert

* Die Zulassung zum Bewerbungsverfahren im Einzelnen, die Rechtsmittel, Landesrecht der Gemeinde, das Verhältnis zum Unionsrecht (kein Ausschluss der Fremden bei bestimmten Ämtern, nicht gelesen).
* Ob die Behörde die Ausnahme von den Nachweisen nach § 10a Abs 2 StbG anwenden darf, ist in `StbG.Verleihung` nur als Eingabe `ausnahme` vorhanden; der Fall zeigt, was folgt, nicht ob sie anzuwenden ist.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.ZugangZumAmt

open StbG.Verleihung

/-- Herr Novak: elf Jahre rechtmäßig und niedergelassen, nie im Ausland (in Monaten: 132). -/
def novakAufenthalt : Aufenthalt := ⟨132, 132, 0⟩

/-- Die allgemeinen Voraussetzungen sind erfüllt, kein Hindernis (Annahme des Falls). -/
def allgemeinOk : Allgemein :=
  { keineVerurteilungenOderVerfahren := true, internationaleBeziehungenUnberuehrt := true, bejahendEingestellt := true,
    keineSchaedlichenBeziehungen := true, verleihungshindernisAbs2 := false, ausscheidenUnterlassenAbs3 := false }

/-- Kann die Person nach dem Ergebnis der Prüfung Staatsbürger werden (die Verleihung ist zulässig oder besteht ein Anspruch)? -/
def kannStaatsbuergerWerden : Ergebnis → Bool
  | .fehlt _ => false
  | .verleihungZulaessig => true
  | .anspruch => true

/-- Herr Novak ohne Ausnahme: Nachweise fehlen. -/
def novakOhneAusnahme : Ergebnis := pruefe .regulaer grundPerson novakAufenthalt true keineNachweise allgemeinOk

/-- Herr Novak mit der Ausnahme von den Nachweisen (Behinderung). -/
def novakMitAusnahme : Ergebnis := pruefe .regulaer grundPerson novakAufenthalt true { keineNachweise with ausnahme := true } allgemeinOk

/-- Variante A (Hauptfall): Fremder und öffentliches Amt. -/
theorem hauptfall_fremder :
    StGG.Aemter.pruefe { staatsbuerger := false, bewerbungVerweigert := true, oeffentlichesAmt := .ja } = .staatsbuergerschaftVorausgesetzt := by
  decide

theorem weg_staatsbuergerschaft : novakOhneAusnahme = .fehlt .nachweise := by decide

theorem weg_mit_ausnahme : novakMitAusnahme = .verleihungZulaessig := by decide

/-- Art 7 Abs 1 Satz 3: Die Abweisung wegen der fehlenden Nachweise bei Behinderung ist (angenommen: ungerechtfertigt) verboten, auch für den Nicht-Staatsbürger. -/
theorem behinderung_verboten :
    BVG.Gleichheit.pruefe { staatsbuerger := false, anknuepfung := some .behinderung, differenziert := true, vergleichbar := .ja, rechtfertigung := .nein } =
      .verboten .satz3 ∧
    BVG.Gleichheit.pruefe { staatsbuerger := false, anknuepfung := some .behinderung, differenziert := true, vergleichbar := .ja } =
      .offen .rechtfertigung := by
  decide

/-- Die Brücke: Ohne die Ausnahme kann er nicht Staatsbürger werden, mit ihr schon; danach gilt für ihn Art 3 Satz 1 statt Satz 2. -/
theorem bruecke :
    kannStaatsbuergerWerden novakOhneAusnahme = false ∧ kannStaatsbuergerWerden novakMitAusnahme = true ∧
    StGG.Aemter.pruefe { staatsbuerger := kannStaatsbuergerWerden novakOhneAusnahme, bewerbungVerweigert := true, oeffentlichesAmt := .ja } =
      .staatsbuergerschaftVorausgesetzt ∧
    StGG.Aemter.pruefe { staatsbuerger := kannStaatsbuergerWerden novakMitAusnahme, bewerbungVerweigert := true, oeffentlichesAmt := .ja, ungleicherZugang := .nein } = .nichtBetroffen .keineUngleichbehandlung := by
  decide

/-- Variante C: Staatsbürger, Bewerbung wegen der Behinderung verweigert, unsachlich: `unsachlich` und das Recht ist verletzt. -/
theorem variante_c_unsachlich :
    StGG.Aemter.pruefe { staatsbuerger := true, bewerbungVerweigert := true, oeffentlichesAmt := .ja, ungleicherZugang := .ja, sachlich := .nein } =
      .unsachlich ∧
    StGG.Aemter.rechtVerletzt { staatsbuerger := true, bewerbungVerweigert := true, oeffentlichesAmt := .ja, ungleicherZugang := .ja, sachlich := .nein } =
      .ja := by
  decide

/-- Variante C, sachlich gerechtfertigt (Annahme): kein Verstoß. -/
theorem variante_c_sachlich :
    StGG.Aemter.pruefe { staatsbuerger := true, bewerbungVerweigert := true, oeffentlichesAmt := .ja, ungleicherZugang := .ja, sachlich := .ja } =
      .sachlichGerechtfertigt ∧
    StGG.Aemter.rechtVerletzt { staatsbuerger := true, bewerbungVerweigert := true, oeffentlichesAmt := .ja, ungleicherZugang := .ja, sachlich := .ja } =
      .nein := by
  decide

/-- Variante C: Die Bewerbung wurde nicht verweigert; nicht bestellt zu werden verletzt Art 3 nicht (kein Anspruch auf Bestellung). -/
theorem variante_c_kein_anspruch :
    StGG.Aemter.rechtVerletzt { staatsbuerger := true, bewerbungVerweigert := false, oeffentlichesAmt := .ja, ungleicherZugang := .ja, sachlich := .nein } =
      .nein := by
  decide

/-- Variante D: Ist die Beschränkung verfassungsrechtlich geboten (hier **Annahme des Falls**; B1202/02 betrifft ein Regierungsamt, nicht die Kandidatur), ist sie `verfassungsrechtlichGeboten`; ohne diese Gebotenheit wäre die Beschränkung geschmälert; ist sie offen, ist das Ergebnis offen. -/
theorem variante_d :
    BVG.Gleichstellung.abs4_pruefe true .ja .ja = .verfassungsrechtlichGeboten ∧
    BVG.Gleichstellung.abs4_pruefe true .ja .nein = .geschmaelert ∧
    BVG.Gleichstellung.abs4_pruefe true .ja .offen = .offen := by
  decide

end AustrianLawLean.Faelle.ZugangZumAmt
