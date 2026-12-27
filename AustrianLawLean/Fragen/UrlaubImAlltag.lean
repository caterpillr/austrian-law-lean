import AustrianLawLean.UrlG.Anspruch
import AustrianLawLean.UrlG.Antritt2
import AustrianLawLean.UrlG.Pflegeurlaub16
import AustrianLawLean.EFZG.GeltungWiederholung1

/-!
# Fragen: Urlaub, Pflegefreistellung und Krankenstand im Alltag

Fünf Alltagsfragen an die Module zu UrlG und EFZG. Die Antworten gelten im Modell (siehe die Dateiköpfe). Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.UrlaubImAlltag

open UrlG.Anspruch in
/-- **Frage:** Sie sind seit 20 Jahren im Betrieb und haben davor studiert, aber ohne Abschluss. Zählt das Studium für die sechste
Urlaubswoche?
**Antwort:** Nein, ein Hochschulstudium zählt nur mit Abschluss (§ 3 Abs 2 Z 3 UrlG). Mit 20 Jahren bleiben es 30 Werktage.
Mit einem abgeschlossenen Studium von fünf Jahren wären es 25 Jahre und damit 36 Werktage. -/
theorem frage_studium_ohne_abschluss :
    ausmass (dienstzeitMonate 240 {}) = 30 ∧ ausmass (dienstzeitMonate 240 { hochschule := 60 }) = 36 := by
  decide

open UrlG.Antritt2 in
/-- **Frage:** Darf Ihre Chefin allein bestimmen, wann Sie Urlaub nehmen?
**Antwort:** Nein, den Zeitpunkt vereinbaren Sie beide (§ 4 Abs 1 UrlG). Auch Sie können ihn nicht allein festlegen; dafür gibt
es nur besondere Wege, etwa nach Verhandlungen mit dem Betriebsrat. -/
theorem frage_urlaub_einseitig :
    zeitpunktBindet .einseitigArbeitgeber = false ∧ zeitpunktBindet .einseitigArbeitnehmer = false ∧
    zeitpunktBindet .vereinbart = true := by
  decide

open UrlG.Pflegeurlaub16 in
/-- **Frage:** Ihr achtjähriges Kind ist krank und lebt nicht bei Ihnen. Die erste Woche Pflegefreistellung in diesem Jahr ist
verbraucht. Bekommen Sie eine zweite?
**Antwort:** Ja, auch ohne gemeinsamen Haushalt, wenn die Pflege notwendig ist und Sie für diese Zeit keine andere
Entgeltfortzahlung bekommen (§ 16 Abs 2 und 4 UrlG). Mit genau zwölf Jahren wäre es offen, ab dreizehn nein. -/
theorem frage_zweite_woche_getrennt :
    zweiteWoche true true false true false 8 = .ja ∧ zweiteWoche true true false true false 12 = .offen ∧
    zweiteWoche true true false true false 13 = .nein ∧ zweiteWoche true true false true true 8 = .nein := by
  decide

open UrlG.Antritt2 in
/-- **Frage:** Sie arbeiten nach der Karenz in Teilzeit und werden gekündigt. Rechnet man den offenen Urlaub mit Ihrer früheren,
längeren Arbeitszeit ab?
**Antwort:** Ja, wenn der Urlaubsanspruch aus einem Jahr stammt, in dem Sie überwiegend länger gearbeitet haben (§ 10 Abs 4 UrlG).
Kündigen Sie selbst, zählt die laufende Arbeitszeit. -/
theorem frage_teilzeit_nach_karenz :
    arbeitszeitFuerErsatz true .kuendigungArbeitgeber 20 40 = 40 ∧
    arbeitszeitFuerErsatz true .kuendigungArbeitnehmer 20 40 = 20 := by
  decide

open EFZG.GeltungWiederholung1 in
/-- **Frage:** Sie sind Angestellte. Gilt für Sie bei Krankheit das Entgeltfortzahlungsgesetz?
**Antwort:** Nein, wer unter das Angestelltengesetz fällt, ist ausgenommen (Art. 1 § 1 Abs 2 EFZG). Für Sie gelten die Regeln
des Angestelltengesetzes. Für Arbeiter in einem privaten Betrieb gilt das EFZG, wenn keine andere Ausnahme zutrifft. -/
theorem frage_angestellte_efzg :
    gilt true .angestelltengesetz .privat false = false ∧ gilt true .keines .privat false = true := by
  decide

end AustrianLawLean.Fragen.UrlaubImAlltag
