import AustrianLawLean.StPO.VerwahrungRechtsschutzDaten
import AustrianLawLean.StPO.AufbereitungAuswertungDaten
import AustrianLawLean.StPO.ErgebnisseEinsichtVerwendung
import AustrianLawLean.StPO.Beschlagnahme
import AustrianLawLean.RAO.Verschwiegenheit

/-!
# Schutz der geistlichen Amtsverschwiegenheit und von Berufsgeheimnissen (§ 144 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 144 (`NOR40202522`).

Das Modul rechnet das **Umgehungsverbot** für die geistliche Amtsverschwiegenheit (Abs 1 Satz 1, bei sonstiger Nichtigkeit) und für das Recht der Berufsgeheimnisträger, die Aussage zu verweigern (Abs 2, § 157 Abs 1 Z 2 bis 4), das **absolute Verbot der Überwachung von Beichtstühlen** (Abs 1 Satz 2), den **Wegfall des Verbots, wenn die geschützte Person selbst der Tat dringend verdächtig ist** (Abs 3 Satz 1), und die **Ermächtigung des Rechtsschutzbeauftragten in diesem Fall** (Abs 3 Satz 2). Es schließt die Verweise von Paket 5 auf § 144 und § 157 Abs 2: Die Wertungen ‚als Beweismittel verwendbar‘ und ‚nicht dem Umgehungsverbot unterliegend‘ in `StPO.Beschlagnahme`, `StPO.AufbereitungAuswertungDaten` und `StPO.ErgebnisseEinsichtVerwendung` kommen jetzt aus `verwendbarNachUmgehungsverbot` (Brücken `zum_akt_bei_umgehung`, `zu_akten_bei_umgehung`, `gesonderter_akt_bei_umgehung`). Das Aussageverweigerungsrecht selbst (§ 157) steht in `RAO.Verschwiegenheit`, die Ermächtigung nach § 115l in `StPO.VerwahrungRechtsschutzDaten`.

Zitate:
* **§ 144 StPO:**
  * § 144 Abs 1 Satz 1: „Die geistliche Amtsverschwiegenheit ist geschützt (§ 155 Z 1), sie darf bei sonstiger Nichtigkeit nicht umgangen werden, insbesondere nicht durch Anordnung oder Durchführung der in diesem Hauptstück enthaltenen Ermittlungsmaßnahmen.“
  * § 144 Abs 1 Satz 2: „Die Anordnung oder Durchführung einer optischen oder akustischen Überwachung von Geistlichen unter Verwendung technischer Mittel in Beichtstühlen oder in Räumen, die zur geistlichen Aussprache bestimmt sind, ist in jedem Fall unzulässig.“
  * § 144 Abs 2: „Die Anordnung oder Durchführung der in diesem Hauptstück enthaltenen Ermittlungsmaßnahmen ist auch unzulässig, soweit dadurch das Recht einer Person, gemäß § 157 Abs. 1 Z 2 bis 4 die Aussage zu verweigern, umgangen wird.“
  * § 144 Abs 3 Satz 1: „Ein Umgehungsverbot nach Abs. 1 erster Satz oder Abs. 2 besteht insoweit nicht, als die betreffende Person selbst der Tat dringend verdächtig ist.“
  * § 144 Abs 3 Satz 2: „In einem solchen Fall ist für die Anordnung und Durchführung einer Ermittlungsmaßnahme in den Fällen der § 135 Abs. 1, 2, 2a und 3 sowie § 136 Abs. 1 Z 2 und 3 eine Ermächtigung des Rechtsschutzbeauftragten (§ 147 Abs. 2) Voraussetzung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 144: 3 Treffer). Nicht abgefragt: VwGH und VfGH.
