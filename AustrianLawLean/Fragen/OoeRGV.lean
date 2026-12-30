import AustrianLawLean.OoeRGV.Reisegebuehr
import AustrianLawLean.Grundlagen.Datum

/-!
# Fragen: Reisegebühren der Landesbediensteten in Oberösterreich

Beispielfragen an das Modul `OoeRGV.Reisegebuehr` (Oö. Landes-Reisegebührenvorschrift, Gesetzesnummer 10000426). Die Antworten
gelten im Modell in der Fassung im Abruf (§ 37 ab 1. September 2002); die Beträge sind die des § 10 Abs 1 für 2026 (Eingaben,
Verordnungen nach § 45 sind nicht geprüft). Beträge in Cent.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoeRGV

open AustrianLawLean.OoeRGV AustrianLawLean.Grundlagen

/-- **Frage:** Ich bin Beamter des Landes Oberösterreich und war 26 Stunden auf einer Dienstreise. Bekomme ich eine volle Tagesgebühr?
    **Antwort:** Ja, nach der Lesart im Modell: Für die ersten 24 Stunden gebührt die volle Tagesgebühr; die restlichen zwei Stunden
    bleiben unberücksichtigt, weil sie nicht mehr als drei Stunden sind. Für Gebührenstufe 2 sind das 30 Euro (§ 14 Abs 1 und § 10 Abs 1
    Oö. LRGV). Zählt man nach Kalendertagen und beginnt die Reise am Vormittag, kann es mehr sein; das ist offen. -/
theorem frage_26_stunden :
    tagesgebuehr (gesetzSatzTagesgebuehr .zwei) (26 * 60) false false false = some 3000 := by
  decide

/-- **Frage:** Meine Dienstreise in Oberösterreich dauerte drei Stunden und eine Minute. Gibt es eine Tagesgebühr?
    **Antwort:** Ja, über drei Stunden hinaus zählt jede angefangene Stunde mit einem Zwölftel. Vier angefangene Stunden ergeben vier
    Zwölftel: 10 Euro in Gebührenstufe 2 und 6,40 Euro in Gebührenstufe 1 (§ 14 Abs 1 Oö. LRGV). Die Gebühr ist bei einer Dauer bis zu
    drei Stunden genau null. -/
theorem frage_drei_stunden_eine_minute :
    tagesgebuehr (gesetzSatzTagesgebuehr .zwei) 181 false false false = some 1000 ∧
    tagesgebuehr (gesetzSatzTagesgebuehr .eins) 181 false false false = some 640 ∧
    tagesgebuehr (gesetzSatzTagesgebuehr .zwei) 180 false false false = some 0 := by
  decide

/-- **Frage:** Ich bin 31 Tage in Oberösterreich einer anderen Dienststelle zugeteilt. Bekomme ich am 31. Tag weiter die volle
    Zuteilungsgebühr?
    **Antwort:** Nein. Ab dem 31. Tag der Dienstzuteilung gebührt die Hälfte der Tagesgebühr und der Nächtigungsgebühr (§ 19 Abs 2 Z 2
    Oö. LRGV). Für Gebührenstufe 2 sind das 23,50 Euro am Tag, bei voller Gebühr 47 Euro am Tag. -/
theorem frage_zuteilung_tag_31 :
    zuteilungsProzent 31 = some 50 ∧
    zuteilungsBetragCent (gesetzSatzTagesgebuehr .zwei) gesetzSatzNaechtigung 50 = some 2350 ∧
    zuteilungsBetragCent (gesetzSatzTagesgebuehr .zwei) gesetzSatzNaechtigung 100 = some 4700 := by
  decide

/-- **Frage:** Meine Dienstreise in Oberösterreich endete im Juli 2027. Muss ich die Reiserechnung bis Ende Jänner 2028 einreichen?
    **Antwort:** Ja, bis zum Ende des sechsten Kalendermonats nach dem Monat der Beendigung, also bis Ende Jänner 2028 (§ 37 Abs 1 Oö. LRGV).
    Eine Einreichung im Februar 2028 ist verspätet, wenn der letzte Tag des Jänners ein Werktag ist (Montag bis Freitag ohne Feiertag).
    Fällt er auf einen Samstag, Sonntag oder Feiertag, sagt das Gesetz nichts; das ist offen. Eine Nachsicht (§ 37 Abs 5) ist nur
    zulässig; bis die Behörde entschieden hat, ist das offen. -/
theorem frage_frist_reiserechnung :
    fristergebnis ⟨2027, 7, 15⟩ ⟨2028, 1, 20⟩ true = .rechtzeitig ∧
    fristergebnis ⟨2027, 7, 15⟩ ⟨2028, 2, 10⟩ true = .verspaetet ∧
    fristergebnis ⟨2027, 7, 15⟩ ⟨2028, 2, 10⟩ false = .offen := by
  decide

end AustrianLawLean.Fragen.OoeRGV
