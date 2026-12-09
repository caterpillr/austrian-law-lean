import AustrianLawLean.AWG.Betrieb
import AustrianLawLean.AWG.Strafen
import AustrianLawLean.UVPG.Abfallanlagen
import AustrianLawLean.UVPG.Verfahren
import AustrianLawLean.ALSAG.Beitrag
import AustrianLawLean.VStG.Strafverfahren

/-!
# Fall: Eine Baurestmassen-Aufbereitungsanlage zwischen UVP, Abfallbeauftragtem und Altlastenbeitrag

**Fiktiver Fall.** Alle Personen, Unternehmen und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall. Die Fristen sind nach den Regeln der Module gerechnet (siehe die Dateiköpfe von `UVPG.Verfahren` und `AWG.Betrieb`;
das Fristende ist dort jeweils kalendermäßig mit Klemmregel am Monatsende gezählt, eine Lesart).

## Sachverhalt

Die erfundene Waldquell Recycling GmbH (Geschäftsführerin Mara, Betriebsleiter Jonas) plant eine Anlage zur Aufbereitung von Baurestmassen mit einer Kapazität von 180 000 t/a, ohne ausschließliche stoffliche Verwertung oder mechanische Sortierung.
In räumlichem Zusammenhang besteht eine genehmigte gleichartige Anlage eines anderen Betreibers mit 60 000 t/a. Außerhalb von Schutzgebieten. Die GmbH beschäftigt in der Anlage 150 Arbeitnehmer; Abfälle fallen an. Fragen:

1. Erreicht die Anlage allein den Schwellenwert des Anhangs 1 Z 2 lit e UVP-G? Und was gilt wegen der Anlage des anderen Betreibers?
2. Was gälte, wenn die geplante Anlage nur 40 000 t/a hätte (andere Anlage unverändert 60 000 t/a)? Und wenn die GmbH die UVP selbst beantragt?
3. Die GmbH beantragt am Dienstag, 31. August 2027, die Genehmigung im UVP-Verfahren (Spalte 2: vereinfachtes Verfahren). Bis wann ist spätestens zu entscheiden, und bis wann bei wesentlichen Kenntnissen aus anderen Verfahren im zeitlich engen Zusammenhang?
4. Die GmbH beantragt vorab am Montag, 11. Jänner 2027, die Feststellung nach § 3 Abs 7 UVP-G. Bis wann hat die Behörde mit Bescheid zu entscheiden?
5. Der Betrieb beginnt am Montag, 15. März 2027. Besteht die Pflicht zu einem Abfallwirtschaftskonzept und zu einem Abfallbeauftragten, bis wann muss das Konzept vorliegen, und bis wann ist es spätestens fortzuschreiben?
6. Die GmbH bestellt keinen Abfallbeauftragten. In welchem Rahmen bewegt sich die Strafe, und sind 3 000 Euro zulässig? 3 500 Euro?
7. Bei der Aufbereitung bleiben 8 000 kg Reststoffe übrig, die 2027 auf einer Reststoffdeponie abgelagert werden: Wie hoch ist der Altlastenbeitrag?

## Was der Fall zeigt

* **Schwellenwert und Kumulierung (Fragen 1 und 2):** Die Anlage erreicht mit 180 000 t/a den Schwellenwert von 200 000 t/a (Spalte 2) nicht (`kein_tatbestand_allein`); zusammen mit den 60 000 t/a der anderen Anlage sind es 240 000 t/a und das
  geplante Vorhaben hat mehr als 25 % des Schwellenwerts: Einzelfallprüfung (`kumulierung_einzelfall`). Mit nur 40 000 t/a wären es weniger als 25 % (50 000 t/a sind die Grenze): keine Einzelfallprüfung (`kumulierung_unter_viertel`); beantragt die GmbH die UVP,
  entfällt die Einzelfallprüfung und es ist eine UVP (im vereinfachten Verfahren) durchzuführen.
