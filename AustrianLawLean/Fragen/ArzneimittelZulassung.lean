import AustrianLawLean.AMG.Zulassungspflicht
import AustrianLawLean.AMG.Generika
import AustrianLawLean.AMG.Registrierung
import AustrianLawLean.AMG.Pflanzlich

/-!
# Fragen: Welches Mittel ist ein Arzneimittel, und was darf man ohne Zulassung?
-/

namespace AustrianLawLean.Fragen.ArzneimittelZulassung

open AustrianLawLean.AMG AustrianLawLean.Grundlagen.Wertung

/-! ## Nahrungsergänzungsmittel und Kräuter -/

/-- **Frage:** Ich verkaufe in Österreich ein Kräuterpräparat als Nahrungsergänzung und schreibe dazu, dass es gegen Harnwegsinfekte hilft. Ist das ein Arzneimittel? **Antwort:** Ja, wenn es damit als Mittel gegen Krankheiten bestimmt ist und weder ein Lebensmittel im Sinn des EU-Rechts ist noch unter eine andere Ausnahme fällt. Dann gilt nur das Arzneimittelgesetz. Dass Sie es Nahrungsergänzung nennen, schützt nach dem Verwaltungsgerichtshof nicht. Sind Sie unsicher, können Sie vor dem Verkauf beim Bundesamt für Sicherheit im Gesundheitswesen feststellen lassen, ob es ein Arzneimittel ist (§ 1 Abs 3b AMG). -/
theorem amg_frage_nahrungsergaenzung :
    Begriff.arzneimittel ⟨2027, 1, 1⟩ { Begriff.muster with stoffOderZubereitung := .ja, bestimmtAlsHeilmittel := .ja } Begriff.keineAusnahme = .ja ∧
    Begriff.anwendbaresRecht .ja true = .nurAmg := by
  decide

/-- **Frage:** Darf ich in Österreich ein pflanzliches Heilmittel ohne Registrierung verkaufen, weil es seit Generationen verwendet wird? **Antwort:** Nein, eine traditionelle pflanzliche Arzneispezialität dürfen Sie nur abgeben, wenn sie beim Bundesamt für Sicherheit im Gesundheitswesen registriert ist. Für die Registrierung braucht es eine Verwendung seit mindestens 30 Jahren, davon 15 Jahre im EWR (bei weniger Jahren im EWR wird ein europäischer Ausschuss beteiligt, § 13 Abs 5 AMG). Anders ist es, wenn das Mittel als Arzneispezialität nach § 7 AMG zugelassen ist oder gar kein Arzneimittel ist, etwa ein Lebensmittel. -/
theorem amg_frage_kraeuter_ohne_registrierung :
    Pflanzlich.abgabeErlaubt false = .nein ∧ Pflanzlich.tradition 30 15 .ja .ja = .belegt ∧ Pflanzlich.tradition 29 15 .ja .ja = .nichtBelegt := by
  decide

/-! ## Homöopathie -/

/-- **Frage:** Ich mache in Österreich homöopathische Tropfen ohne Angabe eines Anwendungsgebiets. Brauche ich eine Zulassung? **Antwort:** Nein, wenn das Mittel zum Einnehmen oder äußerlich bestimmt und genug verdünnt ist und nicht unter die Ausnahmen fällt. Abgeben dürfen Sie es aber nur, wenn es registriert ist (§ 11 AMG). Anmelden kann es nur, wer zur Herstellung oder zum Großhandel damit gewerblich berechtigt ist, eine öffentliche Apotheke betreibt oder als Unternehmen im übrigen EWR dazu berechtigt ist (§ 9 Abs 1 AMG). -/
theorem amg_frage_homoeopathie :
    Registrierung.befreitVonZulassung Registrierung.muster = .ja ∧ Registrierung.abgabeErlaubt Registrierung.muster false = .nein ∧ Registrierung.abgabeErlaubt Registrierung.muster true = .ja := by
  decide

/-! ## Ohne Zulassung -/

/-- **Frage:** Meine Ärztin bescheinigt, dass ich dringend ein in Österreich nicht zugelassenes Medikament brauche. Darf es abgegeben werden? **Antwort:** Ja, wenn sie in Österreich zur selbständigen Berufsausübung berechtigt ist und bescheinigt, dass es zur Abwehr einer Lebensbedrohung oder schweren Schädigung nötig ist und ein zugelassenes, verfügbares Mittel voraussichtlich nicht hilft. Die Ausnahme erspart nur die Zulassung. Andere Verbote, etwa für unsichere oder abgelaufene Ware, gelten weiter, und für die Einfuhr aus dem Ausland gilt das Arzneiwareneinfuhrgesetz 2010. -/
theorem amg_frage_bescheinigung :
    Zulassungspflicht.abgabe ⟨2027, 1, 1⟩ Zulassungspflicht.ohneGrund
      { Zulassungspflicht.keinFall with bescheinigung := ⟨true, true, true⟩ } Zulassungspflicht.keinProgramm Zulassungspflicht.keinSonderfall = .ausnahmeP8 ∧
    Anforderungen.verbotenNachP4Abs3 ⟨2027, 2, 1⟩ ⟨.nein, ⟨2027, 1, 31⟩, .nein, true⟩ Anforderungen.keinEinsatz = .ja := by
  decide

/-- **Frage:** Darf eine Apotheke in Österreich ein abgelaufenes Medikament abgeben, wenn die Ärztin bescheinigt, dass ich es dringend brauche? **Antwort:** Nein, nach dem Verfalldatum darf es nicht in Verkehr gebracht werden. Die Bescheinigung ersetzt nur die Zulassung. Eine Ausnahme für Abgelaufenes gibt es nur für das Bundesheer. -/
theorem amg_frage_abgelaufen :
    Anforderungen.verbotenNachP4Abs3 ⟨2027, 2, 1⟩ ⟨.nein, ⟨2027, 1, 31⟩, .nein, true⟩ Anforderungen.keinEinsatz = .ja ∧
    Anforderungen.verbotenNachP4Abs3 ⟨2027, 2, 1⟩ ⟨.nein, ⟨2027, 1, 31⟩, .nein, true⟩ ⟨true, .ja, .ja⟩ = .nein := by
  decide

/-! ## Generika -/

/-- **Frage:** Ich will in Österreich ein Generikum verkaufen. Das Original wurde im EWR erstmals am 15. März 2017 zugelassen. Darf ich schon am 15. März 2027 verkaufen? **Antwort:** Nein, die zehn Jahre laufen erst mit Ablauf des 15. März 2027 ab, ab dem 16. März 2027 steht diese Frist nicht mehr entgegen. Das setzt voraus, dass das Original nach dem 30. Oktober 2005 beantragt wurde und kein neues Anwendungsgebiet die Frist auf elf Jahre verlängert. Eine Zustimmung des Inhabers ändert an dieser Frist nichts. Sie brauchen außerdem eine eigene Zulassung für das Generikum, und ein Patent kann dem Verkauf weiter entgegenstehen. -/
theorem amg_frage_generikum_zehn_jahre :
    Generika.schutzfristAbgelaufen ⟨2010, 1, 1⟩ ⟨2017, 3, 15⟩ ⟨2027, 3, 15⟩ Generika.ohneNeuesGebiet = .nein ∧
    Generika.schutzfristAbgelaufen ⟨2010, 1, 1⟩ ⟨2017, 3, 15⟩ ⟨2027, 3, 16⟩ Generika.ohneNeuesGebiet = .ja := by
  decide

end AustrianLawLean.Fragen.ArzneimittelZulassung