* § 144, OGH **RS0142759** (`ECLI:AT:OGH0002:2026:RS0142759`, 13Os123/25z; 2026-01-07): »Der Schutz des § 157 Abs 1 Z 4 und Abs 2 StPO und des § 144 Abs 2 StPO erfasst nur jene Informationen, in Ansehung derer der Journalist, Medieninhaber oder Mitarbeiter eines Medienunternehmens als Zeuge (berechtigt) die Aussage verweigern dürfte. Zielt eine gegen einen Angehörigen einer der genannten Berufsgruppen gerichtete Beschlagnahme von Datenträgern und Daten auf die Erhebung von Informationen, die nicht in den von § 157 Abs 1 Z 4 StPO umschriebenen Schutzbereich fallen, erfordert sie auch keine Ermächtigung des Rechtsschutzbeauftragten iSd § 115 l Abs 1 dritter und vierter Satz StPO.« Der Schutz des § 144 Abs 2 erfasst nur die Informationen, die der Berufsgeheimnisträger als Zeuge verweigern dürfte (Lesart im Modell: Eingabe informationImSchutzbereich, für Z 4 nach dem Rechtssatz, für Z 2 und 3 als **Analogie**).
* § 144, OGH **RS0142758** (`ECLI:AT:OGH0002:2026:RS0142758`, 13Os123/25z; 2026-01-07): »Der Schutz des § 157 Abs 1 Z 4 und Abs 2 StPO und des § 144 Abs 2 StPO erfasst nur jene Informationen, in Ansehung derer der Journalist, Medieninhaber oder Mitarbeiter eines Medienunternehmens als Zeuge (berechtigt) die Aussage verweigern dürfte. Der Schutz besteht somit dann nicht, wenn der Berufsgeheimnisträger selbst der Tat dringend verdächtig ist. In einem solchen Fall ist daher auch keine Ermächtigung des Rechtsschutzbeauftragten iSd § 115 l Abs 1 dritter und vierter Satz StPO erforderlich.« Der Schutz besteht nicht, wenn der Berufsgeheimnisträger selbst der Tat dringend verdächtig ist; das deckt sich mit Abs 3 Satz 1 (`umgehungsverbot`, `dringender Tatverdacht schlägt den Schutz`). Zur Ermächtigung nach § 115l sagt der Rechtssatz, sie sei dann nicht erforderlich: Das betrifft § 115l (`VerwahrungRechtsschutzDaten.ermaechtigungsverfahren`), nicht die in Abs 3 Satz 2 genannten Maßnahmen nach den §§ 135 und 136.
* § 144, OGH **RS0126452** (`ECLI:AT:OGH0002:2010:RS0126452`, 13Os130/10g (13Os136/10i); 2026-01-07): »§ 110 Abs 1 Z 1 StPO stellt eine gesetzliche Eingriffsbefugnis iSd Art 10 Abs 2 MRK dar, die jedoch durch den von § 31 MedienG garantierten Schutz des Redaktionsgeheimnisses eingeschränkt wird. Dieser umfasst unter anderem ausnahmslos alles, was Medieninhabern, Herausgebern, Medienmitarbeitern und Arbeitnehmern eines Medienunternehmens oder Mediendienstes im Hinblick auf ihre Tätigkeit mitgeteilt wurde, wenn die Mitteilung Aufschluss über schwere und schwerste Verbrechen geben könnte. Zwar gilt der Schutz des Redaktionsgeheimnisses nach § 144 Abs 3 erster Satz StPO nicht gegenüber Beschuldigten, jedoch nur, soweit diese „der Tat dringend verdächtig“ sind.« Der Schutz des Redaktionsgeheimnisses gilt nach Abs 3 Satz 1 nicht gegenüber Beschuldigten, ‚jedoch nur, soweit diese der Tat dringend verdächtig sind‘: Der bloße Tatverdacht reicht nicht, es kommt auf den dringenden Tatverdacht an (Eingabe dringenderTatverdacht; `nein` lässt das Verbot bestehen, `offen` lässt das Ergebnis offen, soweit ein Verbot sonst in Betracht kommt).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Auch unzulässig, soweit … umgangen wird‘ (Abs 2) und ‚unzulässig‘ (Abs 1 Satz 2):** Abs 2 nennt als Verbot eine Rechtsfolge (‚unzulässig‘), aber nur ‚soweit‘ das Recht umgangen wird; das Modell rechnet dies als hinreichenden Grund des Verbots (Umgehung `ja`: `ausgeschlossen`) und aus dem Fehlen einer Umgehung nichts (‚nicht geregelt‘, kein Umkehrschluss). Abs 1 Satz 2 sagt ‚in jedem Fall unzulässig‘: Kein Umstand, auch kein dringender Tatverdacht, nimmt das Verbot (`beichtstuhl_ueberwachung_immer_ausgeschlossen`).
* **‚Bei sonstiger Nichtigkeit‘ nur in Abs 1 Satz 1:** Abs 2 nennt keine Nichtigkeit; ob sie auch für das Umgehungsverbot des Abs 2 gilt, sagt der Text nicht. § 157 Abs 2 nennt sie für dieselbe Umgehung; das Modell rechnet die Nichtigkeit nur für die geistliche Amtsverschwiegenheit (`nichtigkeitBeiVerstoss`), für Abs 2 ‚nicht geregelt‘.
* **‚Insoweit nicht, als die betreffende Person selbst der Tat dringend verdächtig ist‘ (Abs 3 Satz 1):** Das Modell lässt das Verbot ‚insoweit‘ nur im Umfang des dringenden Verdachts entfallen; da es keine Teile der Maßnahme unterscheidet, steht die Wertung dringenderTatverdacht für die gesamte Maßnahme (ein offener Tatverdacht lässt ein sonst feststehendes oder offenes Verbot offen; ein feststehender Tatverdacht lässt es entfallen, auch wenn die Umgehung offen ist).
* **‚In einem solchen Fall‘ (Abs 3 Satz 2):** Das Modell bezieht den Satz auf den Fall, dass das Umgehungsverbot wegen des dringenden Tatverdachts entfällt; die Ermächtigung ist dann Voraussetzung (notwendige Bedingung), und ihr Fehlen schließt die Maßnahme aus. Die Aufzählung der Maßnahmen (§ 135 Abs 1, 2, 2a und 3, § 136 Abs 1 Z 2 und 3) ist abschließend gelesen: Für andere Maßnahmen sagt der Satz nichts. Ohne ‚nur‘ im Wortlaut ist das eine Lesart.
* **Ermächtigung nach § 115l:** Abs 3 Satz 2 nennt die Beschlagnahme von Datenträgern nach § 115l nicht; deren Ermächtigung regelt § 115l Abs 1 Satz 3 und 4 selbst (`VerwahrungRechtsschutzDaten.ermaechtigungsverfahren`, mit der Lesart nach RS0142758 und RS0142759).

