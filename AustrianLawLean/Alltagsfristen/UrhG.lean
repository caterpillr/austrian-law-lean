import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.UrhG.SammlungenUndBetriebe
import AustrianLawLean.UrhG.Durchsetzung
import AustrianLawLean.UrhG.Auskunft
import AustrianLawLean.UrhG.Strafen
import AustrianLawLean.UrhG.Werknutzungsrechte

/-!
# Fristen aus dem Urheberrechtsgesetz für die Übersicht (§§ 27, 29, 56d, 87b, 90, 93 UrhG)

Die Zeilen der Fristen-Seite: Einwilligung in die Weitergabe eines Werknutzungsrechts (`UrhG.Werknutzungsrechte.einwilligungNachAufforderung`), Zurückweisung der Auflösung (`unbestreitbar`), Film im Beherbergungsbetrieb (`UrhG.SammlungenUndBetriebe.hotelfilmGreift`; eine Wartezeit, sie rückt nicht auf einen Werktag, am
zweiten Jahrestag ist es offen), Klage auf Geld wegen einer Urheberrechtsverletzung (`UrhG.Durchsetzung.klageNach90Rechtzeitig`), Auskunft beim Folgerecht nach der Weiterveräußerung
(`UrhG.Auskunft.folgerechtAuskunftRechtzeitig`), Ansprüche gegen die Verwertungsgesellschaft (`UrhG.Durchsetzung.klageGegenVerwertungsgesellschaft`) und Beschwerde
gegen eine Beschlagnahme (`UrhG.Strafen.beschwerdeRechtzeitig`, Beginn mit der Zustellung samt Rechtsmittelbelehrung, § 88 Abs 1 StPO).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Film für Gäste, Geldklage, Folgerechtsauskunft, Verwertungsgesellschaft und Beschlagnahmebeschwerde (§§ 27, 29, 56d, 87b, 90, 93 UrhG) | `urhg_einwilligung_zwei_monate`, `urhg_aufloesung_zurueckweisen_14_tage`, `urhg_film_im_gasthof_ab_zwei_jahren`, `urhg_geldklage_drei_jahre`, `urhg_folgerechtsauskunft_drei_jahre`, `urhg_verwertungsgesellschaft_drei_jahre`, `urhg_beschlagnahme_14_tage`

namespace AustrianLawLean.Alltagsfristen.UrhG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Einwilligung in die Weitergabe eines Werknutzungsrechts versagen (§ 27 Abs 2 Satz 3). -/
  | urheberWeitergabeVersagen
  /-- Die Auflösungserklärung des Urhebers zurückweisen (§ 29 Abs 4). -/
  | aufloesungZurueckweisen
  /-- Film im Beherbergungsbetrieb (§ 56d Abs 1 Z 1). -/
  | filmImGasthof
  /-- Entgelt, Schadenersatz, Gewinn oder Rechnungslegung einklagen (§ 90 Abs 1). -/
  | urheberGeld
  /-- Auskunft beim Folgerecht verlangen (§ 87b Abs 4 Satz 2). -/
  | urheberFolgerechtAuskunft
  /-- Ansprüche gegen die Verwertungsgesellschaft (§ 90 Abs 2). -/
  | urheberVerwertungsgesellschaft
  /-- Beschwerde gegen einen Beschluss über die Beschlagnahme (§ 93 Abs 4). -/
  | urheberBeschlagnahme
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .urheberWeitergabeVersagen => .monate 2
  | .aufloesungZurueckweisen => .tage 14
  | .filmImGasthof => .jahre 2
  | .urheberGeld | .urheberFolgerechtAuskunft | .urheberVerwertungsgesellschaft => .jahre 3
  | .urheberBeschlagnahme => .tage 14

def beginn : Zeile → Beginn
  | .urheberWeitergabeVersagen => .anforderung
  | .aufloesungZurueckweisen => .zugangBeendigung
  | .filmImGasthof => .eintrittEreignis
  | .urheberGeld => .kenntnisSchaden
  | .urheberFolgerechtAuskunft => .vertragsabschluss
  | .urheberVerwertungsgesellschaft => .eintrittHaftungstatsachen
  | .urheberBeschlagnahme => .zustellung

def frei : Zeile → Frei
  | .urheberWeitergabeVersagen | .aufloesungZurueckweisen => .offen
  | .filmImGasthof => .keine
  | .urheberGeld | .urheberFolgerechtAuskunft | .urheberVerwertungsgesellschaft | .urheberBeschlagnahme => .ohneHeiligabend

