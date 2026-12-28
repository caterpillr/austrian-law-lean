import AustrianLawLean.FSG.DiagrammFuehrerscheinZurueck
import AustrianLawLean.FSG.EntziehungAusland30
import AustrianLawLean.FSG.Fahrpruefung10
import AustrianLawLean.AVG.Erlassung
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.FSG.Entziehungsdauer26

/-!
# Fragen: Führerschein entzogen

Beispielfragen an die Module zu den §§ 24 bis 30 FSG. Die Antworten gelten im Modell. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FuehrerscheinEntzug

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG

/-- **Frage:** Ihr Führerschein wurde in Österreich für vier Monate entzogen, die Zeit ist um, die Behörde hat ihn noch: Dürfen Sie schon fahren?
    **Antwort:** Nein. Vor der Ausfolgung ist das Lenken unzulässig. Die Behörde folgt ihn nur auf Ihren Antrag aus. Gegen einen Mandatsbescheid gibt es die Vorstellung binnen zwei Wochen, sonst die Beschwerde binnen vier Wochen. -/
theorem frage_vier_monate :
    EntziehungEnde27.verbotVorAusfolgung true false = true ∧
    EntziehungEnde27.ausfolgung ⟨2026, 12, 1⟩ ⟨true, .nein, false, true, true, false⟩ = .antragNoetig ∧
    EntziehungEnde27.ausfolgung ⟨2026, 12, 1⟩ ⟨true, .nein, true, true, true, false⟩ = .auszufolgen ∧
    AustrianLawLean.VwGVG.Beschwerde.beschwerdefristWochen .bescheid = 4 ∧
    AustrianLawLean.AVG.Erlassung.vorstellungsfristEnde AustrianLawLean.AVG.Fristen.kalender2026 (AustrianLawLean.AVG.Fristen.tagNr 2026 12 7)
      = AustrianLawLean.AVG.Fristen.tagNr 2026 12 21 := by
  decide +kernel

/-- **Frage:** Sie fahren zum ersten Mal mit 0,9 Promille und sind nicht in der Probezeit: Müssen Sie zur Nachschulung?
    **Antwort:** Nein, in Österreich ist dann ein Verkehrscoaching anzuordnen. Fahren Sie innerhalb von fünf Jahren wieder mit 0,8 Promille oder mehr oder unter Suchtgift, kommt stattdessen die Nachschulung. In der Probezeit wird bei einer Entziehung eine Nachschulung angeordnet. Stellt sich eine Alkoholabhängigkeit heraus, wird zunächst davon abgesehen, nachholen müssen Sie es vor der Ausfolgung. -/
theorem frage_null_neun :
    Massnahmen24.coachingPflicht ⟨.stvo1b, ⟨2026, 9, 1⟩, false, false, []⟩ = .ja ∧
    Massnahmen24.nachschulungPflicht ⟨.stvo1b, ⟨2026, 9, 1⟩, false, false, []⟩ = .nein ∧
    Massnahmen24.nachschulungPflicht ⟨.stvo1b, ⟨2026, 9, 1⟩, false, false, [⟨.stvo1b, ⟨2024, 1, 1⟩⟩]⟩ = .ja ∧
    Massnahmen24.nachschulungPflicht ⟨.stvo1b, ⟨2026, 9, 1⟩, true, true, []⟩ = .ja ∧
    Massnahmen24.abzusehen ⟨2026, 9, 1⟩ .ja = .ja ∧ Massnahmen24.vorRueckgabeErfuellt true false = false := by
  decide +kernel

/-- **Frage:** Ihr B-Führerschein ist entzogen: Dürfen Sie inzwischen Moped oder Mopedauto fahren?
    **Antwort:** Nicht unbedingt. Ein Mopedauto ist verboten, außer der Entzug beruht nur auf einer versäumten Stufe der Mehrphasenausbildung. Beim Moped ist in Österreich der Regelfall, dass es mit entzogen ist. Die Behörde darf es nur bei besonderen Gründen ausnehmen. Steht im Bescheid nichts davon, fahren Sie nicht. -/
theorem frage_moped :
    Massnahmen24.mopedauto ⟨2026, 12, 1⟩ [.B] .sonst = .verboten ∧ Massnahmen24.mopedauto ⟨2026, 12, 1⟩ [.B] .fehlendeStufe = .nichtNachDieserRegel ∧
    Massnahmen24.mopedAbsehenZulaessig ⟨2026, 12, 1⟩ .ja false = .ja ∧ Massnahmen24.mopedAbsehenZulaessig ⟨2026, 12, 1⟩ .nein false = .nein := by
  decide

