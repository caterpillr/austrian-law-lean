import AustrianLawLean.Jugendschutz.Uebersicht
import AustrianLawLean.TNRSG.Jugendliche

/-!
# Fragen: Jugendschutz in den Ländern (Veranstaltung, Zelten, Nikotinbeutel, Rauchen)

Beispielfragen an `Jugendschutz/Uebersicht.lean`. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JugendschutzUebersicht

open Grundlagen Jugendschutz Jugendschutz.Uebersicht

/-- **Frage:** Darf mein 13-jähriges Kind in Tirol mit mir bis 1 Uhr auf einem Zeltfest bleiben?
    **Antwort:** Nein. Auf öffentlichen Veranstaltungen müssen Kinder in Tirol auch mit einer Aufsichtsperson spätestens um 24 Uhr gehen (§ 14 TJG). Allein ist für Kinder schon um 23 Uhr Schluss. -/
theorem frage_tirol_zeltfest :
    TJG.veranstaltungErlaubt 13 (Uhrzeit.um 1 0) true = some false ∧
    TJG.veranstaltungErlaubt 13 (Uhrzeit.um 0 0) true = some true ∧
    TJG.veranstaltungErlaubt 13 (Uhrzeit.um 23 30) false = some false := by
  decide

/-- **Frage:** Darf meine 15-jährige Tochter in Salzburg ohne Erwachsene am Campingplatz übernachten?
    **Antwort:** Es kommt darauf an. Für 14- und 15-Jährige ist das erlaubt, wenn aus Sicht des Jugendschutzes keine Bedenken bestehen, etwa auf Ausflügen (§ 26 S.JG). Unter 14 ist es ohne Aufsichtsperson verboten. -/
theorem frage_salzburg_zelten :
    SJG.naechtigungVerboten 15 false .offen = .offen ∧ SJG.naechtigungVerboten 15 false .ja = .nein ∧
    SJG.naechtigungVerboten 13 false .ja = .ja := by
  decide

/-- **Frage:** Darf mein 16-jähriger Sohn im Burgenland Nikotinbeutel haben?
    **Antwort:** Offen. Das burgenländische Jugendschutzgesetz nennt sie nicht ausdrücklich. Verkauft werden dürfen sie ihm nicht: Der Bund verbietet seit 20. August 2026 den Verkauf an unter 18-Jährige (§ 2b TNRSG). -/
theorem frage_burgenland_beutel :
    beutel .burgenland 16 = .offen ∧ TNRSG.Jugendliche.verkaufVerboten .verwandtesErzeugnis 16 = true := by
  decide

/-- **Frage:** Wird mein 16-jähriger Sohn bestraft, wenn er in Salzburg auf der Straße raucht?
    **Antwort:** Nein. Rauchen ist ihm zwar verboten, ab 16 bleibt eine Übertretung mit Tabak aber straffrei, auch in der Öffentlichkeit (§ 40 Abs 1 S.JG). Für Alkohol und Nikotinbeutel gilt diese Straffreiheit auf der Straße nicht. -/
theorem frage_salzburg_rauchen :
    darf .salzburg 16 .nikotin .konsumieren Ort.strasse = some false ∧
    SJG.straffrei36 16 .tabak true = true ∧
    SJG.straffrei36 16 .alkohol true = false ∧ SJG.straffrei36 16 .nikotinbeutel true = false := by
  decide

end AustrianLawLean.Fragen.JugendschutzUebersicht