* **Entscheidungsfristen (Frage 3):** Spalte 2: sechs Monate ab Antrag, das ist (kalendermäßig mit Klemmregel) der 29. Februar 2028; mit wesentlichen Kenntnissen aus anderen Verfahren drei Monate, das ist der 30. November 2027 (`entscheidungsfristen`).
* **Feststellung (Frage 4):** Sechs Wochen sind 42 Tage; ab Antrag am 11. Jänner 2027 ist das (Lesart: Antragseingang) der 22. Februar 2027 (`feststellung_frist`).
* **Abfallwirtschaftskonzept und Beauftragter (Frage 5):** Bei mehr als 20 Arbeitnehmern und anfallenden Abfällen ist ein Konzept zu erstellen, bei mehr als 100 Arbeitnehmern ist ein Abfallbeauftragter zu bestellen; das Konzept liegt zwölf Monate nach Betriebsbeginn vor, also bis 15. März 2028,
  und ist spätestens sieben Jahre danach fortzuschreiben, bis 15. März 2035 (`konzept_und_beauftragter`).
* **Strafe (Frage 6):** Der Verstoß gegen § 11 Abs 1 AWG fällt unter § 79 Abs 3 Z 3 AWG: Geldstrafe bis 3 400 Euro, ohne Mindeststrafe; 3 000 Euro liegen im Rahmen, 3 500 Euro nicht (`strafe_beauftragter`). Die Strafe bemisst die Behörde im Rahmen nach § 19 VStG (Ermessen).
* **Altlastenbeitrag (Frage 7):** 8 000 kg sind 8 angefangene Tonnen; der Satz für Reststoffdeponien beträgt 2027 23,70 Euro je Tonne (Cent 2 370), also 189,60 Euro (`altlastenbeitrag`).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: UVP-G 2000 § 3 (`NOR40270611`), § 7 (`NOR40251321`), Anhang 1 (`NOR40251356`); AWG 2002 §§ 10, 11 (`NOR40126483`, `NOR40239307`), § 79 (`NOR40253087`);
ALSAG § 6 (siehe `ALSAG.Beitrag`); VStG § 19 und `VStG.Strafverfahren.imStrafrahmen`.

## Nicht modelliert

* Die Einzelfallprüfung selbst (erhebliche Auswirkungen), das Verfahren im Übrigen, die Beschwerde, die Kumulierungsrelevanz der anderen Anlage im Einzelnen (hier als gegeben angenommen, siehe VwGH Ra 2024/07/0212, Rechtssatz L02, in `UVPG.Abfallanlagen`),
  die Frage, ob die Zeitpunkte des Konzepts bei einem späteren Wachstum auf mehr als 20 Arbeitnehmer neu zu rechnen sind, die Verantwortlichkeit der Geschäftsführerin nach § 9 VStG, die Beitragsschuldnerschaft im ALSAG.
* Rechtsprechung zur Praxis: Ein gefestigter Rechtssatz mit Zahlen, der als Praxisfall taugt, wurde nicht gefunden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Abfall

open AustrianLawLean.Grundlagen

/-- Die geplante Anlage: Aufbereitung von Baurestmassen, 180 000 t/a, nicht ausschließlich stofflich oder mechanisch sortierend. -/
def anlage : UVPG.Abfallanlagen.Anlage := .baurestmassenAufbereitung 180000 false

/-- Frage 1, erster Teil: Allein erreicht die Anlage keinen Tatbestand des Anhangs 1 (Schwellenwert 200 000 t/a nicht erreicht); mit 200 000 t/a wäre es eine UVP im vereinfachten Verfahren. -/
theorem kein_tatbestand_allein :
    UVPG.Abfallanlagen.pflicht anlage .keines = .keinTatbestand ∧
    UVPG.Abfallanlagen.pflicht (.baurestmassenAufbereitung 200000 false) .keines = .uvpVereinfacht := by
  decide

