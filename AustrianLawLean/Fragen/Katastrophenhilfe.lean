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
/-- **Frage:** Im Burgenland habe ich bei einem Hochwasser dem Einsatzleiter mein Auto zur Verfügung gestellt, ohne damit mein eigenes
    Haus zu schützen. Bekomme ich dafür eine Entschädigung?
    **Antwort:** Ja, Ihnen steht eine angemessene Entschädigung zu (§ 25 Abs 2 und § 29 Abs 1 Burgenländisches Katastrophenhilfegesetz).
    Ersetzt wird der Schaden, nicht der entgangene Gewinn. Sie müssen die Forderung binnen drei Monaten ab Kenntnis schriftlich
    beim Land anmelden, sonst verlieren Sie sie (§ 29 Abs 3). -/
theorem frage_bgld_fahrzeug_entschaedigung :
    Anspruch.besteht ⟨.schaden, .nein, .keine⟩ = .ja := by decide

open AustrianLawLean.BgldKHG.Entschaedigung in
/-- **Frage:** Im Burgenland habe ich am 9. Februar 2027 von meinem Schaden erfahren und melde ihn am 10. Mai 2027 an. Ist das
    rechtzeitig?
    **Antwort:** Ja, Ihre Anmeldung ist rechtzeitig, wenn sie am 10. Mai beim Land einlangt. Die drei Monate enden am Sonntag,
    dem 9. Mai 2027, und rücken deshalb auf den Montag (§ 29 Abs 3 Burgenländisches Katastrophenhilfegesetz). Am 11. Mai wäre
    es zu spät. -/
theorem frage_bgld_anmeldung_sonntag :
    anmeldungRechtzeitig ⟨2027, 2, 9⟩ ⟨2027, 5, 10⟩ = .ja := by decide +kernel

open AustrianLawLean.BgldKHG.Entschaedigung in
/-- **Frage:** Im Burgenland musste ich dem Einsatzleiter mein Arbeitsgerät überlassen, und mein Betrieb stand einen Tag still. Bekomme ich
    den entgangenen Gewinn ersetzt?
    **Antwort:** Nein. Wer zur Leistung verpflichtet wurde, bekommt den entgangenen Gewinn nicht ersetzt (§ 29 Abs 1
    Burgenländisches Katastrophenhilfegesetz). -/
theorem frage_bgld_entgangener_gewinn :
    Anspruch.besteht ⟨.entgangenerGewinnVerpflichtete, .nein, .keine⟩ = .nein := by decide

open AustrianLawLean.BgldKHG.Strafen in
/-- **Frage:** Ich veranlasse im Burgenland mutwillig einen Einsatz des Katastrophenhilfsdienstes, obwohl kein Grund besteht. Kann mir
    eine Geldstrafe drohen?
    **Antwort:** Ja, Ihnen droht eine Geldstrafe bis zu 2.200 Euro, wenn die Tat nicht schon gerichtlich strafbar ist. Bei
    erschwerenden Umständen sind es bis zu 7.300 Euro (§ 35 Burgenländisches Katastrophenhilfegesetz). -/
theorem frage_bgld_mutwillig_strafe :
    (Verhalten.mk false false false false false false false false true false).verwaltungsuebertretung false = .ja ∧
      hoechstbetragCent false = 220000 ∧ hoechstbetragCent true = 730000 := by decide

/-! ## Vorarlberg: Katastrophenhilfegesetz -/

open AustrianLawLean.VbgKHG.Entschaedigung in
/-- **Frage:** In Vorarlberg habe ich bei einem Einsatz zehn Stunden und vierzig Minuten gearbeitet. Bekomme ich dafür Verdienstausfall
    ersetzt?
    **Antwort:** Nein. Gezählt werden nur volle Stunden ab Beginn der elften Stunde (§ 25 Abs 1 Vorarlberger Katastrophenhilfegesetz).
    Ihre vierzig Minuten nach zehn Stunden sind keine volle Stunde. -/
theorem frage_vbg_zehn_stunden_vierzig :
    hoechstbetragCent 200000 640 = 0 := by decide

