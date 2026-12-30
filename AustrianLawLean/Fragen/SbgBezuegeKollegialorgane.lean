import AustrianLawLean.SbgKoSEG.Sitzungsgeld
import AustrianLawLean.SbgBezGrenz.Beitragsgrenzen

/-!
# Fragen: Sitzungsgeld in Salzburger Kollegialorganen und Beitrag auf Ruhebezüge in Salzburg

Beispielfragen zum Kollegialorgane-Sitzungsentschädigungsgesetz (Salzburg, § 1 Abs 4 und § 2) und zu § 23a des Salzburger
Bezügegesetzes 1992 mit den Grenzwerten 2026. Die Antworten gelten für die genannten Zeitpunkte und die Fassungen, auf die die
Dateiköpfe verweisen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SbgBezuegeKollegialorgane

open AustrianLawLean

/-- **Frage:** Sie sind Mitglied eines sonstigen Kollegialorgans des Landes Salzburg, kein Vorsitzender und nicht nach § 1 Abs 4 ausgeschlossen,
und nehmen am 10. März 2026 an einer Sitzung teil. Die volle Tagesgebühr beträgt 300 Euro. Bekommen Sie 195 Euro Sitzungsgeld? (§ 2 Abs 2 lit c)
**Antwort:** Ja, wenn Sie nicht als Richter in das Organ bestellt sind und das Organ weder der Wohnbauförderungsbeirat noch ein Organ einer
landesgesetzlich eingerichteten Körperschaft, eines Fonds, einer Stiftung oder Anstalt ist (§§ 2 Abs 3, 5). Sie bekommen 65 % der vollen Tagesgebühr, das sind 195 Euro. Als
Vorsitzender bekämen Sie ein Drittel mehr, also 260 Euro. -/
theorem frage_beirat_salzburg :
    SbgKoSEG.sitzungsgeldCent ⟨2026, 3, 10⟩ 30000 .sonstiges .mitglied = some 19500
    ∧ SbgKoSEG.sitzungsgeldCent ⟨2026, 3, 10⟩ 30000 .sonstiges .vorsitz = some 26000 := by decide +kernel

/-- **Frage:** Sie sind in Salzburg Landesbediensteter, nicht mehr im Dienststand, beziehen keine Bezüge nach dem Salzburger Bezügegesetz oder
anderen bezügerechtlichen Regelungen des Landes oder Bundes und nehmen am
1. Juni 2025 eine Mitgliedschaft in einem Kollegialorgan des Landes wahr. Ist Ihr Anspruch auf Sitzungsgeld ausgeschlossen? (§ 1 Abs 4 Z 2)
**Antwort:** Nein. Seit 18. Februar 2025 sind nur Landesbedienstete im Dienststand ausgeschlossen, die das Mandat in dienstlicher
Funktion wahrnehmen. Das Gesetz versteht unter Dienststand nicht ausdrücklich das aktive Dienstverhältnis; so ist es hier gelesen. -/
theorem frage_ruhestand_salzburg :
    SbgKoSEG.ausgeschlossen ⟨2025, 6, 1⟩ ⟨false, true, false, false⟩ = some false := by decide +kernel

/-- **Frage:** Sie sind Richter in Salzburg, als solcher zum Mitglied eines Kollegialorgans des Landes bestellt, und sitzen dort. Bekommen Sie bei 300 Euro
Tagesgebühr 600 Euro Sitzungsgeld? (§ 2 Abs 3 Satz 2)
**Antwort:** Ja. Als Mitglied aus dem richterlichen Stand bekommen Sie 200 % der vollen Tagesgebühr, ohne Erhöhung. Wären Sie nicht als Richter bestellt, bekämen Sie nur den Satz Ihres Organs, bei einem sonstigen Kollegialorgan
195 Euro. -/
theorem frage_richter_salzburg :
    SbgKoSEG.sitzungsgeldCent ⟨2026, 3, 10⟩ 30000 .sonstiges .richterMitglied = some 60000
    ∧ SbgKoSEG.sitzungsgeldCent ⟨2026, 3, 10⟩ 30000 .sonstiges .mitglied = some 19500 := by decide +kernel

/-- **Frage:** Sie erhalten einen Ruhebezug nach dem Salzburger Bezügegesetz 1992, dessen Bemessungsgrundlage im Jahr 2026 genau 6.365,25 Euro beträgt.
Wie hoch ist der Beitrag nach § 23a Abs 1 des Salzburger Bezügegesetzes 1992?
**Antwort:** Das ist offen. Die Verordnung für 2026 nennt den Betrag in keiner ihrer Stufen: die erste endet ‚unter‘ 6.365,25 Euro,
die zweite beginnt ‚ab‘ 6.365,26 Euro. -/
theorem frage_luecke_salzburg :
    SbgBezGrenz.beitragTausendstel .ganzerBetrag ⟨2026, 6, 1⟩ ⟨2000, 1, 1⟩ 636525 = none := by decide +kernel

/-- **Frage:** Ihr Ruhebezug nach dem Salzburger Bezügegesetz 1992 hat im Jahr 2026 eine Bemessungsgrundlage von 6.365,26 Euro, erstmalige Gebühr ab 1. 1. 1999. Wie hoch ist der Beitrag?
**Antwort:** Das ist offen, es sind rund 955 Euro oder rund 509 Euro. Gilt der Satz der zweiten Stufe (15 %) für den ganzen Betrag, sind es 954,79 Euro; der Wortlaut ‚in % der Bemessungsgrundlage‘ spricht dafür. Bekommt nur der Teil über der Grenze den höheren Satz, sind es 509,22 Euro. Die Verordnung sagt nicht, was gilt; fragen Sie bei der auszahlenden Stelle nach, wie sie rechnet. -/
theorem frage_sprung_salzburg :
    SbgBezGrenz.beitragTausendstel .ganzerBetrag ⟨2026, 6, 1⟩ ⟨2000, 1, 1⟩ 636526 = some 95478900
    ∧ SbgBezGrenz.beitragTausendstel .staffel ⟨2026, 6, 1⟩ ⟨2000, 1, 1⟩ 636526 = some 50922150 := by decide +kernel

end AustrianLawLean.Fragen.SbgBezuegeKollegialorgane