## Befunde

* **Umgehungsverbot (`schutz_umgehung_beispiele`, `umgehung_wie_157_abs2`):** Eine Maßnahme, die das Recht zur Aussageverweigerung oder die geistliche Amtsverschwiegenheit umgeht, ist ausgeschlossen; das gilt nicht, wenn die Person selbst der Tat dringend verdächtig ist (Abs 3 Satz 1). Für Z 2 deckt sich das mit `RAO.Verschwiegenheit.umgehung`.
* **Beichtstuhl (`beichtstuhl_ueberwachung_immer_ausgeschlossen`):** Die optische oder akustische Überwachung von Geistlichen mit technischen Mitteln im Beichtstuhl oder in Räumen zur geistlichen Aussprache ist in jedem Fall ausgeschlossen, auch bei dringendem Tatverdacht.
* **Ermächtigung (`schutz_ermaechtigung_beispiele`):** Bei dringendem Tatverdacht der geschützten Person braucht eine Maßnahme nach § 135 oder § 136 Abs 1 Z 2 und 3 die Ermächtigung des Rechtsschutzbeauftragten; ohne sie ist die Maßnahme ausgeschlossen.
* **Nichtigkeit (`schutz_nichtigkeit_beispiele`):** Die Umgehung der geistlichen Amtsverschwiegenheit ist bei sonstiger Nichtigkeit verboten; für Abs 2 sagt der Text keine Nichtigkeit.
* **Brücken zu Paket 5 (`zum_akt_bei_umgehung`, `zu_akten_bei_umgehung`, `gesonderter_akt_bei_umgehung`):** Steht das Umgehungsverbot fest, ist die Unterlage nicht zum Akt zu nehmen, die Auswertung nicht zu den Akten zu nehmen und kein gesonderter Akt anzulegen.

