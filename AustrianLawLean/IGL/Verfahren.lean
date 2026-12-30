import AustrianLawLean.IGL.Grenzwerte
import AustrianLawLean.Grundlagen.Datum

/-!
# Immissionsschutzgesetz – Luft: Ausweisung, Statuserhebung und Maßnahmenverordnung (§§ 7, 8, 10)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Immissionsschutzgesetz – Luft (IG-L, Gesetzesnummer 10011027) § 7 (`NOR40192301`), § 8 (`NOR40192302`), § 10 (`NOR40192304`). Diese Fassung ist die letzte.

**Außer Kraft seit 29. Dezember 2026.** Das Immissionsschutzgesetz – Luft 2027 (IG-L 2027, BGBl. I Nr. 125/2026, kundgemacht am 28. Dezember 2026) ist seit dem Tag nach der Kundmachung in Kraft. Dieses Modul gilt für Sachverhalte bis 28. Dezember 2026; Es bleibt für diese Zeit und für § 55 Abs 4 IG-L 2027 (bestimmte Änderungsverfahren) von Bedeutung. Das neue Recht samt Übergang rechnen `IGL2027.Grenzwerte`, `IGL2027.Plaene`, `IGL2027.Massnahmen`, `IGL2027.Genehmigung`, `IGL2027.Strafen` und `IGL2027.Rechtsschutz` (RIS-Nummer 20013372). Wortlaut laut Kundmachung:
* **§ 54 Abs 1 IG-L 2027:** *Dieses Bundesgesetz tritt mit dem der Kundmachung folgenden Tag in Kraft.* **Abs 2 Z 1:** außer Kraft treten *Art. I und Art. VII des Bundesgesetzes […] (Immissionsschutzgesetz – Luft, IG-L), BGBl. I Nr. 115/1997, in der Fassung BGBl. I Nr. 73/2018, unbeschadet § 55 Abs. 4*.
* Geltung als Datum: `IGL.Grenzwerte.altesRechtGilt`.

