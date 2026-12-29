import AustrianLawLean.BgldKHG.Entschaedigung
import AustrianLawLean.BgldKHG.Strafen
import AustrianLawLean.VbgKHG.Entschaedigung
import AustrianLawLean.VbgKHG.Strafen
import AustrianLawLean.TirKKMG.Verguetung
import AustrianLawLean.TirKKMG.Strafen

/-!
# Fragen: Katastrophenhilfe der Länder

Beispielfragen zu den Katastrophenhilfegesetzen des Burgenlandes (`BgldKHG`), Vorarlbergs (`VbgKHG`) und Tirols (`TirKKMG`). Die Antworten gelten im Modell (siehe Dateikopf der
Module). Jede Frage nennt das Land. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Katastrophenhilfe

/-! ## Burgenland: Katastrophenhilfegesetz -/

open AustrianLawLean.BgldKHG.Entschaedigung in
/-- **Frage:** Im Burgenland stelle ich bei einem Hochwasser mein Auto dem Einsatzleiter zur Verfügung, ohne mein eigenes Haus zu schützen.
    Bekomme ich dafür eine Entschädigung?
    **Antwort:** Ja, dem Grunde nach eine angemessene Entschädigung (§ 25 Abs 2 und § 29 Abs 1 Burgenländisches Katastrophenhilfegesetz).
    Die Höhe berechnet das Modell nicht. Ersetzt wird der Schaden, nicht der entgangene Gewinn. Die Forderung ist bei sonstigem Verlust binnen drei Monaten ab Kenntnis schriftlich beim Land
    anzumelden (Abs 3). Ob andere vorrangig leisten müssen (Abs 1 letzter Satz), prüft das Modell nicht. -/
theorem frage_bgld_fahrzeug_entschaedigung :
    Anspruch.besteht ⟨.schaden, .nein, .keine⟩ = .ja := by decide

open AustrianLawLean.BgldKHG.Entschaedigung in
/-- **Frage:** Im Burgenland habe ich am 9. Februar 2027 vom Schaden erfahren und melde ihn am 10. Mai 2027 an. Ist das rechtzeitig?
    **Antwort:** Offen. Die Frist von drei Monaten ab Kenntnis (§ 29 Abs 3) endet am Sonntag, dem 9. Mai 2027. Ob das Gesetz den Montag, 10. Mai, als
    Ende gelten lässt, sagt es nicht. Am 9. Mai ist die Anmeldung rechtzeitig, am 11. Mai nicht mehr. -/
theorem frage_bgld_anmeldung_sonntag :
    anmeldungRechtzeitig ⟨2027, 2, 9⟩ ⟨2027, 5, 10⟩ = .offen := by decide +kernel

open AustrianLawLean.BgldKHG.Entschaedigung in
/-- **Frage:** Im Burgenland ist mein Betrieb durch den Einsatz einen Tag lang stillgestanden. Bekomme ich den entgangenen Gewinn ersetzt?
    **Antwort:** Nein. Entgangener Gewinn ist nach § 29 Abs 1 Satz 2 Burgenländisches Katastrophenhilfegesetz nicht zu ersetzen. -/
theorem frage_bgld_entgangener_gewinn :
    Anspruch.besteht ⟨.entgangenerGewinn, .nein, .keine⟩ = .nein := by decide

open AustrianLawLean.BgldKHG.Strafen in
/-- **Frage:** Ich veranlasse im Burgenland mutwillig einen Einsatz des Katastrophenhilfsdienstes, obwohl kein Grund besteht. Kann mir eine Geldstrafe drohen?
    **Antwort:** Ja, wenn die Tat keine gerichtlich strafbare Handlung ist (§ 35 Abs 1 Z 8): eine Geldstrafe bis zu 2.200 Euro, bei erschwerenden
    Umständen bis zu 7.300 Euro (§ 35 Abs 2 und 3 Burgenländisches Katastrophenhilfegesetz). Die Z 8 erfasst auch, wer
    einen Umstand herbeiführt, der den Einsatz zur Folge hat; welches Verschulden das verlangt (VStG § 5), prüft das Modell nicht. -/
theorem frage_bgld_mutwillig_strafe :
    (Verhalten.mk false false false false false false false false true false).verwaltungsuebertretung false = .ja ∧
      hoechstbetragCent false = 220000 ∧ hoechstbetragCent true = 730000 := by decide

/-! ## Vorarlberg: Katastrophenhilfegesetz -/

open AustrianLawLean.VbgKHG.Entschaedigung in
/-- **Frage:** In Vorarlberg habe ich bei einem Einsatz zehn Stunden und vierzig Minuten gearbeitet. Bekomme ich dafür einen Verdienstausfall ersetzt?
    **Antwort:** Nein. Nach § 25 Abs 1 Vorarlberger Katastrophenhilfegesetz zählen nur volle Stunden ab Beginn der elften Stunde. Vierzig Minuten
    nach den zehn Stunden sind keine volle Stunde. -/
