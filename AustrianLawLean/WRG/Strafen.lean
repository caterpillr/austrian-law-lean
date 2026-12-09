import AustrianLawLean.VStG.Verjaehrung

/-!
# Wasserrechtsgesetz 1959: Strafen für konsenslose Maßnahmen (§ 137 Abs 1 bis 3 und 7)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Wasserrechtsgesetz 1959 (WRG 1959), BGBl. Nr. 215/1959: § 137 (`NOR40191823`). Die Liste der Bestimmungen des Gesetzes in der Fassung vom
1. Jänner 2030 trägt dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 137 Abs 1 WRG (Einleitung, Z 16 gekürzt):** „Eine Verwaltungsübertretung begeht und ist, sofern die Tat nicht nach Abs. 2, 3 oder 4 einer strengeren Strafe unterliegt, mit einer Geldstrafe bis
  zu 3 630 € zu bestrafen, wer […] 16. ohne wasserrechtliche Bewilligung oder entgegen einer solchen eine gemäß §§ 31a oder 31c bewilligungspflichtige Maßnahme setzt oder eine bewilligungspflichtige Anlage
  errichtet oder betreibt, nach § 38 bewilligungspflichtige besondere bauliche Herstellungen vornimmt, eine nach § 40 bewilligungspflichtige Entwässerungsanlage errichtet oder betreibt, nach § 41 Abs. 1 oder
  2 bewilligungspflichtige Schutz- oder Regulierungswasserbauten errichtet, […]“
* **§ 137 Abs 2 WRG (Einleitung, Z 1, 2, 5 und 8 gekürzt):** „Eine Verwaltungsübertretung begeht und ist, sofern die Tat nicht nach Abs. 3 oder 4 einer strengeren Strafe unterliegt, mit einer Geldstrafe
  bis zu 14 530 €, im Falle der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu vier Wochen, zu bestrafen, wer 1. ohne gemäß § 9 Abs. 1 oder 2 erforderliche wasserrechtliche Bewilligung oder entgegen einer
  solchen Tagwässer benutzt oder der Benutzung dienende Anlagen errichtet, ändert oder betreibt; 2. ohne gemäß § 10 Abs. 2 oder 3 erforderliche wasserrechtliche Bewilligung oder entgegen einer solchen
  Grundwasser erschließt oder benutzt, in den Grundwasserhaushalt eingreift, hiefür dienende Anlagen errichtet, ändert oder betreibt oder artesische Brunnen errichtet oder betreibt; […] 5. ohne Bewilligung oder
  entgegen einer solchen eine gemäß § 32 bewilligungspflichtige Einwirkung auf Gewässer oder eine gemäß § 32b bewilligungspflichtige Indirekteinleitung vornimmt; […] 8. anzeigepflichtige Maßnahmen (§§ 32b, 34, 114
  Abs. 1, 115) in Angriff nimmt, ohne diese drei Monate vorher der Wasserrechtsbehörde anzuzeigen.“
* **§ 137 Abs 3 WRG (Einleitung, Z 5, 9 und 11 gekürzt):** „Eine Verwaltungsübertretung begeht und ist mit einer Geldstrafe bis zu 36 340 €, im Falle der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu sechs
  Wochen, zu bestrafen, wer […] 5. nach § 38 bewilligungspflichtige besondere bauliche Herstellungen vornimmt oder nach § 41 Abs. 1 oder 2 bewilligungspflichtige Schutz- oder Regulierungswasserbauten errichtet und dadurch zu
  erheblichen Wasserverheerungen beiträgt; […] 9. in den Fällen des Abs. 2 Z 1 oder 2 (§§ 9 und 10) den Wasserhaushalt erheblich schädigt; […] 11. ohne Bewilligung oder entgegen einer solchen eine gemäß § 32 Abs. 1 und 2
  bewilligungspflichtige Einwirkung auf Gewässer vornimmt und dadurch eine erhebliche Verunreinigung der Gewässer bewirkt; […]“
