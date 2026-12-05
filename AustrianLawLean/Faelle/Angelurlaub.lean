import AustrianLawLean.Fischerei

/-!
# Fall 4.5: Angelurlaub mit Gastkarte und Kindern

## Sachverhalt

Karl aus Wien (geboren am 5. Mai 1980) fährt am 15. August 2026 mit seinem Sohn Jonas (geboren am 1. Juli
2013, also 13 Jahre alt) und seiner Tochter Lena (geboren am 15. August 2014, also genau an diesem Tag 12
Jahre alt) zum Angeln. Karl hat am 1. August in Niederösterreich eine Fischergastkarte bekommen, dazu seinen
Lichtbildausweis und die Lizenz des Reviers; Jonas hat eine eigene Jahresfischerkarte (die Abgabe ist bezahlt)
und eine Lizenz. Jonas fängt einen Hecht von 48 Zentimetern; das Brittelmaß sei laut Verordnung 50 Zentimeter, eine
Schonzeit gelte nicht (beides ist angenommen, die Verordnung ist nicht modelliert).

Darf Karl am 15. August und am 31. August mit der Gastkarte fischen? Darf Jonas allein fischen oder nur mit
Karl? Darf Jonas den Hecht behalten? Wie wäre es, wenn die Familie stattdessen in Oberösterreich angelt, und
was droht, wenn Karl die Legitimation vergisst?

## Was der Fall zeigt

* **Niederösterreich: Gastkarte, Lizenz und 30 Tage:** Mit Gastkarte, Ausweis und Lizenz darf Karl am 14. Tag
  nach der Ausfolgung fischen; ohne Lizenz nicht. Am 31. August (Tag 30) ist die Gastkarte nach § 16 Abs 6
  abgelaufen (`karl_noe`).
* **Niederösterreich: Jonas ist unmündig:** Unter 14 Jahren braucht Jonas eigene Fischereidokumente, eine Lizenz
  und die Aufsicht einer volljährigen Person, die Fischereidokumente bei sich hat (§ 9 Abs 4). Allein fischt er ohne Aufsicht, mit Karl
  ist es zulässig; fehlt die Lizenz, fehlt sie. Das Fischenlassen ohne Aufsicht ist für den gesetzlichen Vertreter
  eine Verwaltungsübertretung (§ 36 Abs 1 Z 7, bis 7 000 Euro) (`jonas_noe`).
* **Der Hecht (`hecht`):** 48 Zentimeter erreichen das Brittelmaß von 50 nicht: In Niederösterreich ist die
  Aneignung verboten (§ 12 Abs 2 zweiter Punkt), in Oberösterreich ist der Hecht sofort zurückzusetzen
  (§ 30 Abs 2). Mit 52 Zentimetern wäre er erlaubt, auch mit Ausnahmebescheid beziehungsweise
  Ausnahmebewilligung.
* **Oberösterreich (Variante):** Jonas darf mit seiner Jahresfischerkarte und Lizenz allein fischen; Kinder unter
  12 brauchen die Aufsichtsperson (§ 13 Abs 4). Lena erreicht das Mindestalter von 12 für die Gastfischerkarte
  im Modell am 15. August (Beginn des Geburtstags, § 903 Satz 1 ABGB als Analogie); am Vortag nicht. Die Gastkarte
  gilt drei Wochen: 20 Tage nach der Ausstellung noch, 21 Tage nicht mehr. Höchstens zwei Gastkarten im Jahr
  (`oberoesterreich`).
