import AustrianLawLean.KtnChancG.Einkommen
import AustrianLawLean.KtnChancG.Kuerzung
import AustrianLawLean.KtnChancG.Ersatz
import AustrianLawLean.KtnChancG.Pflichten

/-!
# Fragen: eigenes Vermögen, Kürzung, Kostenersatz und Pflichten nach dem Kärntner Chancengleichheitsgesetz

Beispielfragen an die Module `KtnChancG.Einkommen`, `Kuerzung`, `Ersatz` und `Pflichten`. Die Antworten gelten im Modell
(Fassung am 29. Dezember 2026; Beträge in Cent, der Richtsatz von 1 300 Euro ist ein Beispielbetrag). Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.ChancengleichheitKaernten

open AustrianLawLean.Grundlagen
open AustrianLawLean.KtnChancG

/-- **Frage:** Sie wohnen in Kärnten in einer Einrichtung für Menschen mit Behinderung nach § 13 und haben Ersparnisse von
100 000 Euro. Müssen Sie diese für die Leistung aufbrauchen?
    **Antwort:** Nein. Das Vermögen von Personen in stationären oder teilstationären Einrichtungen nach § 13 Abs 1 oder § 13a zählt
    nicht zum verwertbaren Vermögen (§ 6 Abs 8a K-ChG). -/
theorem frage_kchg_vermoegen_einrichtung :
    Einkommen.anrechenbareErsparnisse ⟨2027, 1, 1⟩ 130000 10000000 true false = some 0 := by decide

/-- **Frage:** Sie leben in Kärnten allein, beziehen Hilfe zum Lebensunterhalt und haben Ersparnisse bis zum Zwanzigfachen des
monatlichen Ausgleichszulagen-Richtsatzes. Werden sie angerechnet?
    **Antwort:** Nein. Ersparnisse bis 2 000 % des Netto-Richtsatzes für Alleinstehende bleiben frei (§ 6 Abs 8 lit b K-ChG). -/
theorem frage_kchg_ersparnisse :
    Einkommen.anrechenbareErsparnisse ⟨2027, 1, 1⟩ 130000 2600000 false false = some 0 := by decide

/-- **Frage:** Sie waren nicht zum zumutbaren Arbeitseinsatz bereit, wurden aber nie schriftlich ermahnt. Darf Kärnten Ihre
Hilfe zum Lebensunterhalt deswegen nach § 6a kürzen?
    **Antwort:** Nein. Vor dieser Kürzung muss eine schriftliche Ermahnung stehen (§ 6a Abs 3 K-ChG). -/
theorem frage_kchg_kuerzung_ermahnung :
    Kuerzung.kuerzungMoeglich ⟨2027, 1, 1⟩ (.arbeitsunwillig .ja) false = some .nein := by decide

/-- **Frage:** Sie haben die Hilfe zum Lebensunterhalt in Kärnten bezogen und erarbeiten sich später Vermögen aus eigener Arbeit.
Müssen Sie die Leistung deshalb zurückzahlen?
    **Antwort:** Nein. Vermögen aus eigener Erwerbstätigkeit löst keine Ersatzpflicht aus (§ 19 Abs 1 lit b K-ChG). -/
theorem frage_kchg_eigenes_vermoegen :
    Ersatz.ersatzBezieher ⟨2027, 1, 1⟩ .dauerleistung (.vermoegenErlangt true ⟨2027, 6, 30⟩ ⟨2028, 1, 1⟩) 500000 900000 =
      some 0 := by decide

/-- **Frage:** Ihr erwachsenes Kind mit Behinderung bezieht in Kärnten eine Leistung. Müssen Sie als Elternteil die Kosten dafür aus
der Unterhaltspflicht ersetzen?
    **Antwort:** Nein, soweit es Leistungen betrifft, die das Kind nach seiner Volljährigkeit bezogen hat (§ 19 Abs 3a lit d Z 2
    K-ChG). Andere Ansprüche, etwa aus einer Schenkung, bleiben möglich. -/
theorem frage_kchg_eltern_volljaehrig :
    Ersatz.unterhaltsErsatz ⟨.elternteil true, .nein, .nein, false, false, .ja⟩ = .nein := by decide

/-- **Frage:** Sie haben in Kärnten eine Änderung Ihres Einkommens aus Nachlässigkeit nicht gemeldet. Ist das auch dann strafbar,
wenn Sie nichts verheimlichen wollten?
    **Antwort:** Ja. Wer der Anzeigepflicht nicht oder nicht rechtzeitig nachkommt, begeht eine Verwaltungsübertretung; die Frist
    ist vier Wochen, Geldstrafe bis 800 Euro (§ 29 Abs 1 und § 50 Abs 1 lit b und Abs 3 K-ChG), sofern die Tat nicht gerichtlich
    strafbar ist. Ohne jedes Verschulden sind Sie nicht strafbar (§ 5 VStG). -/
theorem frage_kchg_anzeige_strafe :
    Pflichten.uebertretung ⟨2027, 1, 1⟩ .anzeige .ja .nein = some .ja ∧
      (Pflichten.rahmen .anzeige).geldMax = 80000 := by decide

/-- **Frage:** Sie sind zwei Wochen lang nicht zu Hause. Müssen Sie das in Kärnten melden?
    **Antwort:** Nein, nicht wegen der Abwesenheit allein: erst eine längere als zwei Wochen ist anzuzeigen. Ein Aufenthalt im
    Krankenhaus oder in einer Kuranstalt ist dagegen immer anzuzeigen (§ 29 Abs 1 K-ChG). -/
theorem frage_kchg_abwesenheit :
    Pflichten.anzeigepflichtig (.abwesenheit 14) = false ∧ Pflichten.anzeigepflichtig .anstaltsaufenthalt = true := by decide

end AustrianLawLean.Fragen.ChancengleichheitKaernten