**Annahmen:** Alle Wertungen (Umgehung, Schutzbereich, dringender Tatverdacht) und Tatsachen sind Eingaben. Wer zu welcher Gruppe der Berufsgeheimnisträger gehört (§ 157 Abs 1 Z 2 bis 4), steht in `RAO.Verschwiegenheit` und `StPO.VerwahrungRechtsschutzDaten` (`Schutzperson`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-06.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 19 Mutanten, 17 gültig, 15 getötet, 2 überlebt, 2 ungültig. Die 2 Überlebenden vertauschen nur die Operanden oder die Klammerung von `Wertung.und` oder `Wertung.oder` (gleichwertig). Definition ohne Killer: `umgehungsverbot` (der einzige gültige Mutant vertauscht die Argumente von `umgehungOhneAusnahme`, das in beiden symmetrisch ist: gleichwertig).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht abgebildet sind innerhalb der Stellen:

* Die Einzelheiten der Ermittlungsmaßnahmen der §§ 134 bis 140 und die Beschränkung auf einen Teil der Maßnahme (‚insoweit‘).
* Wer ‚Geistlicher‘ ist und was ‚zur geistlichen Aussprache bestimmt‘ ist (Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 144 StPO, OGH RS0142758, RS0142759, RS0126452 | `beichtstuhl_ueberwachung_immer_ausgeschlossen`, `schutz_umgehung_beispiele`, `schutz_verwendbar_beispiele`, `schutz_ermaechtigung_beispiele`, `schutz_nichtigkeit_beispiele`, `umgehung_wie_157_abs2`, `zum_akt_bei_umgehung`, `zu_akten_bei_umgehung`, `gesonderter_akt_bei_umgehung`

namespace AustrianLawLean.StPO.SchutzBerufsgeheimnisse

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.VerwahrungRechtsschutzDaten (Schutzperson)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Das Umgehungsverbot ohne die Ausnahme des Abs 3 Satz 1: Für die geistliche Amtsverschwiegenheit (Abs 1 Satz 1) und für das Recht, die Aussage nach § 157 Abs 1 Z 2 bis 4 zu verweigern (Abs 2), ist eine Maßnahme ausgeschlossen, soweit sie das Recht umgeht (Wertung, hinreichender Grund des Verbots: `ja` ergibt `ausgeschlossen`, `nein` nichts, `offen` bleibt `offen`). Nur Informationen, die die Person als Zeugin verweigern dürfte, sind geschützt (RS0142758, RS0142759; für Z 2 und 3 als Analogie): Die Maßnahme umgeht das Recht nur, wenn die Information im Schutzbereich liegt. Für die geistliche Amtsverschwiegenheit gilt der Schutzbereich nach Abs 1 Satz 1 (‚was ihnen in der Beichte … anvertraut wurde‘, § 155 Abs 1 Z 1) ebenfalls als Eingabe.
    * @key p144/abs1/satz1
    * @key p144/abs2 -/
def umgehungOhneAusnahme (p : Schutzperson) (massnahmeUmgehtDasRecht informationImSchutzbereich : Wertung) : Ausgang :=
  match p with
  | .keine => .nichtGeregelt
  | _ => AustrianLawLean.StPO.AntragEinstellung.vonWertungVerbot (Wertung.und massnahmeUmgehtDasRecht informationImSchutzbereich)

/-- § 144 Abs 1 Satz 1, Abs 2 und Abs 3 Satz 1: Das Umgehungsverbot besteht „insoweit nicht, als die betreffende Person selbst der Tat dringend verdächtig ist“: Bei dringendem Tatverdacht entfällt das Verbot (`nichtGeregelt`: die Zulässigkeit der Maßnahme folgt dann aus den anderen Vorschriften); ohne dringenden Tatverdacht gilt das Verbot ohne Ausnahme; ist der Tatverdacht offen und das Verbot sonst feststehend oder offen, bleibt das Ergebnis `offen`; steht kein Verbot fest und ist auch keines offen, gibt es nichts, was offen wäre (`nichtGeregelt`, feststehend schlägt offen). Ein feststehender dringender Tatverdacht lässt das Verbot in jedem Fall entfallen, auch wenn die Umgehung selbst noch offen ist (`nichtGeregelt`, nicht `offen`).
    Das Verbot der Überwachung im Beichtstuhl (Abs 1 Satz 2) steht in `ueberwachungImBeichtstuhl`; der dringende Tatverdacht nimmt es nicht.
    * @key p144/abs3/satz1 -/
def umgehungsverbot (p : Schutzperson) (massnahmeUmgehtDasRecht informationImSchutzbereich dringenderTatverdacht : Wertung) : Ausgang :=
  let ohneAusnahme := umgehungOhneAusnahme p massnahmeUmgehtDasRecht informationImSchutzbereich
  match dringenderTatverdacht with
  | .ja => .nichtGeregelt
  | .nein => ohneAusnahme
  | .offen =>
      match ohneAusnahme with
      | .ausgeschlossen => .offen
      | a => a

/-- § 144 Abs 1 Satz 2: Die Anordnung oder Durchführung einer optischen oder akustischen Überwachung von Geistlichen unter Verwendung technischer Mittel in Beichtstühlen oder in Räumen, die zur geistlichen Aussprache bestimmt sind, ist in jedem Fall unzulässig (`ausgeschlossen`); fehlt eines der Merkmale, sagt der Satz nichts (`nichtGeregelt`).
    * @key p144/abs1/satz2 -/
def ueberwachungImBeichtstuhl (geistlicher optischOderAkustisch technischeMittel inBeichtstuhlOderRaumZurAussprache : Bool) : Ausgang :=
  if geistlicher && optischOderAkustisch && technischeMittel && inBeichtstuhlOderRaumZurAussprache then .ausgeschlossen else .nichtGeregelt

/-- Das Verbot des Satzes 2 gilt „in jedem Fall“: Auch ein dringender Tatverdacht des Geistlichen nimmt es nicht (Abs 3 Satz 1 nennt nur ‚Abs. 1 erster Satz oder Abs. 2‘). Das Ergebnis hängt von keiner Wertung ab. -/
theorem beichtstuhl_ueberwachung_immer_ausgeschlossen :
    ueberwachungImBeichtstuhl true true true true = .ausgeschlossen ∧ ueberwachungImBeichtstuhl false true true true = .nichtGeregelt ∧
    ueberwachungImBeichtstuhl true false true true = .nichtGeregelt ∧ ueberwachungImBeichtstuhl true true false true = .nichtGeregelt ∧
    ueberwachungImBeichtstuhl true true true false = .nichtGeregelt := by
  decide

/-- Die Nichtigkeit nach Abs 1 Satz 1: Ein Verstoß gegen das Umgehungsverbot für die geistliche Amtsverschwiegenheit ist ‚bei sonstiger Nichtigkeit‘ verboten (`besteht` die Nichtigkeit, wenn gegen das Verbot verstoßen wurde); für das Recht nach Abs 2 nennt § 144 keine Nichtigkeit (`nichtGeregelt`).
    * @key p144/abs1/satz1 -/
def nichtigkeitBeiVerstoss (p : Schutzperson) (verstossGegenDasUmgehungsverbot : Bool) : Ausgang :=
  match p with
  | .zeugnisverbotParagraph155Abs1Z1 => if verstossGegenDasUmgehungsverbot then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-- Die Maßnahmen, für die Abs 3 Satz 2 die Ermächtigung des Rechtsschutzbeauftragten verlangt: § 135 Abs 1, 2, 2a und 3, § 136 Abs 1 Z 2 und § 136 Abs 1 Z 3; alle anderen sind ‚andere‘. -/
inductive Massnahme where
  | paragraph135Abs1
  | paragraph135Abs2
  | paragraph135Abs2a
  | paragraph135Abs3
  | paragraph136Abs1Z2
  | paragraph136Abs1Z3
  | andere
  deriving DecidableEq, Repr

/-- § 144 Abs 3 Satz 2: In dem Fall, dass die Person selbst der Tat dringend verdächtig ist, ist für die Anordnung und Durchführung einer Maßnahme nach § 135 Abs 1, 2, 2a und 3 oder § 136 Abs 1 Z 2 und 3 eine Ermächtigung des Rechtsschutzbeauftragten (§ 147 Abs 2) „Voraussetzung“: eine notwendige Bedingung. Fehlt die Ermächtigung bei dringendem Tatverdacht, ist die Maßnahme ausgeschlossen; liegt sie vor, folgt daraus allein nichts (`nichtGeregelt`). Ist der Tatverdacht offen, bleibt es bei fehlender Ermächtigung `offen`. Für andere Maßnahmen und ohne dringenden Tatverdacht sagt der Satz nichts (`nichtGeregelt`).
    * @key p144/abs3/satz2 -/
def ermaechtigungErforderlich (m : Massnahme) (dringenderTatverdacht : Wertung) (ermaechtigungDesRechtsschutzbeauftragten : Bool) : Ausgang :=
  match m with
  | .andere => .nichtGeregelt
  | _ =>
      if ermaechtigungDesRechtsschutzbeauftragten then .nichtGeregelt
      else match dringenderTatverdacht with
        | .ja => .ausgeschlossen
        | .nein => .nichtGeregelt
        | .offen => .offen

/-- Das Ergebnis des Umgehungsverbots als Wertung ‚als Beweismittel verwendbar und nicht dem Umgehungsverbot unterliegend‘: ein feststehendes Verbot ist `nein`, ein offenes `offen`; sonst steht aus § 144 nichts entgegen (`ja`, kein Beleg für die Verwendbarkeit aus anderen Gründen). Das ist die Schnittstelle zu den Eingaben der Module aus Paket 5. -/
def verwendbarNachUmgehungsverbot : Ausgang → Wertung
  | .ausgeschlossen => .nein
  | .offen => .offen
  | .besteht | .nichtGeregelt => .ja

/-- Beispiele: Die Umgehung des Rechts zur Aussageverweigerung ist ausgeschlossen; dringender Tatverdacht nimmt das Verbot (auch ein offenes), offener Tatverdacht macht ein feststehendes oder offenes Verbot offen; eine Information außerhalb des Schutzbereichs wird nicht umgangen (nicht geregelt); ohne Schutzperson nichts geregelt. -/
theorem schutz_umgehung_beispiele :
    umgehungsverbot .aussageverweigerungParagraph157Abs1Z2 .ja .ja .nein = .ausgeschlossen ∧
    umgehungsverbot .aussageverweigerungParagraph157Abs1Z2 .ja .ja .ja = .nichtGeregelt ∧
    umgehungsverbot .aussageverweigerungParagraph157Abs1Z2 .ja .ja .offen = .offen ∧
    umgehungsverbot .aussageverweigerungParagraph157Abs1Z4 .ja .nein .nein = .nichtGeregelt ∧
    umgehungsverbot .aussageverweigerungParagraph157Abs1Z4 .nein .ja .nein = .nichtGeregelt ∧
    umgehungsverbot .aussageverweigerungParagraph157Abs1Z3 .offen .ja .nein = .offen ∧
    umgehungsverbot .aussageverweigerungParagraph157Abs1Z3 .nein .offen .offen = .nichtGeregelt ∧
    umgehungsverbot .aussageverweigerungParagraph157Abs1Z3 .offen .ja .ja = .nichtGeregelt ∧
    umgehungsverbot .aussageverweigerungParagraph157Abs1Z3 .offen .ja .offen = .offen ∧
    umgehungsverbot .zeugnisverbotParagraph155Abs1Z1 .ja .ja .nein = .ausgeschlossen ∧
    umgehungsverbot .keine .ja .ja .nein = .nichtGeregelt := by
  decide

/-- Beispiele zur Schnittstelle `verwendbarNachUmgehungsverbot`: ein feststehendes Verbot ist `nein`, ein offenes Ergebnis `offen`, sonst `ja`. -/
theorem schutz_verwendbar_beispiele :
    verwendbarNachUmgehungsverbot .ausgeschlossen = .nein ∧ verwendbarNachUmgehungsverbot .offen = .offen ∧
    verwendbarNachUmgehungsverbot .besteht = .ja ∧ verwendbarNachUmgehungsverbot .nichtGeregelt = .ja := by
  decide

/-- Beispiele zu Abs 3 Satz 2: Bei dringendem Tatverdacht ist die Maßnahme ohne Ermächtigung ausgeschlossen, mit Ermächtigung nicht geregelt; ohne dringenden Tatverdacht und bei einer anderen Maßnahme sagt der Satz nichts; ist der Tatverdacht offen, bleibt es ohne Ermächtigung offen. -/
theorem schutz_ermaechtigung_beispiele :
    ermaechtigungErforderlich .paragraph135Abs1 .ja false = .ausgeschlossen ∧ ermaechtigungErforderlich .paragraph135Abs1 .ja true = .nichtGeregelt ∧
    ermaechtigungErforderlich .paragraph136Abs1Z3 .ja false = .ausgeschlossen ∧ ermaechtigungErforderlich .paragraph135Abs3 .nein false = .nichtGeregelt ∧
    ermaechtigungErforderlich .andere .ja false = .nichtGeregelt ∧ ermaechtigungErforderlich .paragraph135Abs2a .offen false = .offen ∧
    ermaechtigungErforderlich .paragraph135Abs2a .offen true = .nichtGeregelt := by
  decide

/-- Beispiele zur Nichtigkeit: Nur die geistliche Amtsverschwiegenheit hat sie ausdrücklich. -/
theorem schutz_nichtigkeit_beispiele :
    nichtigkeitBeiVerstoss .zeugnisverbotParagraph155Abs1Z1 true = .besteht ∧ nichtigkeitBeiVerstoss .zeugnisverbotParagraph155Abs1Z1 false = .nichtGeregelt ∧
    nichtigkeitBeiVerstoss .aussageverweigerungParagraph157Abs1Z2 true = .nichtGeregelt ∧ nichtigkeitBeiVerstoss .keine true = .nichtGeregelt := by
  decide

/-- Brücke zu § 157 Abs 2 (`RAO.Verschwiegenheit.umgehung`): Für einen Rechtsanwalt, Notar oder Wirtschaftstreuhänder (§ 157 Abs 1 Z 2) deckt sich das Umgehungsverbot mit dem der Berufsgesetze: geschütztes Wissen, das eine Maßnahme umgehen würde, ist `unzulässig`, hier `ausgeschlossen`; nicht geschütztes Wissen wird nicht umgangen. -/
theorem umgehung_wie_157_abs2 :
    umgehungsverbot .aussageverweigerungParagraph157Abs1Z2 .ja .ja .nein = .ausgeschlossen ∧
    AustrianLawLean.RAO.Verschwiegenheit.umgehung true false = .unzulaessig ∧
    umgehungsverbot .aussageverweigerungParagraph157Abs1Z2 .ja .nein .nein = .nichtGeregelt ∧
    AustrianLawLean.RAO.Verschwiegenheit.umgehung false false = .nichtGeschuetzt := by
  decide

/-- Brücke zu § 112 Abs 2 Satz 2 (`Beschlagnahme.zumAktGenommen`): Steht das Umgehungsverbot fest, ist die Unterlage nach der Rechtssatz-Lesart (RS0133858) nicht zum Akt zu nehmen (`ausgeschlossen`), auch wenn die Frist abgelaufen ist und der Betroffene nichts bezeichnet hat; nach dem Wortlaut ohne Einschränkung bliebe die Pflicht (`besteht`, die Spannung steht in `Beschlagnahme`). -/
theorem zum_akt_bei_umgehung (p : Schutzperson) (u i d : Wertung) (h : umgehungsverbot p u i d = .ausgeschlossen) :
    AustrianLawLean.StPO.Beschlagnahme.zumAktGenommen true false .ja (verwendbarNachUmgehungsverbot (umgehungsverbot p u i d)) = .ausgeschlossen := by
  rw [h]; rfl

/-- Brücke zu § 115i Abs 1 Satz 3 (`AufbereitungAuswertungDaten.zuAktenZuNehmen`): Ergebnisse, die dem Umgehungsverbot unterliegen, sind nicht zu den Akten zu nehmen, gleichgültig, ob sie von Bedeutung sind (`nichtGeregelt`: die Pflicht des Satzes 3 besteht nicht; Vernichtung nach Abs 5). -/
theorem zu_akten_bei_umgehung (p : Schutzperson) (u i d : Wertung) (b : Wertung) (h : umgehungsverbot p u i d = .ausgeschlossen) :
    AustrianLawLean.StPO.AufbereitungAuswertungDaten.zuAktenZuNehmen b (verwendbarNachUmgehungsverbot (umgehungsverbot p u i d)) = .nichtGeregelt := by
  rw [h]; cases b <;> rfl

/-- Brücke zu § 140 Abs 2 Satz 1 (`ErgebnisseEinsichtVerwendung.gesondertenAktAnlegen`): Steht das Umgehungsverbot fest, ist die Verwendung als Beweismittel nicht zulässig und ein gesonderter Akt nicht anzulegen (`nichtGeregelt`). -/
theorem gesonderter_akt_bei_umgehung (p : Schutzperson) (u i d : Wertung) (h : umgehungsverbot p u i d = .ausgeschlossen) :
    AustrianLawLean.StPO.ErgebnisseEinsichtVerwendung.gesondertenAktAnlegen true (verwendbarNachUmgehungsverbot (umgehungsverbot p u i d)) = .nichtGeregelt := by
  rw [h]; rfl

end AustrianLawLean.StPO.SchutzBerufsgeheimnisse
