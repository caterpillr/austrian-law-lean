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
**Antwort:** Nein, das abgebrochene Studium selbst zählt nicht. Schulzeit und frühere Jobs können aber zählen. Ohne
anrechenbare Zeiten haben Sie 30 Werktage Urlaub im Jahr. Mit vier Jahren Schule und einem Jahr in einem früheren Job wären es
zum Beispiel 36. -/
theorem frage_studium_ohne_abschluss :
    ausmass (dienstzeitMonate 240 {}) = 30 ∧
    ausmass (dienstzeitMonate 240 { schule := 48, anderesArbeitsverhaeltnis := [12] }) = 36 := by
  decide

open UrlG.Antritt2 in
/-- **Frage:** Darf Ihre Chefin allein bestimmen, wann Sie Urlaub nehmen?
**Antwort:** Nein, den Zeitpunkt vereinbaren Sie beide. Auch Sie können ihn nicht allein festlegen. Nur in besonderen Fällen
gibt es eigene Wege, etwa über den Betriebsrat. -/
theorem frage_urlaub_einseitig :
    zeitpunktBindet .einseitigArbeitgeber = false ∧ zeitpunktBindet .einseitigArbeitnehmer = false ∧
    zeitpunktBindet .vereinbart = true := by
  decide

open UrlG.Pflegeurlaub16 in
/-- **Frage:** Ihr achtjähriges Kind ist krank und lebt nicht bei Ihnen. Die erste Woche Pflegefreistellung in diesem Jahr ist
verbraucht. Bekommen Sie eine zweite?
**Antwort:** Ja, wenn die Pflege notwendig ist und Sie für diese Zeit keine andere Bezahlung dafür bekommen. Dass das Kind
nicht bei Ihnen lebt, schadet nicht. Mit genau zwölf Jahren ist es offen. Ab dreizehn gibt es die zweite Woche nicht. -/
theorem frage_zweite_woche_getrennt :
    zweiteWoche true true false true true false 8 = .ja ∧ zweiteWoche true true false true true false 12 = .offen ∧
    zweiteWoche true true false true true false 13 = .nein ∧ zweiteWoche true true false true true true 8 = .nein := by
  decide

open UrlG.Antritt2 in
/-- **Frage:** Sie arbeiten nach der Karenz in Teilzeit und werden gekündigt. Rechnet man den offenen Urlaub mit Ihrer früheren,
längeren Arbeitszeit ab?
**Antwort:** Nicht unbedingt. Es kommt darauf an, ob es eine Elternteilzeit nach dem Mutterschutz- oder dem
Väter-Karenzgesetz ist. Dann zählt für das laufende Urlaubsjahr die Arbeitszeit, die in diesem Jahr überwiegend galt. Kündigen
Sie selbst, zählt nach dem Gesetz die aktuelle Arbeitszeit. Ob das Unionsrecht für früher erworbenen Urlaub mehr verlangt, ist
offen. -/
theorem frage_teilzeit_nach_karenz :
    arbeitszeitFuerErsatz true .kuendigungArbeitgeber 20 40 = 40 ∧
    arbeitszeitFuerErsatz false .kuendigungArbeitgeber 20 40 = 20 ∧
    arbeitszeitFuerErsatz true .kuendigungArbeitnehmer 20 40 = 20 := by
  decide

open EFZG.GeltungWiederholung1 in
/-- **Frage:** Sie sind Angestellte. Gilt für Sie bei Krankheit das Entgeltfortzahlungsgesetz?
**Antwort:** Nein, wer unter das Angestelltengesetz fällt, ist davon ausgenommen. Für Sie gelten die Regeln des
Angestelltengesetzes. Arbeiter in einem privaten Betrieb fallen unter das Entgeltfortzahlungsgesetz, wenn keine andere
Ausnahme zutrifft. -/
theorem frage_angestellte_efzg :
    gilt true .angestelltengesetz .privat false = .nicht ∧ gilt true .keines .privat false = .ganz := by
  decide

end AustrianLawLean.Fragen.UrlaubImAlltag
