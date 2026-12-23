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
/-- **Frage:** Ein Landwirt will Schlachtrinder innerhalb Österreichs sieben Stunden fahren, ohne Lenkerpause. Darf er das? **Antwort:** Das hängt
    vom Grund ab. Ohne besonderen Grund sind höchstens viereinhalb Stunden erlaubt. Länger, bis höchstens acht Stunden, darf die Fahrt nur
    dauern, wenn das wegen der Lage, der Betriebsstrukturen oder wegen bestehender Verträge notwendig ist (§ 18 Abs 1 TTG). Ist es notwendig,
    darf er sieben Stunden fahren, sonst nicht. Kontrolliert und gestraft wird von der Bezirksverwaltungsbehörde, also der
    Bezirkshauptmannschaft oder dem Magistrat (§ 3 TTG). -/
theorem frage_schlachtrinder_sieben_stunden :
    schlachtZulaessig 420 false .offen = .offen ∧ schlachtZulaessig 420 false .ja = .ja ∧ schlachtZulaessig 420 false .nein = .nein := by
  decide

open AustrianLawLean.TTG in
/-- **Frage:** Erfüllt ein 25 Tage altes Kalb aus Österreich am 1. März 2026 die Altersbedingung für die Ausfuhr? Der Bestand ist gesund und wird
    regelmäßig vom Tierarzt betreut. **Antwort:** Ja. Seit dem 1. Jänner 2025 darf ein drei bis vier Wochen altes Kalb nur dann ausgeführt
    werden, wenn die Kälber im Herkunftsbestand bei regelmäßiger tierärztlicher Betreuung gesund sind; bis Ende 2024 galt das nicht. Ohne diese
    Gesundheit wäre es nein (§ 20a Abs 1 TTG). Das sagt noch nicht, dass der Transport erlaubt ist: Zielland, Zweck und Ruhezeiten kommen
    dazu. Auskunft und Kontrolle: die Bezirkshauptmannschaft oder der Magistrat (§ 3 TTG). -/
theorem frage_kalb_ausfuhr :
    exportAltersbedingung ⟨2026, 3, 1⟩ 25 true .ja = .ja ∧ exportAltersbedingung ⟨2026, 3, 1⟩ 25 true .nein = .nein ∧
      exportAltersbedingung ⟨2024, 12, 31⟩ 25 true .nein = .ja ∧ exportAltersbedingung ⟨2025, 1, 1⟩ 25 true .nein = .nein := by
  decide

open AustrianLawLean.TTG in
/-- **Frage:** Darf man 2026 Zuchtrinder auf der Straße nach Georgien bringen, und wie ist es bei der Türkei? **Antwort:** Nach Georgien
    verbietet es diese Regel nicht, denn Georgien steht auf der Liste der Ausnahmestaaten (Anlage 2 TTG). In die Türkei ist der
    Straßentransport verboten, außer er ist mit höchstens einer Ruhezeit zu schaffen (§ 20a Abs 6 TTG). Die Ausnahme für Beitrittskandidaten
    gibt es nur beim Verbot für Schlacht- und Masttiere (Abs 5), nicht hier. Die Regel betrifft nur Zuchttiere auf der Straße in Staaten
    außerhalb der EU; zu anderen Fahrten sagt sie nichts, und andere Vorschriften bleiben zu beachten. Zuständig ist die
    Bezirkshauptmannschaft oder der Magistrat (§ 3 TTG). -/
theorem frage_zuchtrinder_drittstaat :
    zuchttierVerbotAbs6 ⟨2026, 3, 1⟩ true true true false .georgien = .nein ∧
      zuchttierVerbotAbs6 ⟨2026, 3, 1⟩ true true true false .anderer = .ja ∧
      zuchttierVerbotAbs6 ⟨2026, 3, 1⟩ true true true true .anderer = .nein ∧
      zuchttierVerbotAbs6 ⟨2026, 3, 1⟩ true true false false .anderer = .offen := by
  decide