theorem frage_vbg_zehn_stunden_vierzig :
    hoechstbetragCent 200000 640 = 0 := by decide

open AustrianLawLean.VbgKHG.Entschaedigung in
/-- **Frage:** In Vorarlberg habe ich als Dienstleistung auf Anforderung zwölf Stunden gearbeitet. Das Gehalt eines Gemeindebeamten der Dienstklasse V,
    Gehaltsstufe 2 beträgt, angenommen, 2.000 Euro. Wie hoch ist der Höchstbetrag für den Verdienstausfall?
    **Antwort:** Offen ist der Betrag ohne das Gehalt; beim angenommenen Gehalt sind es höchstens 20 Euro (zwei volle Stunden ab der elften Stunde, je 0,5 Prozent des Gehalts,
    § 25 Abs 1; das Gehalt ist samt besonderen Zulagen und Teuerungszulagen gemeint). Ersetzt wird nur der Verdienstausfall, der durch die längere Dauer entsteht. -/
theorem frage_vbg_zwoelf_stunden :
    hoechstbetragCent 200000 720 = 2000 := by decide

open AustrianLawLean.VbgKHG.Entschaedigung in
/-- **Frage:** In Vorarlberg ist die Verordnung über meine Anforderung am 1. März 2027 erlassen worden. Kann ich am 1. März 2029 noch meine Entschädigung geltend machen?
    **Antwort:** Ja, am 1. März 2029 ist es noch rechtzeitig (§ 25 Abs 4: zwei Jahre nach Erlass der Verordnung). Am 2. März 2029 ist es nicht mehr rechtzeitig. -/
theorem frage_vbg_zwei_jahre :
    geltendmachungRechtzeitig ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ = .ja := by decide +kernel

open AustrianLawLean.VbgKHG.Strafen in
/-- **Frage:** Kann mir in Vorarlberg eine Geldstrafe drohen, wenn ich mutwillig einen Katastropheneinsatz auslöse?
    **Antwort:** Ja, eine Geldstrafe bis zu 2.000 Euro (§ 36 Abs 1 lit a und Abs 2). Bei besonders erschwerenden Umständen bis zu 14.000 Euro. § 35 sieht
    außerdem den Ersatz der Einsatzkosten vor; den rechnet das Modell nicht. -/
theorem frage_vbg_mutwillig_strafe :
    (Tat.mk .veranlassung true .ja false).uebertretung = .ja ∧
      hoechstbetragCent ⟨.veranlassung, true, .ja, true⟩ = 1400000 := by decide

/-! ## Tirol: Krisen- und Katastrophenmanagementgesetz 2025 -/

open AustrianLawLean.TirKKMG.Verguetung in
/-- **Frage:** In Tirol bin ich Mitglied der Gemeinde-Einsatzleitung und habe bei einer örtlichen Katastrophe Verdienstentgang. Bekomme ich ihn ersetzt?
    **Antwort:** Ja, dem Grunde nach (§ 26 Abs 1 lit a Tiroler Krisen- und Katastrophenmanagementgesetz 2025). Den Antrag müssen Sie binnen acht Wochen
    nach Ende des Einsatzes stellen. Die Höhe nachzuweisen ist Ihre Aufgabe (Belege). -/
theorem frage_tir_verdienstentgang :
    Anspruch.besteht ⟨.ortlich, .verdienstentgang, true, false⟩ = .ja := by decide

open AustrianLawLean.TirKKMG.Verguetung in
/-- **Frage:** In Tirol ist mein Einsatz am 1. März 2027 beendet worden. Kann ich den Antrag auf Vergütung am 27. April 2027 noch stellen?
    **Antwort:** Nein. Der Antrag ist bis zum 26. April 2027 rechtzeitig (acht Wochen, § 26 Abs 4); am 27. April 2027 ist er es nicht mehr. -/
theorem frage_tir_antrag_acht_wochen :
    antragAchtWochenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧
    antragAchtWochenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein := by decide +kernel

open AustrianLawLean.TirKKMG.Strafen in
/-- **Frage:** Ich betreibe in Tirol einen Notfallplan-Betrieb und habe die Pflicht nach § 12 Abs 4 nicht rechtzeitig erfüllt. Kann mir eine Strafe drohen?
    **Antwort:** Ja, eine Geldstrafe bis zu 3.700 Euro (§ 28 Abs 2 Tiroler Krisen- und Katastrophenmanagementgesetz 2025). -/
theorem frage_tir_betreiber_strafe :
    (Tat.mk .betreiberNotfallplan true .nein).uebertretung = .ja ∧
      hoechstbetragCent .betreiberNotfallplan = 370000 := by decide

end AustrianLawLean.Fragen.Katastrophenhilfe