Zitate:
* **§ 7 Abs 1 IG-L (Satz 1):** „Sofern an einer gemäß § 5 betriebenen Messstelle eine Überschreitung eines in den Anlagen 1, 2, 4 oder 5 oder in einer Verordnung nach § 3 Abs. 5 festgelegten Immissionsgrenz-, Immissionsziel- oder Alarmwerts festgestellt wird, hat der Landeshauptmann diese Überschreitung im Monatsbericht, sofern es sich um einen Halbstundenmittelwert, einen Mittelwert über acht Stunden oder einen Tagesmittelwert handelt, oder im Jahresbericht (§ 4 Abs. 2 Z 8 lit. c), sofern es sich um einen Halbjahresmittelwert, einen Jahresmittelwert oder einen Wert mit jahresbezogenen Überschreitungsmöglichkeiten handelt, auszuweisen und festzustellen, ob die Überschreitung eines Immissionsgrenzwerts auf 1. einen Störfall, 2. eine andere in absehbarer Zeit nicht wiederkehrende erhöhte Immission, 3. die Aufwirbelung von Partikeln nach der Ausbringung von Streusand, Streusalz oder Splitt auf Straßen im Winterdienst oder 4. Emissionen aus natürlichen Quellen zurückzuführen ist.“
* **§ 8 Abs 1 IG-L:** „Der Landeshauptmann hat innerhalb von neun Monaten ab der Ausweisung der Überschreitung eines Immissionsgrenzwerts eine Statuserhebung gemäß Abs. 2 zu erstellen, wenn 1. die Überschreitung eines in den Anlagen 1 oder 2 oder in einer Verordnung nach § 3 Abs. 5 festgelegten Immissionsgrenzwerts an einer gemäß § 5 betriebenen Messstelle festgestellt wird und 2. die Überschreitung nicht auf a) einen Störfall (§ 7 Abs. 1 Z 1), b) eine andere in absehbarer Zeit nicht wiederkehrende erhöhte Immission (§ 7 Abs. 1 Z 2), c) die Aufwirbelung von Partikeln nach der Ausbringung von Streusand, Streusalz oder Splitt auf Straßen im Winterdienst (§ 7 Abs. 1 Z 3) oder d) Emissionen aus natürlichen Quellen (§ 7 Abs. 1 Z 4) zurückzuführen ist.“
* **§ 8 Abs 5 und 6 IG-L (Auszug):** „Innerhalb einer Frist von sechs Wochen können die genannten Behörden und Interessenvertretungen eine schriftliche Stellungnahme an den Landeshauptmann abgeben.“ (Abs 5) „Die Statuserhebung ist bei den Gemeinden, die innerhalb des voraussichtlichen Sanierungsgebiets (Abs. 2 Z 4) liegen, zur öffentlichen Einsicht aufzulegen. Jedermann kann innerhalb einer Frist von sechs Wochen eine schriftliche Stellungnahme an den Landeshauptmann abgeben.“ (Abs 6)
* **§ 8 Abs 7 IG-L:** „Die Erstellung einer Statuserhebung kann unterbleiben, wenn für den betreffenden Luftschadstoff 1. bereits eine Statuserhebung erstellt wurde, 2. die Emissionssituation sich nicht wesentlich geändert hat, 3. die Überschreitung des Immissionsgrenzwerts an einer Messstelle innerhalb des ermittelten (Abs. 2 Z 4) oder ausgewiesenen Sanierungsgebiets (§ 9a Abs. 1) auftritt und 4. sich die Immissionssituation in diesem Gebiet nicht wesentlich verschlechtert hat.“
* **§ 10 Abs 1 IG-L (Satz 1 und 2):** „Maßnahmen gemäß den §§ 13 bis 16 sind auf Grundlage des Programms gemäß § 9a vom Landeshauptmann oder Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft, sofern dieser gemäß § 9a Abs. 7 zuständig ist, spätestens 21 Monate nach Ablauf des Jahres, in dem die Grenzwertüberschreitung festgestellt oder die Überschreitung des AEI durch den Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft ausgewiesen wurde, mit Verordnung anzuordnen. In der Verordnung ist das Sanierungsgebiet, in dem die jeweilige Maßnahme gilt, festzulegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH Ro 2014/07/0096, 28. 5. 2015, Rechtssatz `J02`** (IG-L 1997 §§ 13 bis 16, § 9a): „Auf Basis des Luftreinhalteprogramms Steiermark 2011 bzw. 2014 (welches auf Grundlage des § 9a IG-L 1997 erlassen wurde) hat der LH - in Ausnahmefällen auch der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft - die gemäß §§ 13 bis 16 IG-L 1997 zu ergreifenden hoheitlichen Maßnahmen durch eine Verordnung verbindlich anzuordnen.“ Dies ist die Rechtsform der Maßnahmen nach § 10; die Frist des § 10 Abs 1 rechnet `massnahmenFrist`.

## Befunde

* **Das PM-10-Tagesmittel wird in zwei Berichten ausgewiesen (`berichte_pm10`):** Ein Tagesmittelwert gehört in den Monatsbericht, ein Wert mit jahresbezogenen Überschreitungsmöglichkeiten (die zulässigen Tage nach der Anlage 1a) in den Jahresbericht; beide Fälle treffen bei PM 10 beim Tagesmittelwert zusammen. Das Modell gibt für diese Kombination beide Berichte aus.
* **Die Statuserhebung hat zwei Voraussetzungen und vier Ausnahmen (`statuserhebung_beispiele`):** Sie ist nur bei einer Überschreitung an einer nach § 5 betriebenen Messstelle zu erstellen und nur, wenn die Ursache keiner der vier Ausnahmen entspricht. Frist: neun Monate ab der Ausweisung (Monatsende wird geklemmt: Ausweisung am 31. 5. 2027 gibt Frist bis 29. 2. 2028).
* **Unterbleiben der Statuserhebung nach Abs 7 verlangt alle vier Voraussetzungen (`unterbleiben_alle_vier`).** Fehlt eine, gibt es keine Möglichkeit zum Unterbleiben.
* **Die Maßnahmenverordnung ist spätestens am 30. September des zweiten Folgejahres anzuordnen (`massnahmenfrist_30_september`):** 21 Monate nach dem 31. Dezember des Jahres der Feststellung ergeben nach der Klemmregel den 30. September des übernächsten Jahres, unabhängig vom Jahr.