/-- Zwei Monate nach Empfang der schriftlichen Aufforderung: Schweigen bis zum letzten Tag steht noch aus, am Tag danach gilt die Einwilligung als erteilt. -/
theorem urhg_einwilligung_zwei_monate :
    dauer .urheberWeitergabeVersagen = .monate 2 ∧
    AustrianLawLean.UrhG.Werknutzungsrechte.einwilligungNachAufforderung .ja .ja .ja ⟨2027, 3, 10⟩ none ⟨2027, 5, 10⟩ = .ausstehend ∧
    AustrianLawLean.UrhG.Werknutzungsrechte.einwilligungNachAufforderung .ja .ja .ja ⟨2027, 3, 10⟩ none ⟨2027, 5, 11⟩ = .gilt := by decide +kernel

/-- 14 Tage ab Empfang der Auflösungserklärung: am vierzehnten Tag noch bestreitbar, am fünfzehnten nicht mehr. -/
theorem urhg_aufloesung_zurueckweisen_14_tage :
    dauer .aufloesungZurueckweisen = .tage 14 ∧
    AustrianLawLean.UrhG.Werknutzungsrechte.unbestreitbar ⟨2027, 3, 1⟩ none ⟨2027, 3, 15⟩ = nein ∧
    AustrianLawLean.UrhG.Werknutzungsrechte.unbestreitbar ⟨2027, 3, 1⟩ none ⟨2027, 3, 16⟩ = ja := by decide +kernel

/-- Zwei Jahre nach der Erstaufführung: davor nicht, am Jahrestag offen, danach ja. -/
theorem urhg_film_im_gasthof_ab_zwei_jahren :
    dauer .filmImGasthof = .jahre 2 ∧
    AustrianLawLean.UrhG.SammlungenUndBetriebe.hotelfilmGreift ja ja ja ⟨2024, 5, 1⟩ ⟨2026, 4, 30⟩ = nein ∧
    AustrianLawLean.UrhG.SammlungenUndBetriebe.hotelfilmGreift ja ja ja ⟨2024, 5, 1⟩ ⟨2026, 5, 1⟩ = offen ∧
    AustrianLawLean.UrhG.SammlungenUndBetriebe.hotelfilmGreift ja ja ja ⟨2024, 5, 1⟩ ⟨2026, 5, 2⟩ = ja := by decide +kernel

/-- Drei Jahre ab Kenntnis: am Jahrestag noch rechtzeitig, am Tag danach nicht. Ein freier letzter Tag rückt, der 24. Dezember zählt. -/
theorem urhg_geldklage_drei_jahre :
    dauer .urheberGeld = .jahre 3 ∧
    AustrianLawLean.UrhG.Durchsetzung.klageNach90Rechtzeitig AustrianLawLean.UrhG.Durchsetzung.fotofall .entgelt .selbst false ⟨2029, 3, 5⟩ = .ja ∧
    AustrianLawLean.UrhG.Durchsetzung.klageNach90Rechtzeitig AustrianLawLean.UrhG.Durchsetzung.fotofall .entgelt .selbst false ⟨2029, 3, 6⟩ = .nein := by
  decide +kernel

/-- Drei Jahre ab der Weiterveräußerung: am Jahrestag noch rechtzeitig, am Tag danach nicht. -/
theorem urhg_folgerechtsauskunft_drei_jahre :
    dauer .urheberFolgerechtAuskunft = .jahre 3 ∧
    AustrianLawLean.UrhG.Auskunft.folgerechtAuskunftRechtzeitig ⟨2026, 3, 5⟩ ⟨2029, 3, 5⟩ = .ja ∧
    AustrianLawLean.UrhG.Auskunft.folgerechtAuskunftRechtzeitig ⟨2026, 3, 5⟩ ⟨2029, 3, 6⟩ = .nein := by decide +kernel

/-- Drei Jahre ab den Tatsachen, ohne Rücksicht auf die Kenntnis. -/
theorem urhg_verwertungsgesellschaft_drei_jahre :
    dauer .urheberVerwertungsgesellschaft = .jahre 3 ∧
    AustrianLawLean.UrhG.Durchsetzung.klageGegenVerwertungsgesellschaft ⟨2026, 3, 5⟩ ⟨2029, 3, 5⟩ false = .ja ∧
    AustrianLawLean.UrhG.Durchsetzung.klageGegenVerwertungsgesellschaft ⟨2026, 3, 5⟩ ⟨2029, 3, 6⟩ false = .nein := by decide +kernel

/-- 14 Tage ab Zustellung samt Belehrung: am vierzehnten Tag rechtzeitig, am fünfzehnten nicht; ein letzter Tag am 24. Dezember 2027 (Freitag) rückt nicht. -/
theorem urhg_beschlagnahme_14_tage :
    dauer .urheberBeschlagnahme = .tage 14 ∧
    AustrianLawLean.UrhG.Strafen.beschwerdeRechtzeitig true true ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    AustrianLawLean.UrhG.Strafen.beschwerdeRechtzeitig true true ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    AustrianLawLean.UrhG.Strafen.beschwerdeRechtzeitig true true ⟨2027, 12, 10⟩ ⟨2027, 12, 27⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.UrhG
