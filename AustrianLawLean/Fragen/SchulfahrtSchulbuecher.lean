import AustrianLawLean.FLAG.Haerteausgleich
import AustrianLawLean.FLAG.Lehrlingsfahrten
import AustrianLawLean.FLAG.Schulbuecher
import AustrianLawLean.FLAG.Schuelerfreifahrt
import AustrianLawLean.FLAG.SchulfahrtKosten

/-!
# Fragen: Schülerfreifahrt, Fahrtgeld für Lehrlinge, Schulbücher, Hilfe in Not

Fragen zu §§ 30a bis 31h und 38a des Familienlastenausgleichsgesetzes 1967. Die Antworten gelten im Modell; Fassungen und Grenzen stehen in den Köpfen der verwendeten Module.
Zum Grundanspruch auf Schulfahrtbeihilfe siehe `Fragen.FamilienbeihilfeAnspruch`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchulfahrtSchulbuecher

open Grundlagen.Wertung.Wertung
open FLAG

/-- **Frage:** Ihre 19-jährige Tochter geht noch zur Schule, Sie bekommen aber keine Familienbeihilfe mehr. Fährt sie in Österreich weiter gratis zur Schule? **Antwort:** Nein. Ab 18 gibt es die Schülerfreifahrt nur, wenn für sie Familienbeihilfe bezogen wird. Vor dem 18. Geburtstag kommt es darauf bei Kindern mit österreichischer, EWR- oder Schweizer Staatsbürgerschaft nicht an. Alle anderen Kinder brauchen die Bestätigung des Finanzamts über die Beihilfe in jedem Alter. -/
theorem frage_freifahrt_ab_18 :
    let f := { Schuelerfreifahrt.muster with alterSchuljahrBeginn := 19 }
    Schuelerfreifahrt.voraussetzungen f ja = nein ∧ Schuelerfreifahrt.voraussetzungen { f with familienbeihilfe := true } ja = ja ∧ Schuelerfreifahrt.voraussetzungen Schuelerfreifahrt.muster ja = ja ∧
    Schuelerfreifahrt.voraussetzungen { Schuelerfreifahrt.muster with oesterreichEwrSchweiz := false } ja = nein := by
  decide

/-- **Frage:** Kostet die Schülerfreifahrt in Österreich etwas? **Antwort:** Ja, seit dem Schuljahr 2026/27 einen Eigenanteil von 29,60 Euro für das ganze Schuljahr. Ohne diese Zahlung bekommt Ihr Kind keinen Fahrausweis. Der Bund übernimmt den Rest nur auf Strecken, für die er einen Vertrag mit dem Verkehrsunternehmen hat. Karten, die auch in der Freizeit gelten, sind im FLAG nicht geregelt. -/
theorem frage_freifahrt_kosten :
    Schuelerfreifahrt.eigenanteilCent = 2960 ∧ Schuelerfreifahrt.voraussetzungen { Schuelerfreifahrt.muster with eigenanteilBezahlt := false } ja = nein ∧ Schuelerfreifahrt.voraussetzungen Schuelerfreifahrt.muster nein = nein := by
  decide

/-- **Frage:** Ihr minderjähriges Kind ist nach einem Schulwechsel mit dem alten Freifahrausweis weitergefahren, obwohl es ihn nicht mehr haben durfte. Müssen Sie zahlen? **Antwort:** Ja, damit müssen Sie rechnen. Ihr Kind muss den Fahrpreis ersetzen, den der Bund bezahlt hat, und Sie haften in Österreich dafür. Bis 100 Euro kann das Finanzamt darauf verzichten, es muss aber nicht. Wer den Ausweis vorsätzlich oder grob fahrlässig weiter benutzt, dem droht außerdem eine Geldstrafe bis 360 Euro. -/
theorem frage_freifahrt_ersatz :
    Schuelerfreifahrt.Anlass.weiterGefahren.ersatzpflicht = true ∧ Schuelerfreifahrt.erziehungsberechtigterHaftet .weiterGefahren true = true ∧ Schuelerfreifahrt.erziehungsberechtigterHaftet .weiterGefahren false = false ∧
    Schuelerfreifahrt.verzichtMoeglich 10000 = true ∧ Schuelerfreifahrt.verzichtMoeglich 10001 = false ∧
    Schuelerfreifahrt.strafbar (.freifahrt .weiterGefahren) .grobFahrlaessig nein = ja ∧ Schuelerfreifahrt.hoechststrafeEuro = 360 := by
  decide

