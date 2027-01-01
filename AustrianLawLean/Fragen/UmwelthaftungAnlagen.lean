import AustrianLawLean.KrntSeveso.Pflichten
import AustrianLawLean.NOeUmgebungslaerm.Verordnung

/-!
# Fragen: Seveso-Betriebe in Kärnten und Lärmschutz an Straßen in Niederösterreich

Beispielfragen an die Module `KrntSeveso.Pflichten` (Kärntner Seveso-Betriebegesetz 2015) und `NOeUmgebungslaerm.Verordnung`
(NÖ Umgebungslärmschutzverordnung). Die Antworten gelten für die Rechtslage am 1. Jänner 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UmwelthaftungAnlagen

open AustrianLawLean.KrntSeveso.Pflichten
open AustrianLawLean.NOeUmgebungslaerm.Verordnung
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- **Frage:** Ihr Betrieb in Kärnten, der nicht unter die Gewerbeordnung, das Abfallwirtschaftsgesetz oder das Mineralrohstoffgesetz fällt,
ist am 1. März 2027 unter das Seveso-Gesetz gekommen; er ist weder neu noch bestehend. Müssen Sie die Mitteilung an die Behörde bis zum
1. März 2028 übermitteln?
    **Antwort:** Ja, bis zu diesem Tag ist die Frist gewahrt (§ 4 Abs 2 Z 2 K-SBG 2015: ein Jahr; § 1 Abs 4 nimmt die genannten Betriebe aus).
    Der 1. März 2028 ist ein Mittwoch; am 2. März 2028 ist die Frist versäumt. -/
theorem frage_kaernten_mitteilung :
    fristGewahrt (fristAm ⟨2027, 6, 1⟩ .mitteilung .sonstig ⟨2027, 3, 1⟩) ⟨2028, 3, 1⟩ = .ja ∧
    fristGewahrt (fristAm ⟨2027, 6, 1⟩ .mitteilung .sonstig ⟨2027, 3, 1⟩) ⟨2028, 3, 2⟩ = .nein := by
  decide +kernel

/-- **Frage:** Ihr Betrieb in Kärnten, der nicht unter die Gewerbeordnung, das Abfallwirtschaftsgesetz oder das
Mineralrohstoffgesetz fällt, ist ein Betrieb der oberen Klasse. Die letzte Vor-Ort-Inspektion war am 1. März 2027. Muss die nächste
bis zum 1. März 2028 stattfinden? Und was gilt, wenn sie erst am 2. März 2028 stattfindet?
    **Antwort:** Ja, bis zum 1. März 2028 (§ 12 Abs 4 Satz 2 K-SBG 2015: höchstens ein Jahr), wenn das Inspektionsprogramm nichts anderes
    festlegt und kein bedeutender Verstoß eine zusätzliche Inspektion binnen sechs Monaten verlangt (§ 12 Abs 5). Am 2. März 2028 ist der Abstand überschritten. -/
theorem frage_kaernten_inspektion_obere :
    inspektionsabstand .nein .obere ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧
    inspektionsabstand .nein .obere ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = .nein := by
  decide +kernel

/-- **Frage:** Ihr Betrieb in Kärnten, der nicht unter die Gewerbeordnung, das Abfallwirtschaftsgesetz oder das
Mineralrohstoffgesetz fällt, ist ein Betrieb der unteren Klasse. Die letzte Inspektion war am 1. März 2025, die nächste am 1. März 2027.
Ist das für die Inspektion nach dem Seveso-Gesetz zulässig, wenn das Inspektionsprogramm nichts anderes festlegt?
    **Antwort:** Ja. Für die untere Klasse gilt ein Abstand von höchstens drei Jahren (§ 12 Abs 4 Satz 2 K-SBG 2015). Bei einem
    Betrieb der oberen Klasse wäre derselbe Abstand zu groß: dort gilt ein Jahr. -/
theorem frage_kaernten_inspektion_untere :
    inspektionsabstand .nein .untere ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    inspektionsabstand .nein .obere ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩ = .nein := by
  decide +kernel

/-- **Frage:** Sie wohnen in Niederösterreich an einer Hauptverkehrsstraße. Eine Berechnung ergibt an Ihrer Fassade 61 dB (Lden); die Lärmkarte
gibt nur die Klasse an, nicht den genauen Wert (§ 5 Abs 3). Überschreitet das den Schwellenwert der Umgebungslärmschutzverordnung, wenn für die
Straße kein anderer Grenzwert gilt?
    **Antwort:** Ja. Der Schwellenwert für Lden ist 60 dB (§ 8 Abs 2 NÖ Umgebungslärmschutzverordnung). Gibt es einen anderen Grenzwert nach
    einer anderen Vorschrift, ist das offen. Bei genau 60 dB überschreitet der Lärm den Schwellenwert nicht. -/
theorem frage_noe_schwelle :
    ueberschreitetVerkehr .lden 610 .nein = .ja ∧
    ueberschreitetVerkehr .lden 610 .offen = .offen ∧
    ueberschreitetVerkehr .lden 600 .nein = .nein := by
  decide

/-- **Frage:** Sie wohnen in Niederösterreich. Die Fassade Ihres Schlafzimmers hat in vier Metern Höhe 55 dB (Lden), der Schwellenwert ist 60 dB,
und die lauteste Fassade des Hauses hat 75 dB. Gilt die Fassade als ruhig?
    **Antwort:** Ja, nach § 2 Z 7 der NÖ Umgebungslärmschutzverordnung: die Fassade liegt mindestens 5 dB unter dem Schwellenwert und mindestens
    20 dB unter der lautesten Fassade. Bei 55,1 dB ist sie nicht ruhig. -/
theorem frage_noe_ruhige_fassade :
    ruhigeFassade 600 550 750 = true ∧
    ruhigeFassade 600 551 750 = false := by
  decide

/-- **Frage:** Sie wohnen in Niederösterreich und fragen, ob um 05:59 Uhr die Nachtzeit für den Nachtlärmindex gilt.
    **Antwort:** Ja. Die Nacht dauert von 22:00 bis 06:00 Uhr (§ 3 Abs 2 NÖ Umgebungslärmschutzverordnung). Um 06:00 Uhr beginnt der Tag. -/
theorem frage_noe_tageszeit_nacht :
    zeitraum (5 * 60 + 59) = .nacht ∧ zeitraum (6 * 60) = .tag := by
  decide

end AustrianLawLean.Fragen.UmwelthaftungAnlagen