/-- Frage 1, zweiter Teil: Mit 60 000 t/a der anderen Anlage ergeben 240 000 t/a die Schwelle von 200 000 t/a; das geplante Vorhaben hat mehr als 25 % (180 000 ≥ 50 000): Einzelfallprüfung. -/
theorem kumulierung_einzelfall :
    UVPG.Abfallanlagen.kumulierung 180000 200000 60000 false = .einzelfallpruefung := by
  decide

/-- Frage 2: Mit 40 000 t/a unter 25 % der Schwelle (die Grenze liegt bei 50 000 t/a): keine Einzelfallprüfung; mit genau 50 000 t/a Einzelfallprüfung; beantragt die GmbH die UVP, entfällt die Einzelfallprüfung. -/
theorem kumulierung_unter_viertel :
    UVPG.Abfallanlagen.kumulierung 40000 200000 160000 false = .unterViertel ∧
    UVPG.Abfallanlagen.kumulierung 50000 200000 150000 false = .einzelfallpruefung ∧
    UVPG.Abfallanlagen.kumulierung 180000 200000 60000 true = .uvpAufAntrag := by
  decide

/-- Frage 3: Antrag am 31. 8. 2027, Spalte 2: sechs Monate (29. 2. 2028, Schaltjahr), mit Verkürzung drei Monate (30. 11. 2027). -/
theorem entscheidungsfristen :
    UVPG.Verfahren.entscheidungsfrist .zweiOderDrei false ⟨2027, 8, 31⟩ = ⟨2028, 2, 29⟩ ∧
    UVPG.Verfahren.entscheidungsfrist .zweiOderDrei true ⟨2027, 8, 31⟩ = ⟨2027, 11, 30⟩ := by
  decide +kernel

/-- Frage 4: Sechs Wochen ab dem Antrag am 11. 1. 2027: 22. 2. 2027. -/
theorem feststellung_frist : UVPG.Verfahren.feststellungFrist ⟨2027, 1, 11⟩ = ⟨2027, 2, 22⟩ := by
  decide +kernel

/-- Frage 5: 150 Arbeitnehmer: Konzept und Beauftragter; Konzept bis 15. 3. 2028, Fortschreibung bis 15. 3. 2035. -/
theorem konzept_und_beauftragter :
    AWG.Betrieb.awkPflicht 150 true = true ∧ AWG.Betrieb.beauftragterPflicht 150 = true ∧
    AWG.Betrieb.konzeptSpaetestens ⟨2027, 3, 15⟩ = ⟨2028, 3, 15⟩ ∧
    AWG.Betrieb.fortschreibungSpaetestens ⟨2028, 3, 15⟩ = ⟨2035, 3, 15⟩ := by
  decide +kernel

/-- Frage 6: § 79 Abs 3 Z 3 AWG: Rahmen 0 bis 340 000 Cent; 3 000 Euro (300 000 Cent) zulässig, 3 500 Euro (350 000 Cent) nicht; dasselbe im Euro-Rahmen des VStG. -/
theorem strafe_beauftragter :
    AWG.Strafen.beurteile .beauftragterFehlt false false = .rahmenCent 0 340000 ∧
    AWG.Strafen.zulaessig .beauftragterFehlt false 300000 = true ∧ AWG.Strafen.zulaessig .beauftragterFehlt false 350000 = false ∧
    VStG.Strafverfahren.imStrafrahmen 0 3400 3000 = true ∧ VStG.Strafverfahren.imStrafrahmen 0 3400 3500 = false := by
  decide

/-- Frage 7: 8 000 kg sind 8 angefangene Tonnen; 2027 sind es 2 370 Cent je Tonne für die Reststoffdeponie: 18 960 Cent (189,60 Euro). -/
theorem altlastenbeitrag :
    ALSAG.Beitrag.beitrag 2027 (.imInland (.ablagernDeponie .reststoff)) 8000 = some 18960 := by
  decide

end AustrianLawLean.Faelle.Abfall