open AustrianLawLean.TTG in
/-- **Frage:** Ein Transportunternehmer hat die erlaubte Fahrzeit wiederholt überschritten. Kann die Strafe bis zu 7 500 Euro betragen?
    **Antwort:** Ja, wenn man die Erhöhung um bis zu 50 Prozent im Wiederholungsfall auf den Höchstbetrag von 5 000 Euro bezieht. Mindestens
    sind es 400 Euro. Ob erhöht wird, entscheidet die Behörde im Einzelfall (§ 21 Abs 1 Z 26 TTG). Die Strafe verhängt die
    Bezirkshauptmannschaft oder der Magistrat (§ 3 TTG). -/
theorem frage_hoechstdauer_wiederholung :
    strafklasse 26 = some Strafklasse.von400bis5000 ∧ hoechststrafeWiederholt Strafklasse.von400bis5000 = 750000 := by
  decide

/-! ## Tierversuchsgesetz 2012 -/

open AustrianLawLean.TVG in
/-- **Frage:** Ein Forschungsinstitut will an Schimpansen einen Tierversuch durchführen. Ist das zulässig? **Antwort:** Nein. Versuche an
    Schimpansen sind verboten, auch wenn es keine Methode ohne Tiere gibt (§ 4 Z 5 TVG 2012). Wer es trotzdem tut, wird von der
    Bezirkshauptmannschaft oder dem Magistrat bestraft (§ 39 Abs 1 TVG 2012). -/
theorem frage_schimpansen :
    ∀ w : Wertung, unzulaessig true w = .ja :=
  AustrianLawLean.TVG.unzulaessig_feststehend_schlaegt_offen

open AustrianLawLean.TVG in
/-- **Frage:** Ein Tier, das schon einen mittelschweren Tierversuch hinter sich hat, soll in einem schweren Tierversuch verwendet werden, und
    man könnte auch Tiere nehmen, die noch nie verwendet wurden. Ist das erlaubt? **Antwort:** Nein. Ein schon verwendetes Tier darf dann
    nicht in einen schweren Versuch. Die Behörde kann zwar Ausnahmen genehmigen, aber nur, wenn der frühere Versuch zu belastend war, nicht
    für einen schweren neuen Versuch (§ 9 TVG 2012). -/
theorem frage_wiederverwendung_schwer :
    erneuteVerwendung true .mittel .schwer true true = .nein := by
  decide

open AustrianLawLean.TVG in
/-- **Frage:** Muss ein Projekt mit nur geringen Tierversuchen und ohne Affen oder andere Primaten nachträglich bewertet werden? **Antwort:**
    Nein, außer die Behörde hat das bei der Genehmigung angeordnet; dann ja (§ 30 Abs 1 und 2 TVG 2012). Behörde ist bei Hochschulen und
    wissenschaftlichen Einrichtungen des Bundes das Wissenschaftsministerium, sonst die Landeshauptfrau oder der Landeshauptmann (§ 2 Z 8
    TVG 2012). -/
theorem frage_rueckblick_nur_gering :
    rueckblickendPflichtig false false [.gering, .gering] = false ∧
      rueckblickendPflichtig true false [.gering, .gering] = true := by
  decide

open AustrianLawLean.TVG in
/-- **Frage:** Jemand hat wiederholt fahrlässig die vorgeschriebenen Aufzeichnungen nicht geführt. Kann die Strafe mehr als 5 000 Euro
    betragen? **Antwort:** Nein, höchstens 5 000 Euro. Bei Absicht oder bewusstem Verstoß (Vorsatz) wären es bis zu 10 000 Euro. Ist die Tat
    auch eine gerichtlich strafbare Handlung, gibt es keine Verwaltungsstrafe nach diesem Gesetz (§ 39 Abs 2 Z 4 und Abs 3 TVG 2012). -/
theorem frage_aufzeichnung_wiederholt :
    hoechststrafeAbs2 false true = 500000 ∧ hoechststrafeAbs2 true true = 1000000 ∧ verwaltungsuebertretungNachAbs3 true = .nein := by
  decide

end AustrianLawLean.Fragen.Tierrecht