/-- **Frage:** Ihr Führerschein war 20 Monate entzogen: Müssen Sie neu beginnen?
    **Antwort:** Ja, die Lenkberechtigung ist nach dem Ablauf erloschen und muss neu erteilt werden. Bei genau 18 Monaten wäre der Führerschein noch auszufolgen. Die Theorieprüfung entfällt beim Antrag für dieselbe Klasse grundsätzlich. Die praktische Prüfung bleibt. -/
theorem frage_zwanzig_monate :
    EntziehungEnde27.ausfolgung ⟨2026, 12, 1⟩ ⟨true, EntziehungEnde27.dauerUeber18 ⟨20, 0⟩ false, true, true, true, false⟩ = .erloschen ∧
    EntziehungEnde27.ausfolgung ⟨2026, 12, 1⟩ ⟨true, EntziehungEnde27.dauerUeber18 ⟨18, 0⟩ false, true, true, true, false⟩ = .auszufolgen ∧
    Fahrpruefung10.theorieAbsehen true false ⟨2026, 12, 1⟩ ⟨2026, 12, 2⟩ true .nein = .ja := by
  decide +kernel

/-- **Frage:** Sie haben die angeordnete Nachschulung nicht gemacht: Endet der Entzug trotzdem?
    **Antwort:** Nein. Die Entziehungsdauer endet nicht, bevor Sie die Anordnung befolgt haben. Die Verlängerung tritt von selbst ein. Ob sie auch zum Erlöschen führt, wenn sie die 18 Monate überschreitet, ist offen. -/
theorem frage_nachschulung_versaeumt :
    Massnahmen24.laeuftNoch true ⟨2026, 3, 1⟩ none ⟨2026, 12, 1⟩ = true ∧ EntziehungEnde27.dauerUeber18 ⟨6, 0⟩ true = .offen := by
  decide

/-- **Frage:** Sie leben in Wien, haben einen deutschen Führerschein, und er wird Ihnen hier entzogen: Dürfen Sie damit in Österreich weiterfahren?
    **Antwort:** Nein. Nach der Entziehungsdauer stellen Sie in Österreich einen Antrag auf einen österreichischen. War die Dauer länger als 18 Monate, braucht es zusätzlich eine praktische Fahrprüfung. -/
theorem frage_deutscher :
    EntziehungAusland30.massnahme ⟨2026, 12, 1⟩ .ja .ja = .entziehung ∧
    EntziehungAusland30.neuerFuehrerschein ⟨2026, 12, 1⟩ true .nein = .antragOesterreichisch ∧
    EntziehungAusland30.neuerFuehrerschein ⟨2026, 12, 1⟩ true .ja = .mitPraktischerPruefung := by
  decide

/-- **Frage:** Sie haben in Österreich zum ersten Mal den Alkotest verweigert, können aber mit einem Befund beweisen, dass Sie
    nüchtern waren: Ist der Führerschein weg?
    **Antwort:** Nein, nach dem Verwaltungsgerichtshof darf dann nicht entzogen werden. Die Geldstrafe von 1.600 bis 5.900 Euro zahlen Sie
    trotzdem. Ohne Nachweis sind es mindestens sechs Monate Entzug. Nach einer Verweigerung oder 1,6 Promille in den letzten fünf
    Jahren hilft der Nachweis nicht, nach 1,2 Promille ist das offen. -/
theorem frage_verweigert_nuechtern :
    Entziehungsdauer26.entziehungBeiVerweigerung ⟨2027, 1, 1⟩ {} {} true = some .unzulaessigNachVwGH ∧
    Entziehungsdauer26.entziehungBeiVerweigerung ⟨2027, 1, 1⟩ {} {} false = some (.entziehung (.mindestens 6)) ∧
    Entziehungsdauer26.entziehungBeiVerweigerung ⟨2027, 1, 1⟩ { fruehereDelikteBinnenFuenfJahren := [.abs1] } {} true
      = some (.entziehung (.mindestens 12)) ∧
    Entziehungsdauer26.entziehungBeiVerweigerung ⟨2027, 1, 1⟩ { fruehereDelikteBinnenFuenfJahren := [.abs1a] } {} true
      = some (.offen (.mindestens 10)) ∧
    AustrianLawLean.StVO.Alkohol.strafeVerweigerung true = .geldstrafe ⟨1600, 5900⟩ := by
  decide

end AustrianLawLean.Fragen.FuehrerscheinEntzug