open AustrianLawLean.VbgKHG.Entschaedigung in
/-- **Frage:** In Vorarlberg habe ich auf Anforderung zwölf Stunden gearbeitet. Wie viel Verdienstausfall bekomme ich höchstens, wenn das
    Gehalt eines Gemeindebeamten der Dienstklasse V, Gehaltsstufe 2, angenommen 2.000 Euro beträgt?
    **Antwort:** Höchstens 20 Euro. Für jede volle Stunde ab der elften Stunde sind es bis zu 0,5 Prozent dieses Gehalts samt
    Zulagen, bei Ihnen also für zwei Stunden (§ 25 Abs 1 Vorarlberger Katastrophenhilfegesetz). Ersetzt wird nur der
    Verdienstausfall, der durch die längere Dauer entsteht. -/
theorem frage_vbg_zwoelf_stunden :
    hoechstbetragCent 200000 720 = 2000 := by decide

open AustrianLawLean.VbgKHG.Entschaedigung in
/-- **Frage:** In Vorarlberg wurde die Verordnung über meine Anforderung am 1. März 2027 erlassen. Kann ich am 1. März 2029 noch meine
    Entschädigung verlangen?
    **Antwort:** Ja, Sie sind am 1. März 2029 noch rechtzeitig. Die Frist beträgt zwei Jahre ab Erlass der Verordnung, am
    2. März 2029 wäre es zu spät (§ 25 Abs 4 Vorarlberger Katastrophenhilfegesetz). -/
theorem frage_vbg_zwei_jahre :
    geltendmachungRechtzeitig ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ = .ja := by decide +kernel

open AustrianLawLean.VbgKHG.Strafen in
/-- **Frage:** Kann mir in Vorarlberg eine Geldstrafe drohen, wenn ich mutwillig einen Katastropheneinsatz auslöse?
    **Antwort:** Ja, Ihnen droht eine Geldstrafe bis zu 2.000 Euro, bei besonders erschwerenden Umständen bis zu 14.000 Euro
    (§ 36 Vorarlberger Katastrophenhilfegesetz). Außerdem müssen Sie die Kosten des Einsatzes und den Schaden ersetzen
    (§ 35). -/
theorem frage_vbg_mutwillig_strafe :
    (Tat.mk .veranlassung true .ja false).uebertretung = .ja ∧
      hoechstbetragCent ⟨.veranlassung, true, .ja, true⟩ = 1400000 := by decide

/-! ## Tirol: Krisen- und Katastrophenmanagementgesetz 2025 -/

open AustrianLawLean.TirKKMG.Verguetung in
/-- **Frage:** Ich bin in Tirol Mitglied der Gemeinde-Einsatzleitung und hatte bei einer örtlichen Katastrophe Verdienstentgang. Bekomme
    ich ihn ersetzt?
    **Antwort:** Ja, die Gemeinde muss ihn ersetzen (§ 26 Abs 1 Tiroler Krisen- und Katastrophenmanagementgesetz 2025). Den
    Antrag müssen Sie binnen acht Wochen nach Ende des Einsatzes stellen. Den Verdienstentgang müssen Sie mit Belegen
    nachweisen. -/
theorem frage_tir_verdienstentgang :
    Anspruch.besteht ⟨.ortlich, .verdienstentgang, true, false⟩ = .ja := by decide

open AustrianLawLean.TirKKMG.Verguetung in
/-- **Frage:** Mein Einsatz in Tirol endete am 1. März 2027. Kann ich den Antrag auf Vergütung am 27. April 2027 noch stellen?
    **Antwort:** Nein. Die acht Wochen enden für Sie am 26. April 2027 (§ 26 Abs 4 Tiroler Krisen- und Katastrophenmanagementgesetz
    2025). -/
theorem frage_tir_antrag_acht_wochen :
    antragAchtWochenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧
    antragAchtWochenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein := by decide +kernel

open AustrianLawLean.TirKKMG.Strafen in
/-- **Frage:** Ich führe in Tirol einen Betrieb mit Notfallplan-Pflicht und habe die Pflicht nach § 12 Abs 4 nicht rechtzeitig erfüllt.
    Kann mir eine Strafe drohen?
    **Antwort:** Ja, Ihnen droht eine Geldstrafe bis zu 3.700 Euro (§ 28 Abs 2 Tiroler Krisen- und Katastrophenmanagementgesetz
    2025). -/
theorem frage_tir_betreiber_strafe :
    (Tat.mk .betreiberNotfallplan true .nein).uebertretung = .ja ∧
      hoechstbetragCent .betreiberNotfallplan = 370000 := by decide

end AustrianLawLean.Fragen.Katastrophenhilfe