* **§ 137 Abs 7 WRG:** „Die Verfolgung einer Person ist unzulässig, wenn gegen sie binnen einem Jahr von der Behörde keine Verfolgungshandlung vorgenommen worden ist. Bei Errichtung oder Änderung einer Wasseranlage ohne
  wasserrechtliche Bewilligung beginnt die Verjährung erst nach Beseitigung des konsenslosen Zustandes. […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WRG 1959 §9" --gericht Vwgh --text` und `ris.py judikatur "WRG §38" --gericht Vwgh --text` (die jeweils ersten zehn Treffer gelesen).
* **VwGH Ra 2021/07/0005 (1. 6. 2023), Rechtssatz L03:** „Nach der klaren gesetzlichen Regelung des § 137 Abs. 2 Z 1 WRG 1959 wird nicht nur eine nach § 9 Abs. 1 oder 2 bewilligungspflichtige Wasserbenutzung unter Strafe gestellt, sondern
  auch u.a. bereits die Errichtung von einer solchen Benutzung dienenden bewilligungspflichtigen Anlagen. […] Sollte eine Wasserbenutzung im Tatzeitraum tatsächlich nicht stattgefunden haben, so hat dies auf die Strafbarkeit des
  Errichters der Anlage keinen Einfluss, solange der konsenslose Zustand nicht beseitigt und damit der rechtswidrige Zustand aufrechterhalten wird.“ Das Modell ordnet die Errichtung ohne Bewilligung deshalb demselben Tatbestand zu wie
  die Benutzung (`Tatbestand.ohneBewilligungTagwasser`); die Rechtsprechung bestätigt hier den Wortlaut.
* **VwGH Ra 2024/07/0151 (22. 8. 2025), Rechtssatz L01 (ECLI:AT:VWGH:2025:RA2024070151.L01):** „Bei der Verwaltungsübertretung nach § 38 Abs. 1 iVm § 137 Abs. 1 Z 16 WRG 1959 handelt es sich um ein Ungehorsamsdelikt im Sinn von § 5 Abs. 1
  VStG, weil zum Tatbestand dieser Verwaltungsübertretung der Eintritt eines Schadens oder einer Gefahr nicht gehört, weswegen es Sache des Beschuldigten ist, glaubhaft zu machen, dass ihn an der Begehung der Verwaltungsübertretung kein
  Verschulden trifft“. Die Beweislast für das Verschulden ist nicht modelliert; der Satz erklärt aber, warum die Rechenregel keinen Erfolg verlangt: Die Strafbarkeit des Abs 1 Z 16 hängt am Tun ohne Bewilligung, nicht an einem Schaden;
  erst die erhebliche Wirkung hebt in den Strafrahmen des Abs 3 (`erheblich_nie_milder`).

## Modellannahmen

* Die Rechenregel gibt den **Höchstbetrag** des Strafrahmens (Euro mal 100 in Cent) und die Ersatzfreiheitsstrafe zurück, nicht die Strafe im Einzelfall (Ermessen, § 19 VStG: nicht modelliert).
  „Erheblich“ (Wasserverheerungen, Schädigung des Wasserhaushalts, Verunreinigung) ist eine Eingabe.
* Der Abs 1 nennt keine Ersatzfreiheitsstrafe (`ersatzfreiheitWochen = none`); sie bestimmt sich dann nach dem VStG, das hier nicht modelliert ist. `none` heißt ‚im § 137 Abs 1 nicht genannt‘, nicht ‚keine‘.
* Die Verjährung nach Abs 7 Satz 1 und 2: Beginn der Frist ist bei einer konsenslosen Anlage der Tag der Beseitigung (Annahme: „nach Beseitigung“ als der Tag der Beseitigung, die VStG-Rechnung `VStG.Verjaehrung` beginnt an
  diesem Tag); das Fristende rechnet `verfolgungsverjaehrt` wie `VStG.Verjaehrung`: Der Aufrufer gibt den Kalender mit (`some kalender`: Verschiebung nach § 33 Abs 2 AVG auf den nächsten Werktag, so rechnet der VwGH, siehe dort; `none`: nur als Vergleich, ohne Verschiebung).
  Die Strafbarkeitsverjährung nach § 31 Abs 3 VStG (Abs 7 Satz 3) steht in `VStG.Verjaehrung`.

## Befunde

* **Drei Stufen (`stufen_beispiele`):** Konsenslos errichtete Bauten am Gewässer (§§ 38, 40, 41): bis 3 630 Euro; benutzte Tagwässer oder Grundwasser ohne Bewilligung: bis 14 530 Euro mit bis zu vier Wochen Ersatzfreiheitsstrafe;
  mit erheblicher Schädigung des Wasserhaushalts oder erheblicher Verunreinigung: bis 36 340 Euro mit bis zu sechs Wochen.
* **Erheblichkeit macht nie milder (`erheblich_nie_milder`):** Für jeden Tatbestand ist der Höchstbetrag mit „erheblich“ mindestens so hoch wie ohne; bei § 38 und § 41 steigt er ab 3 630 Euro auf 36 340 Euro (`erheblich_hebt_bei_38_und_41`), bei der Entwässerung (§ 40) kennt Abs 3
  keinen eigenen Fall (`entwaesserung_ohne_stufe_3`).
* **Verjährung läuft nicht, solange die Anlage steht (`konsenslos_nie_verjaehrt_vor_beseitigung`):** Bei einer Anlage ohne Bewilligung beginnt die Jahresfrist erst mit der Beseitigung; ohne Beseitigung ist die Verfolgung nie wegen
  Verfolgungsverjährung unzulässig (Abs 7 Satz 2).

## Nicht modelliert

* Alle anderen Tatbestände des § 137 (Abs 1 Z 1 bis 15 und 17 bis 25, Abs 2 Z 3, 4, 6, 7, Abs 3 Z 1 bis 4, 6 bis 8, 10, 12, Abs 4 Umgehung), die Strafbarkeit des Wasserberechtigten und seines Betriebsleiters (Abs 5), der Vorrang
  gerichtlicher Strafbarkeit (Abs 6), die Verwendung der Geldstrafen (Abs 8), Auftrag zur Herstellung des gesetzmäßigen Zustands (§ 138), Ersatzvornahme und Strafbemessung (VStG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WRG.Strafen

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.VStG.Verjaehrung

/-- Ein Strafrahmen nach § 137 WRG: der Höchstbetrag der Geldstrafe in Cent und die Ersatzfreiheitsstrafe in Wochen, soweit sie im Absatz genannt ist. -/
structure Strafrahmen where
  /-- Höchstbetrag der Geldstrafe in Cent. -/
  hoechstCent : Nat
  /-- Ersatzfreiheitsstrafe bis zu so vielen Wochen; `none`: im Absatz nicht genannt. -/
  ersatzfreiheitWochen : Option Nat
  deriving DecidableEq, Repr

/-- § 137 Abs 1 WRG: Geldstrafe bis zu 3 630 € (363 000 Cent); der Absatz nennt keine Ersatzfreiheitsstrafe. -/
def abs1 : Strafrahmen := ⟨363000, none⟩

/-- § 137 Abs 2 WRG: Geldstrafe bis zu 14 530 € (1 453 000 Cent), Ersatzfreiheitsstrafe bis zu vier Wochen. -/
def abs2 : Strafrahmen := ⟨1453000, some 4⟩

/-- § 137 Abs 3 WRG: Geldstrafe bis zu 36 340 € (3 634 000 Cent), Ersatzfreiheitsstrafe bis zu sechs Wochen. -/
def abs3 : Strafrahmen := ⟨3634000, some 6⟩

/-- Die Tatbestände (Auswahl) des § 137, die ohne Bewilligung begangen werden. -/
inductive Tatbestand where
  /-- Nach § 38 bewilligungspflichtige besondere bauliche Herstellungen (Abs 1 Z 16; Abs 3 Z 5 bei erheblichen Wasserverheerungen). -/
  | ohneBewilligungParagraph38
  /-- Nach § 40 bewilligungspflichtige Entwässerungsanlage (Abs 1 Z 16). -/
  | ohneBewilligungParagraph40
  /-- Nach § 41 Abs 1 oder 2 bewilligungspflichtige Schutz- oder Regulierungswasserbauten (Abs 1 Z 16; Abs 3 Z 5 bei erheblichen Wasserverheerungen). -/
  | ohneBewilligungParagraph41
  /-- Benutzung von Tagwässern oder Errichtung der Anlagen ohne Bewilligung nach § 9 Abs 1 oder 2 (Abs 2 Z 1; Abs 3 Z 9 bei erheblicher Schädigung des Wasserhaushalts). -/
  | ohneBewilligungTagwasser
  /-- Erschließung oder Benutzung von Grundwasser, Eingriff in den Grundwasserhaushalt oder artesischer Brunnen ohne Bewilligung nach § 10 Abs 2 oder 3 (Abs 2 Z 2; Abs 3 Z 9). -/
  | ohneBewilligungGrundwasser
  /-- Einwirkung auf Gewässer ohne Bewilligung nach § 32 (Abs 2 Z 5; Abs 3 Z 11 bei erheblicher Verunreinigung). -/
  | einwirkungOhneBewilligung
  /-- Anzeigepflichtige Maßnahme ohne Anzeige drei Monate vorher (Abs 2 Z 8). -/
  | anzeigepflichtigeMassnahmeOhneAnzeige
  deriving DecidableEq, Repr

/-- § 137 Abs 1 bis 3 WRG: Der Strafrahmen für den Tatbestand. `erheblich` meint die Folge, die den Abs 3 auslöst: erhebliche Wasserverheerungen (§ 38, § 41), erhebliche Schädigung des Wasserhaushalts (§ 9, § 10)
    oder erhebliche Verunreinigung (§ 32). Für § 40 und die Anzeige kennt Abs 3 keinen eigenen Fall. -/
def strafrahmen (t : Tatbestand) (erheblich : Bool) : Strafrahmen :=
  match t with
  | .ohneBewilligungParagraph38 => if erheblich then abs3 else abs1
  | .ohneBewilligungParagraph40 => abs1
  | .ohneBewilligungParagraph41 => if erheblich then abs3 else abs1
  | .ohneBewilligungTagwasser => if erheblich then abs3 else abs2
  | .ohneBewilligungGrundwasser => if erheblich then abs3 else abs2
  | .einwirkungOhneBewilligung => if erheblich then abs3 else abs2
  | .anzeigepflichtigeMassnahmeOhneAnzeige => abs2

/-- § 137 Abs 7 Satz 1 und 2 WRG: Beginn der Verjährungsfrist. Bei einer Anlage ohne Bewilligung beginnt sie nach Beseitigung des konsenslosen Zustands (`none`: noch nicht beseitigt, die Frist
    läuft noch nicht); sonst mit dem Ende der Tat (§ 31 Abs 1 VStG). -/
def verjaehrungsbeginn (tatende : Datum) (konsenslosAnlage : Bool) (beseitigung : Option Datum) : Option Datum :=
  if konsenslosAnlage then beseitigung else some tatende

/-- § 137 Abs 7 WRG mit § 31 Abs 1 VStG: Ist die Verfolgung wegen Verfolgungsverjährung unzulässig? Sie ist es, wenn die Jahresfrist abgelaufen ist (letzter Tag vor `heute`) und binnen der Frist keine Verfolgungshandlung
    vorgenommen wurde. Beginnt die Frist (noch) nicht, ist die Verfolgung nicht verjährt. `kalender = some k`: Das Fristende wird nach § 33 Abs 2 AVG auf den nächsten Werktag verschoben (so rechnet der VwGH, siehe
    `VStG.Verjaehrung.verfolgungsfristEnde`); `none`: ohne Verschiebung (nur Vergleichswert, das Ende ist nie später als mit Verschiebung). -/
def verfolgungsverjaehrt (kalender : Option Kalender) (tatende : Datum) (konsenslosAnlage : Bool) (beseitigung : Option Datum) (handlungen : List Tag) (heute : Tag) : Bool :=
  match verjaehrungsbeginn tatende konsenslosAnlage beseitigung with
  | none => false
  | some beginn =>
      let t : Tat := { abgeschlossen := beginn }
      !verfolgungszeitig kalender t handlungen && decide (verfolgungsfristEnde kalender t < heute)

/-- Die Erheblichkeit macht den Strafrahmen nie milder: Für jeden Tatbestand ist der Höchstbetrag mit „erheblich“ mindestens so hoch wie ohne (§ 137 Abs 3 gegen Abs 1 und 2; Zahlenvergleich der Rahmen, ausgewiesen). -/
theorem erheblich_nie_milder (t : Tatbestand) : (strafrahmen t false).hoechstCent ≤ (strafrahmen t true).hoechstCent := by
  cases t <;> decide

/-- Bei § 38 und § 41 hebt die Erheblichkeit den Höchstbetrag von 3 630 € auf 36 340 € (§ 137 Abs 1 Z 16 gegen Abs 3 Z 5). -/
theorem erheblich_hebt_bei_38_und_41 :
    strafrahmen .ohneBewilligungParagraph38 false = abs1 ∧ strafrahmen .ohneBewilligungParagraph38 true = abs3 ∧
    strafrahmen .ohneBewilligungParagraph41 false = abs1 ∧ strafrahmen .ohneBewilligungParagraph41 true = abs3 := by decide

/-- Bei der Entwässerung (§ 40) und bei der Anzeige hat die Erheblichkeit keine Wirkung: Abs 3 nennt diese Fälle nicht (Definitionssatz, ausgewiesen: entfaltet `strafrahmen`). -/
theorem entwaesserung_ohne_stufe_3 :
    strafrahmen .ohneBewilligungParagraph40 true = abs1 ∧ strafrahmen .anzeigepflichtigeMassnahmeOhneAnzeige true = abs2 := by decide

/-- Die drei Stufen und ihre Beträge: 3 630 €, 14 530 € und 36 340 € (je 100 Cent), Ersatzfreiheitsstrafe 4 und 6 Wochen; die Stufe 1 hat keine genannte. Alle drei Rahmen kommen vor. -/
theorem stufen_beispiele :
    (strafrahmen .ohneBewilligungParagraph40 false).hoechstCent = 3630 * 100 ∧ (strafrahmen .ohneBewilligungGrundwasser false).hoechstCent = 14530 * 100 ∧
    (strafrahmen .einwirkungOhneBewilligung true).hoechstCent = 36340 * 100 ∧ (strafrahmen .ohneBewilligungTagwasser false).ersatzfreiheitWochen = some 4 ∧
    (strafrahmen .ohneBewilligungTagwasser true).ersatzfreiheitWochen = some 6 ∧ (strafrahmen .ohneBewilligungParagraph40 false).ersatzfreiheitWochen = none := by decide

/-- Wer eine Wasserbenutzung ohne Bewilligung betreibt, riskiert mehr als bei einem Bau nach § 38, § 40 oder § 41 ohne Bewilligung, solange der Bau keine erhebliche Wirkung hat (14 530 € gegen 3 630 €, § 137 Abs 2 gegen Abs 1; Zahlenvergleich, ausgewiesen). -/
theorem benutzung_strenger_als_bau :
    (strafrahmen .ohneBewilligungParagraph38 false).hoechstCent < (strafrahmen .ohneBewilligungTagwasser false).hoechstCent ∧
    (strafrahmen .ohneBewilligungParagraph40 false).hoechstCent < (strafrahmen .ohneBewilligungGrundwasser false).hoechstCent := by decide

/-- Bei einer konsenslosen Anlage, die nicht beseitigt ist, ist die Verfolgung nie verjährt, wann auch immer `heute` ist (§ 137 Abs 7 Satz 2: Verjährung beginnt erst nach Beseitigung; Definitionssatz, ausgewiesen:
    entfaltet `verfolgungsverjaehrt` und `verjaehrungsbeginn`). -/
theorem konsenslos_nie_verjaehrt_vor_beseitigung (k : Option Kalender) (tatende : Datum) (handlungen : List Tag) (heute : Tag) :
    verfolgungsverjaehrt k tatende true none handlungen heute = false := by
  simp [verfolgungsverjaehrt, verjaehrungsbeginn]

/-- Beispiele (ohne Verschiebung, `kalender = none`): Bau ohne Bewilligung 2024 abgeschlossen (15. 6. 2024), nicht beseitigt, keine Verfolgungshandlung: am 1. 12. 2026 nicht verjährt (Beginn fehlt); Anlage am 1. 3. 2026
    beseitigt, keine Handlung, am 1. 12. 2026 noch nicht verjährt, am 10. 3. 2027 verjährt; mit einer Verfolgungshandlung am 1. 9. 2026 am 10. 3. 2027 nicht verjährt; eine andere Tat (Tatende 15. 6. 2024, keine Anlage)
    ist am 1. 12. 2026 verjährt. Beide Ausgänge kommen vor. -/
theorem verjaehrung_beispiele :
    verfolgungsverjaehrt none ⟨2024, 6, 15⟩ true none [] (tagNr 2026 12 1) = false ∧
    verfolgungsverjaehrt none ⟨2024, 6, 15⟩ true (some ⟨2026, 3, 1⟩) [] (tagNr 2026 12 1) = false ∧
    verfolgungsverjaehrt none ⟨2024, 6, 15⟩ true (some ⟨2026, 3, 1⟩) [] (tagNr 2027 3 10) = true ∧
    verfolgungsverjaehrt none ⟨2024, 6, 15⟩ true (some ⟨2026, 3, 1⟩) [tagNr 2026 9 1] (tagNr 2027 3 10) = false ∧
    verfolgungsverjaehrt none ⟨2024, 6, 15⟩ false none [] (tagNr 2026 12 1) = true := by decide

/-- Das Fristende am Wochenende (Review AP 139): Die Tat endet am Freitag, 4. 12. 2026; die Jahresfrist endet rechnerisch am Samstag, 4. 12. 2027, mit der Verschiebung nach § 33 Abs 2 AVG am Montag, 6. 12. 2027
    (so der VwGH, siehe `VStG.Verjaehrung.fristende_samstag`). Ohne Verschiebung wäre die Verfolgung am Montag schon verjährt, mit Verschiebung ist sie es erst am Dienstag, 7. 12. 2027. Beide Rechnungen kommen vor. -/
theorem verjaehrung_wochenende :
    verfolgungsverjaehrt none ⟨2026, 12, 4⟩ false none [] (tagNr 2027 12 6) = true ∧
    verfolgungsverjaehrt (some {}) ⟨2026, 12, 4⟩ false none [] (tagNr 2027 12 6) = false ∧
    verfolgungsverjaehrt (some {}) ⟨2026, 12, 4⟩ false none [] (tagNr 2027 12 7) = true := by decide

end AustrianLawLean.WRG.Strafen