/-- **Frage:** Ihr Sohn ist Lehrling und fährt an fünf Tagen pro Woche 14 km zum Betrieb. Eine Freifahrt oder einen Verbundausweis gibt es dort nicht. Bekommen Sie Geld für die Fahrten? **Antwort:** Ja, 36 Euro im Monat, wenn Sie für ihn Familienbeihilfe bekommen. In Österreich gibt es diese Fahrtenbeihilfe für höchstens neun Monate im Jahr, hier also bis zu 324 Euro. Bis 10 km Weg sind es 24 Euro im Monat. Fährt er seltener als dreimal pro Woche hin und zurück, gibt es nichts. -/
theorem frage_lehrling_fahrtgeld :
    let m := Lehrlingsfahrten.monatlichCent ⟨2027, 1, 11⟩
    m Lehrlingsfahrten.muster ⟨14000, false, false⟩ (.lehrbetrieb 5) = some 3600 ∧ m Lehrlingsfahrten.muster ⟨14000, false, true⟩ (.lehrbetrieb 5) = none ∧ Lehrlingsfahrten.monateHoechstens false * 3600 = 32400 ∧
    m Lehrlingsfahrten.muster ⟨10000, false, false⟩ (.lehrbetrieb 5) = some 2400 ∧ m Lehrlingsfahrten.muster ⟨14000, false, false⟩ (.lehrbetrieb 2) = some 0 ∧
    m { Lehrlingsfahrten.muster with familienbeihilfeOderAuslandsbeihilfe := false } ⟨14000, false, false⟩ (.lehrbetrieb 5) = some 0 := by
  decide

/-- **Frage:** Sie wollen die Fahrtenbeihilfe für einen Lehrling für das Jahr 2026. Können Sie sie im Jänner 2028 noch beantragen? **Antwort:** Nein. Der Antrag für 2026 ist in Österreich vom 1. Jänner bis zum 31. Dezember 2027 möglich, beim Finanzamt. Legen Sie eine Bestätigung des Lehrbetriebs bei, wo und wie lange der Lehrling ausgebildet wurde. -/
theorem frage_lehrling_antrag :
    let k := AVG.Fristen.kalender2026
    let t := AVG.Fristen.tagNr
    Lehrlingsfahrten.antragOrdentlich k 2026 (some (t 2028 1 10)) true = false ∧ Lehrlingsfahrten.antragOrdentlich k 2026 (some (t 2027 12 31)) true = true ∧ Lehrlingsfahrten.antragOrdentlich k 2026 (some (t 2026 12 31)) true = false ∧
    Lehrlingsfahrten.antragOrdentlich k 2026 (some (t 2027 1 1)) true = true ∧ Lehrlingsfahrten.antragOrdentlich k 2026 (some (t 2027 5 3)) false = false := by
  decide +kernel

/-- **Frage:** Sie haben die Schulfahrtbeihilfe für das Schuljahr 2025/26 noch nicht beantragt. Geht das im Februar 2027 noch? **Antwort:** Ja, bis 30. Juni 2027. In Österreich endet die Frist am 30. Juni des Jahres, das auf das Ende des Schuljahres folgt. Danach ist der Antrag zu spät. Sie brauchen dazu eine Bestätigung der Schule. -/
theorem frage_schulfahrt_antrag :
    let k := AVG.Fristen.kalender2026
    Schulfahrtbeihilfe.antragsfristEnde k 2026 = AVG.Fristen.tagNr 2027 6 30 ∧ AVG.Fristen.tagNr 2027 2 15 ≤ Schulfahrtbeihilfe.antragsfristEnde k 2026 ∧ SchulfahrtKosten.auszahlung true true .pauschbetrag false = some .einmal ∧
    SchulfahrtKosten.auszahlung true false .pauschbetrag false = none := by
  decide +kernel

