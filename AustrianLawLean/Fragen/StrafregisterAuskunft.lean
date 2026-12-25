import AustrianLawLean.StRegG.Aufnahme
import AustrianLawLean.StRegG.Auskunft
import AustrianLawLean.StRegG.Loeschung

/-!
# Fragen: Strafregisterauskunft, Strafregisterbescheinigung, Löschung

Beispielfragen an die Module `StRegG/Aufnahme`, `StRegG/Auskunft` und `StRegG/Loeschung` (Strafregistergesetz 1968). Die
Antworten gelten im Modell und für den 25. Dezember 2026; die Annahmen stehen in jeder Frage, Tatsachen sind Eingaben.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrafregisterAuskunft

open AustrianLawLean.Grundlagen

open AustrianLawLean.StRegG.Aufnahme in
/-- **Frage:** Ich habe keine österreichische Staatsbürgerschaft, lebe nicht in Österreich und wurde im Ausland verurteilt
    (nicht wegen einer Tat aus den drei Abkommen des § 2 Abs 1 Z 3). Kommt das ins österreichische Strafregister?
    **Antwort:** Nein, die Verurteilung nicht. Ausländische Urteile werden nur bei Österreicherinnen und Österreichern, bei Personen mit Wohnsitz oder
    gewöhnlichem Aufenthalt in Österreich aufgenommen (§ 2 Abs 1 Z 2), außerdem Verurteilungen, die nach den drei Abkommen mitzuteilen sind (Z 3). Ein vergleichbares
    Tätigkeitsverbot eines Gerichts der EU oder des Vereinigten Königreichs wird davon unabhängig aufgenommen (Z 8). -/
theorem frage_auslandsurteil_ohne_bezug :
    aufnahme ⟨2026, 12, 25⟩
      { rechtskraeftig := true,
        gericht := .sonstigesAusland,
        oesterreicher := false,
        wohnsitzOderAufenthalt := false,
        abkommensTat := false,
        altGetilgt := false,
        istVerurteilung := .ja } = some .keiner := by decide

open AustrianLawLean.StRegG.Aufnahme in
/-- **Frage:** Mein Urgroßvater wurde im März 1945 in Österreich zu zehn Jahren Haft verurteilt. Gilt das als getilgt?
    **Antwort:** Ja. Verurteilungen vor dem 27. April 1945 gelten als getilgt, außer sie lauten auf Todesstrafe oder
    lebenslange Freiheitsstrafe (§ 2 Abs 2 lit a). -/
theorem frage_urteil_1945 :
    giltAlsGetilgt
      { tag := ⟨1945, 3, 1⟩,
        ausland := false,
        militaer := false,
        oesterreicher := true,
        strafe := .zeitlich 120 } = true := by decide

open AustrianLawLean.StRegG.Auskunft in
/-- **Frage:** Ich bewerbe mich ehrenamtlich als Betreuerin in einem Kinderverein. Ich habe keine gekennzeichnete
    Verurteilung, aber ein rechtskräftiges Tätigkeitsverbot nach § 220b StGB. Steht in der „Strafregisterbescheinigung
    Kinder- und Jugendfürsorge“, dass nichts aufscheint? **Antwort:** Nein. Die Bescheinigung nennt auch die Einträge nach
    § 2 Abs 1 Z 7 und 8 (§ 10 Abs 1a). -/
theorem frage_taetigkeitsverbot_in_bescheinigung : inhalt .kinderJugend 0 0 0 1 = .nichtLeer 0 1 := by decide

open AustrianLawLean.StRegG.Auskunft in
/-- **Frage:** Muss ich dem Antrag auf die Kinder- und Jugendfürsorge-Bescheinigung ein Schreiben des Vereins beilegen?
    **Antwort:** Ja. Dem Antrag ist die an Sie ergangene schriftliche Aufforderung zur Vorlage anzuschließen (§ 10 Abs 1b). Was mit
    einem Antrag ohne sie geschieht, sagt der Text nicht. -/
theorem frage_aufforderung_noetig : aufforderungNoetig ⟨2026, 12, 25⟩ .kinderJugend = some true := by decide

open AustrianLawLean.StRegG.Auskunft in
/-- **Frage:** Eine lebende Person ist am 10. März 2026 neunzig Jahre alt geworden. Darf am 25. Dezember 2026 noch eine
    alte Verurteilung in der Auskunft stehen? **Antwort:** Nein. Ab dem vollendeten 90. Lebensjahr ist sie nicht mehr
    aufzunehmen (§ 11 Abs 1). -/
theorem frage_neunzig_gesperrt : gesperrt ⟨2026, 12, 25⟩ ⟨1936, 3, 10⟩ none = .ja := by decide

open AustrianLawLean.StRegG.Auskunft in
/-- **Frage:** Jemand ist mit 89 Jahren gestorben und wäre heute über 90. Die fünf Jahre seit dem Tod sind noch nicht um.
    Ist die Verurteilung trotzdem gesperrt? **Antwort:** Offen. § 11 Abs 1 sagt nicht, ob das Lebensalter nach dem Tod
    weiterläuft. -/
theorem frage_alter_nach_tod : gesperrt ⟨2026, 12, 25⟩ ⟨1935, 1, 1⟩ (some ⟨2024, 6, 1⟩) = .offen := by decide

open AustrianLawLean.StRegG.Loeschung in
/-- **Frage:** Meine Verurteilung ist am 15. März 2025 getilgt worden. Muss sie am 15. März 2027 schon gelöscht sein?
    **Antwort:** Nein. Erst nach Ablauf von zwei Jahren; die Pflicht besteht ab dem 16. März 2027 (§ 12 Abs 1). -/
theorem frage_loeschung_zweiter_jahrestag :
    zuLoeschen ⟨2027, 3, 15⟩ ⟨2025, 3, 15⟩ = some false ∧ zuLoeschen ⟨2027, 3, 16⟩ ⟨2025, 3, 15⟩ = some true := by decide

open AustrianLawLean.StRegG.Loeschung in
/-- **Frage:** Ich wurde 1987 rechtskräftig zu acht Monaten verurteilt, die Strafe wurde nie vollstreckt. Gilt sie als
    nachgesehen? **Antwort:** Ja. Ist sie zum maßgeblichen Zeitpunkt nicht vollstreckt, gilt sie mit 1. Jänner 2005 als
    nachgesehen (§ 13b Abs 1). Angenommen ist ein inländisches ordentliches Gericht. -/
theorem frage_bereinigung_1987 :
    alsNachgesehen
      { inlaendischesOrdentlichesGericht := true,
        vollzug := .nichtVollstreckt,
        rechtskraftAm := ⟨1987, 5, 4⟩,
        freiheit := ⟨8, 0⟩,
        ersatzfreiheit := ⟨0, 0⟩ } = .ganzeStrafe := by decide

open AustrianLawLean.StRegG.Auskunft in
/-- **Frage:** Ich beantrage die Bescheinigung in Innsbruck online mit E-ID über die dafür eingerichtete Infrastruktur des
    Strafregisters. Stellt sie der Bürgermeister oder die örtliche
    Polizeidirektion aus? **Antwort:** Nein. Zuständig ist dann die Landespolizeidirektion Wien (§ 10 Abs 2a). -/
theorem frage_eid_zustaendigkeit : zustaendig ⟨2026, 12, 25⟩ .lpdGebiet true = some .lpdWien := by decide

end AustrianLawLean.Fragen.StrafregisterAuskunft