**Annahmen:** (1) Ob die Überschreitung festgestellt wurde, ob die Messstelle nach § 5 betrieben wird und welche Ursache (`Ursache`) vorliegt, ist Eingabe. (2) „Ablauf des Jahres“ ist der 31. Dezember des Jahres der Feststellung; „21 Monate“ werden kalendermäßig gezählt (`Datum.plusMonate`), ohne Verschiebung auf einen Werktag. Das Gesetz ordnet das nicht an; es ist die gewählte Lesart. (3) Für die Sechs-Wochen-Fristen des § 8 Abs 5 und 6 nennt das Gesetz keinen Beginn; Lesart: der Tag der Kenntnisbringung bzw. der Beginn der Auflegung (Eingabe), 42 Tage. (4) Eine Fristüberschreitung durch den Landeshauptmann (Säumnis) hat im IG-L keine eigene Rechtsfolge im Wortlaut; das Modell gibt nur das Fristende an.

## Nicht modelliert

* Der Inhalt der Statuserhebung (§ 8 Abs 2), die Zusammenfassung nach Abs 3, die länderübergreifenden Regeln (Abs 3a, 4), die Zuständigkeit des Bundesministers (Abs 8), der AEI (§ 7 Abs 2, § 8 Abs 1a), das Programm (§ 9a), die Grundsätze (§ 9b), die Evaluierung (§ 10 Abs 4), die Verordnung über Streusand (§ 7 Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 10 IG-L, VwGH Ro 2014/07/0096 | `berichte_pm10`, `statuserhebung_beispiele`, `unterbleiben_alle_vier`, `massnahmenfrist_30_september`

namespace AustrianLawLean.IGL.Verfahren

open AustrianLawLean.Grundlagen

/-- Die Art des Mittelwerts, an dem eine Überschreitung festgestellt wird (§ 7 Abs 1). -/
inductive Mittelwert where
  | hmw
  | mw8
  | tmw
  | halbjahr
  | jmw
  deriving DecidableEq, Repr

/-- Die Berichte, in denen der Landeshauptmann die Überschreitung auszuweisen hat. -/
inductive Bericht where
  | monatsbericht
  | jahresbericht
  deriving DecidableEq, Repr

/-- § 7 Abs 1: Der Bericht je Mittelwert; `jahresbezogen` ist wahr, wenn für den Wert jahresbezogene Überschreitungsmöglichkeiten gelten (beim Tagesmittelwert von PM 10 nach der Anlage 1a). Die Liste ist nach Monats- und Jahresbericht geordnet. -/
def berichte (m : Mittelwert) (jahresbezogen : Bool) : List Bericht :=
  (match m with
   | .hmw | .mw8 | .tmw => [Bericht.monatsbericht]
   | .halbjahr | .jmw => []) ++ (if jahresbezogen || m == .halbjahr || m == .jmw then [Bericht.jahresbericht] else [])

/-- Die Ursachen, die nach § 7 Abs 1 Z 1 bis 4 festzustellen sind (`keine`: keine davon trifft zu). -/
inductive Ursache where
  | keine
  | stoerfall
  | einmaligErhoeht
  | winterdienst
  | natuerlich
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung der Pflicht zur Statuserhebung (§ 8 Abs 1 und 7). -/
inductive Status where
  /-- Keine Statuserhebung nach § 8 Abs 1 (keine Überschreitung an einer § 5-Messstelle oder eine der Ausnahmeursachen). -/
  | nichtErforderlich
  /-- Die Statuserhebung ist bis zu diesem Tag (einschließlich) zu erstellen. -/
  | erstellenBis (d : Datum)
  /-- Die Statuserhebung ist an sich bis zu diesem Tag zu erstellen, kann aber nach Abs 7 unterbleiben. -/
  | kannUnterbleiben (sonstBis : Datum)
  deriving DecidableEq, Repr

/-- § 8 Abs 7: Alle vier Voraussetzungen zusammen: bereits eine Statuserhebung für den Schadstoff, Emissionssituation nicht wesentlich geändert, Überschreitung innerhalb des (ausgewiesenen) Sanierungsgebiets, Immissionssituation nicht wesentlich verschlechtert. -/
def unterbleibenMoeglich (bereits emissionGleich imSanierungsgebiet nichtVerschlechtert : Bool) : Bool :=
  bereits && emissionGleich && imSanierungsgebiet && nichtVerschlechtert

/-- § 8 Abs 1: Die Statuserhebung bis neun Monate nach der Ausweisung (kalendermäßig mit Klemmregel); Abs 7 macht daraus eine Möglichkeit zu unterbleiben. -/
def statuserhebung (ueberschreitungAnMessstelle : Bool) (u : Ursache) (unterbleibt : Bool) (ausweisung : Datum) : Status :=
  if ueberschreitungAnMessstelle && u == .keine then
    (if unterbleibt then .kannUnterbleiben (Datum.plusMonate ausweisung 9) else .erstellenBis (Datum.plusMonate ausweisung 9))
  else .nichtErforderlich

/-- § 8 Abs 5 und 6: Das Ende der Stellungnahmefrist von sechs Wochen (42 Tage; Beginn Eingabe, Lesart: Kenntnisbringung bzw. Auflegung). -/
def stellungnahmeEnde (beginn : Datum) : Datum := Datum.plusTage beginn 42

/-- § 10 Abs 1: Die Verordnung ist spätestens 21 Monate nach Ablauf des Jahres der Feststellung anzuordnen (Lesart: ab dem 31. Dezember des Jahres, kalendermäßig mit Klemmregel). -/
def massnahmenFrist (jahrDerFeststellung : Nat) : Datum := Datum.plusMonate ⟨jahrDerFeststellung, 12, 31⟩ 21

/-- Monatsbericht für HMW, MW8 und TMW, Jahresbericht für Halbjahres- und Jahresmittelwerte; PM 10 beim Tagesmittelwert (jahresbezogene Überschreitungsmöglichkeit) in beiden. -/
theorem berichte_pm10 :
    berichte .hmw false = [.monatsbericht] ∧ berichte .mw8 false = [.monatsbericht] ∧ berichte .tmw false = [.monatsbericht] ∧
    berichte .tmw true = [.monatsbericht, .jahresbericht] ∧ berichte .jmw false = [.jahresbericht] ∧
    berichte .halbjahr false = [.jahresbericht] := by
  decide

/-- (Definitionssatz, ausgewiesen: entfaltet `berichte`.) Jede Überschreitung wird in mindestens einem Bericht ausgewiesen. -/
theorem berichte_nicht_leer (m : Mittelwert) (j : Bool) : berichte m j ≠ [] := by
  cases m <;> cases j <;> decide

/-- Die Statuserhebung: Pflicht nur bei Überschreitung an einer § 5-Messstelle ohne Ausnahmeursache; Ausweisung am 31. 5. 2027 gibt als Frist den 29. 2. 2028 (Klemmregel, Schaltjahr); jede Ausnahmeursache und eine fehlende Messstelle führen zu `nichtErforderlich`. -/
theorem statuserhebung_beispiele :
    statuserhebung true .keine false ⟨2027, 5, 31⟩ = .erstellenBis ⟨2028, 2, 29⟩ ∧
    statuserhebung true .keine true ⟨2027, 5, 31⟩ = .kannUnterbleiben ⟨2028, 2, 29⟩ ∧
    statuserhebung true .stoerfall false ⟨2027, 5, 31⟩ = .nichtErforderlich ∧
    statuserhebung true .winterdienst false ⟨2027, 5, 31⟩ = .nichtErforderlich ∧
    statuserhebung false .keine false ⟨2027, 5, 31⟩ = .nichtErforderlich ∧
    statuserhebung true .keine false ⟨2027, 3, 15⟩ = .erstellenBis ⟨2027, 12, 15⟩ := by
  decide +kernel

/-- (Definitionssatz, ausgewiesen: entfaltet `unterbleibenMoeglich`.) Das Unterbleiben setzt alle vier Voraussetzungen voraus. -/
theorem unterbleiben_alle_vier (a b c d : Bool) :
    unterbleibenMoeglich a b c d = true ↔ a = true ∧ b = true ∧ c = true ∧ d = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp [unterbleibenMoeglich]

/-- Die Maßnahmenverordnung ist in jedem Jahr spätestens am 30. September des übernächsten Jahres anzuordnen: Feststellung 2027: 30. 9. 2029. -/
theorem massnahmenfrist_30_september (j : Nat) : massnahmenFrist j = ⟨j + 2, 9, 30⟩ := by
  simp [massnahmenFrist, Datum.plusMonate, Datum.tageImMonat]

/-- Beispiel der Sechs-Wochen-Stellungnahme: Beginn 4. 1. 2027, Ende 15. 2. 2027. -/
theorem stellungnahme_beispiel : stellungnahmeEnde ⟨2027, 1, 4⟩ = ⟨2027, 2, 15⟩ := by
  decide +kernel

end AustrianLawLean.IGL.Verfahren