* **Strafen und Vergleich:** Vergisst Karl die Legitimation, drohen in Niederösterreich bis zu 7 000 Euro, in
  Oberösterreich bis zu 2 200 Euro; Fischen ganz ohne Legitimation kostet in Oberösterreich bis zu 10 000 Euro
  (`strafen`). Gasttage pro Jahr: 30 in Niederösterreich, bis zu 42 in Oberösterreich (`laender`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: NÖ
Fischereigesetz 2001 § 4 (`LNO40010849`), § 9 (`LNO40010854`), § 10 (`LNO40015314`), § 11 (`LNO40010856`), § 12
(`LNO40010857`), § 14 (`LNO40015318`), § 15 (`LNO40010860`), § 16 (`LNO40010861`), § 36 (`LNO40032637`);
Oö. Fischereigesetz 2020 § 13 (`LOO40021162`), § 14 (`LOO40021163`), § 15 (`LOO40025089`), § 16
(`LOO40021165`), § 20 (`LOO40021169`), § 30 (`LOO40025092`), § 48 (`LOO40025096`); ABGB § 21
(`NOR40192976`).

## Nicht modelliert

* Die Verordnungen zu Schonzeiten und Brittelmaßen (hier angenommen), die Ausstellung der Karten, die Abgaben,
  die Höhe der Strafe im Rahmen, Verfall und Fangmittel.
* Ob Jonas die Fischerkarte oder die Gastkarte hat: Unmündige brauchen nach § 9 Abs 4 mit § 11 Abs 1 und § 3 Z 16
  eigene Fischereidokumente (Lesart, gestützt durch die Landtagsmaterialien zum Gesetz von 2001); der Fall nimmt
  an, dass Jonas eine Fischerkarte mit bezahlter Abgabe hat. Das Mindestalter von 10 Jahren steht nur in der
  Fischerkursverordnung (Kurs), nicht im Gesetz.
* Die übrigen sieben Länder, darunter Kärnten.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Angelurlaub

open Grundlagen

/-- Die Papiere von Karl in Niederösterreich: Gastkarte (ausgefolgt am 1. August, am 15. August also Tag 14)
    mit Ausweis und Lizenz; er ist nicht selbst Fischereiausübungsberechtigter. -/
def karlPapiere : NOeFischG.Fischerkarte.Dokumente :=
  { fischerkarte := none, gastkarte := some ⟨true, 14⟩, lichtbildausweis := true,
    fremdeLegitimation := false, lizenz := true, ausuebungsberechtigt := false }

/-- Die Papiere von Jonas in Niederösterreich: eigene Fischerkarte mit bezahlter Abgabe, Lizenz. -/
def jonasPapiere : NOeFischG.Fischerkarte.Dokumente :=
  { fischerkarte := some ⟨true, true⟩, gastkarte := none, lichtbildausweis := false,
    fremdeLegitimation := false, lizenz := true, ausuebungsberechtigt := false }

/-- Teil 1 (Niederösterreich, Karl): Mit Gastkarte, Ausweis und Lizenz darf Karl fischen (§ 9 Abs 1); ohne
    Lizenz nicht; am 31. August (Tag 30) ist die Gastkarte nicht mehr gültig (§ 16 Abs 6). -/
theorem karl_noe :
    NOeFischG.Fischerkarte.pruefung ⟨1980, 5, 5⟩ ⟨2026, 8, 15⟩ karlPapiere false = .zulaessig ∧
    NOeFischG.Fischerkarte.pruefung ⟨1980, 5, 5⟩ ⟨2026, 8, 15⟩ { karlPapiere with lizenz := false } false
      = .dokumenteFehlen ∧
    NOeFischG.Fischerkarte.Gastkarte.gueltig ⟨true, 29⟩ = true ∧
    NOeFischG.Fischerkarte.Gastkarte.gueltig ⟨true, 30⟩ = false ∧
    NOeFischG.Fischerkarte.pruefung ⟨1980, 5, 5⟩ ⟨2026, 8, 31⟩
      { karlPapiere with gastkarte := some ⟨true, 30⟩ } false = .dokumenteFehlen := by
  decide

/-- Teil 2 (Niederösterreich, Jonas): Er ist unmündig; allein ohne Aufsicht fehlt die Aufsicht, mit Karl
    (Aufsicht mit Dokumenten) ist es zulässig, ohne Lizenz fehlt die Lizenz (§ 9 Abs 4). Die Strafe für das
    Fischenlassen ohne Aufsicht (§ 36 Abs 1 Z 7) beträgt bis zu 7 000 Euro. -/
theorem jonas_noe :
    NOeFischG.Fischerkarte.unmuendig ⟨2013, 7, 1⟩ ⟨2026, 8, 15⟩ = true ∧
    NOeFischG.Fischerkarte.pruefung ⟨2013, 7, 1⟩ ⟨2026, 8, 15⟩ jonasPapiere false = .aufsichtFehlt ∧
    NOeFischG.Fischerkarte.pruefung ⟨2013, 7, 1⟩ ⟨2026, 8, 15⟩ jonasPapiere true = .zulaessig ∧
    NOeFischG.Fischerkarte.pruefung ⟨2013, 7, 1⟩ ⟨2026, 8, 15⟩ { jonasPapiere with lizenz := false } true
      = .lizenzFehlt ∧
    NOeFischG.Fischereirecht.hoechst .unmuendigerOhneAufsicht = 700000 := by
  decide

/-- Teil 3 (der Hecht): 48 Zentimeter unter dem angenommenen Brittelmaß von 50: verboten in Niederösterreich,
    in Oberösterreich zurückzusetzen; mit 52 Zentimetern oder mit Ausnahme erlaubt. -/
theorem hecht :
    NOeFischG.Fischereirecht.aneignung ⟨false, 480, 500, false⟩ = .verbotenBrittelmass ∧
    OoeFischG.Schonzeit.folge ⟨false, 480, 500, false⟩ = .zuruecksetzenBrittelmass ∧
    NOeFischG.Fischereirecht.aneignung ⟨false, 520, 500, false⟩ = .erlaubt ∧
    OoeFischG.Schonzeit.folge ⟨false, 520, 500, false⟩ = .entnahmeErlaubt ∧
    NOeFischG.Fischereirecht.aneignung ⟨false, 480, 500, true⟩ = .erlaubt ∧
    OoeFischG.Schonzeit.folge ⟨false, 480, 500, true⟩ = .entnahmeErlaubt := by
  decide

/-- Teil 4 (Variante Oberösterreich): Jonas (13) mit Jahreskarte und Lizenz allein: zulässig; ein Kind unter 12
    braucht die Aufsichtsperson; Lena erreicht das Mindestalter am 15. August, nicht am Tag davor; Karls
    Gastkarte gilt 20 Tage, nicht 21; die dritte Gastkarte gibt es nie. -/
theorem oberoesterreich :
    OoeFischG.Legitimation.pruefung ⟨2013, 7, 1⟩ ⟨2026, 8, 15⟩ ⟨true, false, false, false, true⟩
      ⟨false, false, false⟩ = .zulaessig ∧
    OoeFischG.Legitimation.pruefung ⟨2016, 7, 1⟩ ⟨2026, 8, 15⟩ ⟨true, false, false, false, true⟩
      ⟨false, false, false⟩ = .aufsichtFehlt ∧
    OoeFischG.Legitimation.alterErreicht ⟨2014, 8, 15⟩ ⟨2026, 8, 15⟩ = true ∧
    OoeFischG.Legitimation.alterErreicht ⟨2014, 8, 15⟩ ⟨2026, 8, 14⟩ = false ∧
    OoeFischG.Legitimation.gastkarteGueltig 20 = true ∧ OoeFischG.Legitimation.gastkarteGueltig 21 = false ∧
    OoeFischG.Legitimation.gastkarteZulaessig ⟨1980, 5, 5⟩ ⟨2026, 8, 15⟩ 2 = false := by
  decide

/-- Teil 5 (Strafen): Die Legitimation vergessen: Niederösterreich bis 7 000 Euro, Oberösterreich bis
    2 200 Euro; ganz ohne Legitimation in Oberösterreich bis 10 000 Euro mit Verfall der Geräte. -/
theorem strafen :
    Fischerei.hoechststrafeNichtMitgefuehrt .niederoesterreich = some 700000 ∧
    Fischerei.hoechststrafeNichtMitgefuehrt .oberoesterreich = some 220000 ∧
    Fischerei.hoechststrafeOhneLegitimation .oberoesterreich = some 1000000 ∧
    OoeFischG.Schonzeit.verfallMoeglich .ohneLegitimation = true := by
  decide

/-- Teil 6 (Vergleich): Gasttage pro Jahr und Mindestalter in den beiden Ländern; Kärnten ist nicht
    modelliert. -/
theorem laender :
    Fischerei.gasttageProJahr .niederoesterreich = some 30 ∧
    Fischerei.gasttageProJahr .oberoesterreich = some 42 ∧
    Fischerei.mindestalterKarte .oberoesterreich = some (.ab 12) ∧
    Fischerei.mindestalterKarte .kaernten = none := by
  decide

end AustrianLawLean.Faelle.Angelurlaub
