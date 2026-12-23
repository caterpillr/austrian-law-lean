import AustrianLawLean.TTG.Transport
import AustrianLawLean.TVG.Genehmigung

/-!
# Fragen: Tiertransport und Tierversuche des Bundes

Beispielfragen an die Module `TTG/Transport.lean` (Tiertransportgesetz 2007) und `TVG/Genehmigung.lean` (Tierversuchsgesetz 2012). Die
Antworten gelten im Modell (siehe Dateikopf der Module, besonders die als Lesart markierten Rechnungen). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Tierrecht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Tiertransportgesetz 2007 -/

open AustrianLawLean.TTG in
/-- **Frage:** Ein Landwirt will Schlachtrinder sieben Stunden über Land fahren, ohne Lenkerpause. Darf er das? **Antwort:** Offen. Die
    Grenze liegt bei 4,5 Stunden; darüber hinaus nur bis acht Stunden, wenn geographische oder strukturelle Gründe oder Verträge die Verlängerung
    notwendig machen (§ 18 Abs 1 TTG). Ob das so ist, sagt das Modell nicht: die Notwendigkeit ist eine Wertung. Liegt sie vor, ist es ja, sonst nein. -/
theorem frage_schlachtrinder_sieben_stunden :
    schlachtZulaessig 420 false .offen = .offen ∧ schlachtZulaessig 420 false .ja = .ja ∧ schlachtZulaessig 420 false .nein = .nein := by
  decide

open AustrianLawLean.TTG in
/-- **Frage:** Erfüllt ein 25 Tage altes Kalb aus Österreich die Altersbedingung für die Ausfuhr? Der Bestand ist gesund und der Tierarzt bestätigt
    es regelmäßig. **Antwort:** Ja, am 1. März 2026: seit dem 1. Jänner 2025 braucht ein Kalb zwischen drei und vier Wochen eine gute
    Kälbergesundheit im Bestand (§ 20a Abs 1 TTG), und die ist hier gegeben. Ohne sie wäre es nein. Am 31. Dezember 2024 galt die
    Gesundheitsbedingung noch nicht, am 1. Jänner 2025 schon. **Nicht beantwortet:** ob der Transport insgesamt zulässig ist (Zielstaat,
    Ruhezeit, § 20a Abs 5); die Funktion sagt nur, ob die Altersbedingung erfüllt ist. -/
theorem frage_kalb_ausfuhr :
    exportAltersbedingung ⟨2026, 3, 1⟩ 25 true true = .ja ∧ exportAltersbedingung ⟨2026, 3, 1⟩ 25 true false = .nein ∧
      exportAltersbedingung ⟨2024, 12, 31⟩ 25 true false = .ja ∧ exportAltersbedingung ⟨2025, 1, 1⟩ 25 true false = .nein := by
  decide

open AustrianLawLean.TTG in
/-- **Frage:** Ist es 2026 verboten, Zuchtrinder auf der Straße nach Georgien zu transportieren, und wie ist es bei Brasilien? **Antwort:** Bei
    Georgien nein: der Transport ist ausgenommen, weil Georgien in Anlage 2 zu § 20a Abs 6 TTG steht. Bei Brasilien ja,
    außer der Transport braucht nur eine Ruhezeit. Ist der Transport gar keine Straßenbeförderung eines Zuchttiers in einen Drittstaat, sagt
    § 20a Abs 6 nichts: das Modell gibt `offen`, nicht `ja`. -/
theorem frage_zuchtrinder_drittstaat :
    zuchttierVerbotAbs6 ⟨2026, 3, 1⟩ true true true false "Georgien" = .nein ∧
      zuchttierVerbotAbs6 ⟨2026, 3, 1⟩ true true true false "Brasilien" = .ja ∧
      zuchttierVerbotAbs6 ⟨2026, 3, 1⟩ true true true true "Brasilien" = .nein ∧
      zuchttierVerbotAbs6 ⟨2026, 3, 1⟩ true true false false "Brasilien" = .offen := by
  decide

open AustrianLawLean.TTG in
/-- **Frage:** Ein Transportunternehmer hat die Höchstbeförderungsdauer überschritten (§ 21 Abs 1 Z 26 TTG). Wie hoch kann die Strafe bei einem
    Wiederholungsfall höchstens sein? **Antwort:** Offen nach dem Wortlaut, im Modell 7 500 Euro: beim Strafrahmen von 400 bis 5 000 Euro ist das der Betrag, wenn die Erhöhung um
    50 Prozent als Obergrenze gelesen wird (Lesart: das Gesetz sagt „kann … erhöht werden“). -/
theorem frage_hoechstdauer_wiederholung :
    strafklasse 26 = some Strafklasse.von400bis5000 ∧ hoechststrafeWiederholt Strafklasse.von400bis5000 = 750000 := by
  decide

/-! ## Tierversuchsgesetz 2012 -/

open AustrianLawLean.TVG in
/-- **Frage:** Ein Forschungsinstitut will an Schimpansen einen Tierversuch durchführen. Ist das zulässig? **Antwort:** Nein, der Tierversuch ist
    unzulässig (§ 4 Z 5 lit a TVG 2012, feststehend, unabhängig davon, ob eine Ersatzmethode besteht). Im Modell ergibt die Frage `ja`
    für „unzulässig“, nie `nein` für „zulässig“, weil die übrigen Ziffern des § 4 hier nicht modelliert sind. -/
theorem frage_schimpansen :
    unzulaessig true .offen = .ja ∧ unzulaessig true .nein = .ja := by
  decide

open AustrianLawLean.TVG in
/-- **Frage:** Ein Tier, das schon einen mittelschweren Tierversuch hinter sich hat, soll in einem schweren Tierversuch verwendet werden, und es
    könnten auch andere, noch nicht verwendete Tiere dafür kommen. Ist das erlaubt? **Antwort:** Nach § 9 Abs 1 TVG 2012 nicht, der neue
    Tierversuch darf nicht „schwer“ sein. Die Ausnahme des Abs 2 hilft hier nicht, sie weicht nur von der Schwere des früheren Tierversuchs
    ab. -/
theorem frage_wiederverwendung_schwer :
    erneuteVerwendung true .mittel .schwer true true = .nein := by
  decide

open AustrianLawLean.TVG in
/-- **Frage:** Muss ein Projekt mit ausschließlich geringen Tierversuchen ohne Primaten rückblickend bewertet werden? **Antwort:** Nein, außer die
    Behörde ordnet es in der Projektbeurteilung an (§ 30 Abs 1 Z 1 und Abs 2 TVG 2012). Im Modell ist das `nein` ohne Anordnung und `ja` mit ihr. -/
theorem frage_rueckblick_nur_gering :
    rueckblickendPflichtig false false [.gering, .gering] = false ∧
      rueckblickendPflichtig true false [.gering, .gering] = true := by
  decide

open AustrianLawLean.TVG in
/-- **Frage:** Wie hoch darf die Geldstrafe für einen fahrlässig begangenen, wiederholten Verstoß gegen die Aufzeichnungspflicht (§ 39 Abs 2 Z 4 TVG
    2012) höchstens sein? **Antwort:** 5 000 Euro. Bei Vorsatz wären es 10 000 Euro. Die Verwaltungsübertretung entfällt, wenn die Tat eine gerichtlich
    strafbare Handlung ist (§ 39 Abs 3). -/
theorem frage_aufzeichnung_wiederholt :
    hoechststrafeAbs2 false true = 500000 ∧ hoechststrafeAbs2 true true = 1000000 ∧ verwaltungsuebertretungSubsidiaer true = false := by
  decide

end AustrianLawLean.Fragen.Tierrecht