/-- **Frage:** Ihr Kind hat ein Schulbuch verloren. Bekommt es gratis ein neues? **Antwort:** Nein. Für verlorene oder unbrauchbar gewordene Schulbücher gibt es in Österreich keinen Anspruch auf Ersatz. Das neue Buch zahlen Sie selbst. Fragen Sie in der Schule, ob es dort ein gebrauchtes Exemplar gibt. -/
theorem frage_schulbuch_verloren : 
    Schulbuecher.notwendig .geeignetErklaert true none = true ∧ Schulbuecher.notwendig .geeignetErklaert true (some .verloren) = false ∧ Schulbuecher.notwendig .geeignetErklaert true (some .unbrauchbar) = false := by decide

/-- **Frage:** Muss Ihr Kind die Schulbücher am Ende des Schuljahres zurückgeben? **Antwort:** Nein. Die Gratis-Schulbücher gehören in Österreich den Schülerinnen und Schülern. Sie können sie der Schule freiwillig für andere überlassen; sagen Sie das bis Ende des Kalenderjahres. Zurückgeben oder bezahlen müssen Sie nur Bücher, die Ihr Kind zu Unrecht bekommen hat. -/
theorem frage_schulbuch_rueckgabe :
    Schulbuecher.eigentum false = .schueler ∧ Schulbuecher.rueckgabe false true = .behalten ∧ Schulbuecher.rueckgabe true true = .zurueckgeben ∧ Schulbuecher.rueckgabe true false = .anschaffungswertErsetzen ∧ Schulbuecher.mitteilungBis 2027 = ⟨2027, 12, 31⟩ := by
  decide

/-- **Frage:** Ihr Kind spricht noch kaum Deutsch und wird deshalb als außerordentlicher Schüler geführt. Bekommt es die Schulbücher gratis? **Antwort:** Ja. Wer in Österreich nur wegen fehlender Kenntnis der Unterrichtssprache außerordentlich geführt wird, gilt hier als ordentlicher Schüler. Familienbeihilfe müssen Sie dafür nicht beziehen. Dasselbe gilt für Schulpflichtige, die zu Hause unterrichtet werden. -/
theorem frage_schulbuch_ausserordentlich :
    (Schulbuecher.Unterricht.schule .oeffentlich true true .wegenSprache).schulbuecherGratis = true ∧ (Schulbuecher.Unterricht.haeuslich true).schulbuecherGratis = true ∧
    (Schulbuecher.Unterricht.schule .oeffentlich true true .sonstAusserordentlich).schulbuecherGratis = false := by
  decide

/-- **Frage:** Ihr Partner ist plötzlich gestorben, und Sie können mit zwei Kindern die Miete nicht mehr zahlen. Haben Sie Anspruch auf Geld aus dem Familienhärteausgleich? **Antwort:** Nein, einen Anspruch gibt es nicht. Der Bund kann Familien in Österreich aber helfen, wenn ein besonderes Ereignis sie unverschuldet in Not gebracht hat und sie Familienbeihilfe bekommen. Ein Ansuchen lohnt sich also. Auch Schwangere können ansuchen. -/
theorem frage_haerteausgleich :
    Haerteausgleich.familie (.mitKind true) .oesterreich ja = offen ∧ Haerteausgleich.familie (.mitKind false) .oesterreich ja = nein ∧ Haerteausgleich.familie (.mitKind true) .oesterreich nein = nein ∧ Haerteausgleich.familie .schwanger .oesterreich ja = offen := by
  decide

end AustrianLawLean.Fragen.SchulfahrtSchulbuecher
