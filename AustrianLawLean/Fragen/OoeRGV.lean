import AustrianLawLean.OoeRGV.Reisegebuehr
import AustrianLawLean.Grundlagen.Datum

/-!
# Fragen: Reisegebühren der Landesbediensteten in Oberösterreich

Beispielfragen an das Modul `OoeRGV.Reisegebuehr` (Oö. Landes-Reisegebührenvorschrift, Gesetzesnummer 10000426). Die Antworten
gelten im Modell in der Fassung im Abruf (§ 37 ab 1. September 2002); die Beträge sind die des § 10 Abs 1 für 2026 (Eingaben,
die Beträge stehen auch in LGBl. Nr. 15/2025). Beträge in Cent.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoeRGV

open AustrianLawLean.OoeRGV AustrianLawLean.Grundlagen

/-- **Frage:** Sie sind Beamtin oder Beamter des Landes Oberösterreich und waren 26 Stunden auf einer Dienstreise. Bekommen Sie eine volle Tagesgebühr?
    **Antwort:** Ja. Für die ersten 24 Stunden gebührt die volle Tagesgebühr, die restlichen zwei Stunden bleiben unberücksichtigt,
    weil sie nicht mehr als drei Stunden sind. Maßgeblich ist die Gesamtdauer der Reise, nicht die Zahl der Kalendertage. Für
    Gebührenstufe 2 sind das 30 Euro, wenn keine Verpflegung unentgeltlich war (§§ 1 Abs 4, 10 Abs 1 und 14 Abs 1 und 2 Oö. LRGV). -/
theorem frage_26_stunden :
    tagesgebuehr (gesetzSatzTagesgebuehr .zwei) (26 * 60) false 0 0 = some 3000 := by
  decide

/-- **Frage:** Ihre Dienstreise in Oberösterreich dauerte drei Stunden und eine Minute. Gibt es eine Tagesgebühr?
    **Antwort:** Ja, über drei Stunden hinaus zählt jede angefangene Stunde mit einem Zwölftel. Vier angefangene Stunden ergeben vier
    Zwölftel: 10 Euro in Gebührenstufe 2 und 6,40 Euro in Gebührenstufe 1 (§ 14 Abs 1 Oö. LRGV). Die Gebühr ist bei einer Dauer bis zu
    drei Stunden genau null. -/
theorem frage_drei_stunden_eine_minute :
    tagesgebuehr (gesetzSatzTagesgebuehr .zwei) 181 false 0 0 = some 1000 ∧
    tagesgebuehr (gesetzSatzTagesgebuehr .eins) 181 false 0 0 = some 640 ∧
    tagesgebuehr (gesetzSatzTagesgebuehr .zwei) 180 false 0 0 = some 0 := by
  decide

/-- **Frage:** Sie sind 31 Tage in Oberösterreich einer anderen Dienststelle zugeteilt. Bekommen Sie am 31. Tag weiter die volle
    Zuteilungsgebühr?
    **Antwort:** Nein. Ab dem 31. Tag der Dienstzuteilung gebührt die Hälfte der Tagesgebühr und der Nächtigungsgebühr (§ 19 Abs 2 Z 2
    Oö. LRGV). Ohne unentgeltliche Verpflegung und Unterkunft sind das für Gebührenstufe 2 23,50 statt 47 Euro am Tag (§ 1 Abs 4
    Z 4). Liegt der Ort der Zuteilung Ihrem Wohnort näher als Ihr Dienstort, gebührt gar keine Zuteilungsgebühr (§ 19 Abs 6). -/
theorem frage_zuteilung_tag_31 :
    zuteilungsProzent 31 = some 50 ∧
    zuteilungsBetragCent (gesetzSatzTagesgebuehr .zwei) gesetzSatzNaechtigung 50 = some 2350 ∧
    zuteilungsBetragCent (gesetzSatzTagesgebuehr .zwei) gesetzSatzNaechtigung 100 = some 4700 := by
  decide

/-- **Frage:** Ihre Dienstreise in Oberösterreich endete im Juli 2027. Müssen Sie die Reiserechnung bis Ende Jänner 2028 einreichen?
    **Antwort:** Ja, bis zum Ende des sechsten Kalendermonats nach dem Monat der Beendigung, also bis Ende Jänner 2028 (§ 37 Abs 1 Oö. LRGV).
    Der 31. Jänner 2028 ist ein Montag; eine Einreichung ab dem 1. Februar ist verspätet. Nachsehen kann die Behörde das nur,
    wenn Sie glaubhaft machen, dass ein unvorhergesehenes oder unabwendbares Ereignis Sie ohne Ihr Verschulden gehindert hat
    (§ 37 Abs 5 Oö. LRGV). -/
theorem frage_frist_reiserechnung :
    fristergebnis ⟨2027, 7, 15⟩ ⟨2028, 1, 20⟩ ⟨2028, 1, 31⟩ = .rechtzeitig ∧
    fristergebnis ⟨2027, 7, 15⟩ ⟨2028, 2, 1⟩ ⟨2028, 1, 31⟩ = .verspaetet := by
  decide +kernel

end AustrianLawLean.Fragen.OoeRGV
