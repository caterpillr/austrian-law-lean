import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburg: Flüchtlingsunterkünftegesetz 2022 (Befristung, Raumordnung, Bau, Container)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesetzesnummer 20001371, Dokumentnummer LSB40025852 (§ 1), geltende Fassung am 31. Dezember 2026. Zur Zeit gelten
§ 0 (LSB40025856), § 1 (LSB40025852) und § 2 (LSB40025853) seit 1. März 2022, § 3 (LSB40025854) seit 1. März 2022, § 4 (LSB40027886)
seit 9. Februar 2024 (davor LSB40025855 vom 1. März 2022 bis 8. Februar 2024), § 5 (LSB40027887) seit 9. Februar 2024.

Zitate (wörtlich, Auszüge; RIS-Text in `.ris-cache`):
* **§ 4 (LSB40027886):** „Dieses Gesetz tritt mit 1. März 2022 in Kraft und sieben Jahre danach außer Kraft.“
* **§ 4 in der Fassung vor dem 9. Februar 2024 (LSB40025855):** „Dieses Gesetz tritt mit 1. März 2022 in Kraft und zwei Jahre danach
  außer Kraft.“
* **§ 2 (LSB40025853), Eingang:** „Das Salzburger Raumordnungsgesetz 2009 ist für den Zeitraum der Geltung dieses Gesetzes mit der
  Maßgabe anzuwenden, dass“
* **§ 3 Abs 2 (LSB40025854):** „Für die zeitweilige, zwei Jahre nicht übersteigende Aufstellung von Wohncontainern für
  Flüchtlingsunterkünfte im Bauland ist weder eine Bauplatzerklärung noch eine Baubewilligung erforderlich.“
* **§ 3 Abs 1 (LSB40025854), Auszug:** „… die Verwendung von bestehenden Bauten mit Aufenthaltsräumen für Menschen als
  Flüchtlingsunterkunft keiner Bewilligung der Baubehörde nach § 2 Abs 1 Z 5 bedarf.“

Gliederung: § 1 (Begriff und Verwendungszweck), § 2 (Maßgaben zum Raumordnungsgesetz 2009), § 3 (Maßgaben zum Baupolizeigesetz
1997, Bauten und Container), § 4 (Inkrafttreten, Außerkrafttreten), § 5 (Inkrafttreten der Novelle). Das Gesetz ist befristet:
Es ist ein Gesetz über Maßgaben für die Zeit seiner Geltung.

Nicht modelliert: § 1 Abs 2 (vorwiegender Verwendungszweck, eine Feststellung ohne eigene Rechtsfolge) und § 2 Z 2 im Übrigen
(Einzelbewilligung im Grünland, ‚kann erteilt werden‘, unbeschadet § 46 Salzburger Raumordnungsgesetz 2009: `offen`). Die Verweise auf
das Salzburger Raumordnungsgesetz 2009, das Salzburger Baupolizeigesetz 1997 und § 4 Z 6 des Salzburger Grundversorgungsgesetzes sind
nicht gelesen; ob eine Einrichtung vom Land beauftragt ist, ist Tatsache der Eingabe.

§ 4: Das RIS führt für das Dokument LSB40027886 als Außerkrafttretensdatum den 28. Februar 2029; danach ist der 1. März 2029 der
erste Tag ohne Geltung.

## Geltungsbeginn

Das Gesetz gilt seit 1. März 2022; § 4 in der geltenden Fassung seit 9. Februar 2024 (Befristung auf sieben Jahre).
Für Daten bis zum 28. Februar 2022 gibt `gilt` `nein`. Vorfassung: Die Befristung der Vorfassung (zwei Jahre) ist aus dem RIS-Text der Vorfassung gelesen (LSB40025855).
-/
-- Modultabelle: §§ 2 bis 4 Salzburger Flüchtlingsunterkünftegesetz 2022 (Raumordnung, Container, Befristung) | `gilt`, `raumordnungZulaessig`, `containerBefreit`, `bautechnikBestandEntspricht`, `bautechnikAusnahmeZuGewaehren`

namespace AustrianLawLean.SbgFluechtUnterkG.Gesetz

open Grundlagen
open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Das Inkrafttreten nach § 4 Satz 1 (1. März 2022). -/
def geltungsbeginn : Datum := ⟨2022, 3, 1⟩

/-- Das Inkrafttreten der Novelle, mit der § 4 die Befristung auf sieben Jahre verlängert (§ 5).
    @key 20001371/p5/t1 -/
def novelle : Datum := ⟨2024, 2, 9⟩

/-- Die Befristung nach § 4 in der geltenden Fassung: sieben Jahre nach dem Inkrafttreten. -/
def ausserKraftTag : Datum := ⟨2029, 3, 1⟩

/-- Gilt das Gesetz am Tag `t` (§ 4)? `ja` vom 1. März 2022 bis einschließlich 28. Februar 2029 (Außerkrafttretensdatum des RIS),
    sonst `nein`. Vor dem 9. Februar 2024 galt die Vorfassung mit der Befristung auf zwei Jahre; sie wurde vor deren Ablauf
    geändert, der Zeitraum bis dahin liegt darin.
    @key 20001371/p4/t1 -/
def gilt (t : Datum) : Wertung :=
  if Datum.lt t geltungsbeginn then nein
  else if Datum.lt t ausserKraftTag then ja
  else nein

/-- Innerhalb der Geltung (`gilt`) wirkt die Maßgabe; außerhalb sagt das Gesetz nichts, dann gilt das
    allgemeine, nicht gelesene Recht: `offen`, nie `nein`. -/
def innerhalb (t : Datum) (w : Wertung) : Wertung :=
  match gilt t with
  | ja => w
  | _ => offen

/-- Die Raumordnungs-Maßgaben des § 2 je Kategorie. -/
inductive Kategorie where
  /-- § 2 Z 1: Baulandkategorien (§ 30 Raumordnungsgesetz 2009): Flüchtlingsunterkünfte sind zulässig. -/
  | bauland
  /-- § 2 Z 2: Grünland, Einzelbewilligung nach § 46, ‚kann erteilt werden‘ (Befugnis; `offen`). -/
  | gruenlandNeu
  /-- § 2 Z 3: im Grünland bestehende Bauten sowie widmungswidrige Bestandsbauten mit Aufenthaltsräumen. `aufenthaltsraeume`
      ist die Tatsache; dann ist keine Bewilligung nach § 46 erforderlich (`ja` heißt nur das, nicht „zulässig“). -/
  | gruenlandBestand (aufenthaltsraeume : Bool)

/-- § 1 Abs 1: Flüchtlingsunterkünfte sind Unterkünfte in einer Betreuungseinrichtung des Landes Salzburg oder einer vom Land
    Salzburg beauftragten Einrichtung (§ 4 Z 6 Salzburger Grundversorgungsgesetz, nicht gelesen). Beides sind Tatsachen.
    @key 20001371/p1/abs1
    @nicht-modelliert 20001371/p1/abs2: vorwiegender Verwendungszweck, Feststellung ohne eigene Rechtsfolge -/
def istFluechtlingsunterkunft (landeseinrichtung beauftragt : Bool) : Bool := landeseinrichtung || beauftragt

/-- § 2: Maßgabe der Raumordnung am Tag `t` für die Kategorie `k`. `fluechtlingsunterkunft`: Unterkunft nach § 1 Abs 1 (Tatsache);
    sonst sagt das Gesetz nichts (`offen`).
    @key 20001371/p2/t1/satz1
    @key 20001371/p2/z1
    @key 20001371/p2/z2
    @key 20001371/p2/z3 -/
def raumordnungZulaessig (t : Datum) (fluechtlingsunterkunft : Bool) (k : Kategorie) : Wertung :=
  innerhalb t (if !fluechtlingsunterkunft then offen else match k with
    | .bauland => ja
    | .gruenlandNeu => offen
    | .gruenlandBestand aufenthaltsraeume => if aufenthaltsraeume then ja else offen)

/-- § 3 Abs 1: Bestehende Bauten mit Aufenthaltsräumen, die als Flüchtlingsunterkunft verwendet werden, bedürfen keiner
    Baubewilligung nach § 2 Abs 1 Z 5 (Maßgabe). `alsUnterkunft` heißt: Verwendung als
    Flüchtlingsunterkunft nach § 1 Abs 1. Die drei Tatsachen sind Pflichtfelder. Fehlt eine, sagt § 3 Abs 1 nichts:
    das ist `offen`.
    @key 20001371/p3/abs1 -/
def bestandBaubewilligungFrei (t : Datum) (bestehend aufenthaltsraeume alsUnterkunft : Bool) : Wertung :=
  innerhalb t (if bestehend && aufenthaltsraeume && alsUnterkunft then ja else offen)

/-- § 3 Abs 2: Wohncontainer für Flüchtlingsunterkünfte (§ 1 Abs 1) im Bauland, die „zwei Jahre nicht übersteigend“ aufgestellt
    werden, brauchen weder Bauplatzerklärung noch Baubewilligung. `t` ist der beurteilte Tag, `aufstellung` der Tag der
    Aufstellung, `geplantesEnde` der geplante Abbau (Tatsachen). Lesart: Die Dauer wird vom Aufstellungstag an gerechnet; höchstens
    bis zum Tag, der zwei Jahre nach dem Aufstellungstag liegt (`Datum.plusJahre`, Klemmregel). `ja`: die Befreiung gilt am Tag `t`;
    `nein`: die Aufstellung ist länger geplant (was dann gilt, regelt das nicht gelesene Baupolizeigesetz). Vor der Aufstellung,
    nach dem geplanten Abbau (steht der Container dann noch, sagt die Befreiung dazu nichts), außerhalb des Baulands und ohne
    Flüchtlingsunterkunft `offen`.
    @key 20001371/p3/abs2 -/
def containerBefreit (t aufstellung geplantesEnde : Datum) (fluechtlingsunterkunft imBauland : Bool) : Wertung :=
  innerhalb t (if !fluechtlingsunterkunft || !imBauland then offen
    else if Datum.lt t aufstellung || Datum.lt geplantesEnde aufstellung then offen
    else if !Datum.le geplantesEnde (Datum.plusJahre aufstellung 2) then nein
    else if Datum.le t geplantesEnde then ja
    else offen)

/-- § 3 Abs 3: Bei Bestandbauten wird den bautechnischen Anforderungen entsprochen, wenn sie im Hinblick auf den Verwendungszweck und
    die voraussichtliche durchschnittliche Unterbringungsdauer ein tragbares Maß an Festigkeit, Brandschutz, Hygiene,
    Nutzungssicherheit und Schallschutz aufweisen (je eine Wertung). Fehlt eines, ist den Anforderungen nicht nach dieser Regel
    entsprochen; der Text nennt „wenn“, keine andere Weise. Nur innerhalb der Geltung.
    @key 20001371/p3/abs3 -/
def bautechnikBestandEntspricht (t : Datum) (festigkeit brandschutz hygiene nutzungssicherheit schallschutz : Wertung) : Wertung :=
  innerhalb t (und festigkeit (und brandschutz (und hygiene (und nutzungssicherheit schallschutz))))

/-- § 3 Abs 4: Bei der Neuerrichtung von Bauten für Flüchtlingsunterkünfte sind bautechnische Ausnahmen auf Antrag zu gewähren,
    soweit sie mit dem Verwendungszweck und der voraussichtlichen durchschnittlichen Unterbringungsdauer vereinbar sind
    (`vereinbar`, Wertung). `ja` heißt: die Ausnahme ist zu gewähren. Ohne Antrag oder ohne Neuerrichtung folgt aus Abs 4 kein
    Anspruch (`nein`). Nur innerhalb der Geltung.
    @key 20001371/p3/abs4 -/
def bautechnikAusnahmeZuGewaehren (t : Datum) (neuerrichtung antrag : Bool) (vereinbar : Wertung) : Wertung :=
  innerhalb t (if neuerrichtung && antrag then vereinbar else nein)

/-! Beispiele -/

/-- Beispiel (§ 1 Abs 1): Landeseinrichtung oder Beauftragung genügt, sonst keine Flüchtlingsunterkunft. -/
example : istFluechtlingsunterkunft true false = true ∧ istFluechtlingsunterkunft false true = true ∧
    istFluechtlingsunterkunft false false = false := by decide

/-- Beispiel (§ 3 Abs 3 und 4). -/
example : bautechnikBestandEntspricht ⟨2027, 1, 1⟩ ja ja ja ja ja = ja ∧
    bautechnikBestandEntspricht ⟨2027, 1, 1⟩ ja ja nein ja ja = nein ∧
    bautechnikBestandEntspricht ⟨2027, 1, 1⟩ ja offen ja ja ja = offen ∧
    bautechnikBestandEntspricht ⟨2030, 1, 1⟩ ja ja ja ja ja = offen := by decide

example : bautechnikAusnahmeZuGewaehren ⟨2027, 1, 1⟩ true true ja = ja ∧
    bautechnikAusnahmeZuGewaehren ⟨2027, 1, 1⟩ true true offen = offen ∧
    bautechnikAusnahmeZuGewaehren ⟨2027, 1, 1⟩ true false ja = nein ∧
    bautechnikAusnahmeZuGewaehren ⟨2027, 1, 1⟩ false true ja = nein ∧
    bautechnikAusnahmeZuGewaehren ⟨2030, 1, 1⟩ true true ja = offen := by decide

/-- Beispiel: am 28. Februar 2029 noch in Geltung, ab dem 1. März 2029 nicht mehr. -/
example : gilt ⟨2029, 2, 28⟩ = ja ∧ gilt ⟨2029, 3, 1⟩ = nein := ⟨by decide, by decide⟩

/-- Beispiel: nach dem geplanten Abbau gibt die Befreiung keine Antwort. -/
example : containerBefreit ⟨2027, 1, 1⟩ ⟨2024, 3, 15⟩ ⟨2026, 3, 15⟩ true true = offen := by decide

/-- Beispiel: ohne Flüchtlingsunterkunft nach § 1 Abs 1 keine Aussage. -/
example : raumordnungZulaessig ⟨2027, 1, 1⟩ false .bauland = offen ∧
    containerBefreit ⟨2027, 1, 1⟩ ⟨2026, 3, 15⟩ ⟨2028, 3, 15⟩ false true = offen := ⟨by decide, by decide⟩

/-- Beispiel: sieben Jahre nach dem 1. März 2022 ist der 1. März 2029. -/
example : ausserKraftTag = Datum.plusJahre geltungsbeginn 7 := by decide

/-- Beispiel (Novelle): am 8. Februar 2024 gilt noch die Vorfassung, am 9. Februar 2024 die neue Befristung. -/
example : gilt ⟨2024, 2, 8⟩ = ja ∧ gilt ⟨2024, 2, 9⟩ = ja := ⟨by decide, by decide⟩

/-- Beispiel: Ein Container, am 15. März 2026 aufgestellt und für zwei Jahre geplant, ist am 15. März 2028 noch befreit. -/
example : containerBefreit ⟨2027, 1, 1⟩ ⟨2026, 3, 15⟩ ⟨2028, 3, 15⟩ true true = ja := by decide

/-- Beispiel: Auf fünf Jahre geplant, ist die Befreiung nicht gegeben. -/
example : containerBefreit ⟨2027, 1, 1⟩ ⟨2026, 3, 15⟩ ⟨2031, 3, 15⟩ true true = nein := by decide

/-- Beispiel (Klemmregel): aufgestellt am 29. Februar 2024 endet die Zwei-Jahres-Frist am 28. Februar 2026. -/
example : containerBefreit ⟨2025, 1, 1⟩ ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩ true true = ja := by decide

example : containerBefreit ⟨2025, 1, 1⟩ ⟨2024, 2, 29⟩ ⟨2026, 3, 1⟩ true true = nein := by decide

/-- Beispiel: Vor der Aufstellung und außerhalb des Baulands gibt das Modell keinen Befund. -/
example : containerBefreit ⟨2026, 1, 1⟩ ⟨2026, 3, 15⟩ ⟨2028, 3, 15⟩ true true = offen := by decide

example : containerBefreit ⟨2027, 1, 1⟩ ⟨2026, 3, 15⟩ ⟨2028, 3, 15⟩ true false = offen := by decide

/-- Beispiel: Grünland mit Einzelbewilligung bleibt offen, Bauland ist zulässig. -/
example : raumordnungZulaessig ⟨2027, 1, 1⟩ true .gruenlandNeu = offen ∧ raumordnungZulaessig ⟨2027, 1, 1⟩ true .bauland = ja :=
  ⟨by decide, by decide⟩

/-- Beispiel: Außerhalb der Geltung gibt die Maßgabe keine Verbotsaussage, sondern `offen`. -/
example : raumordnungZulaessig ⟨2030, 1, 1⟩ true .bauland = offen := by decide

/-- Beispiel (§ 5): Die Novelle trat am 9. Februar 2024 in Kraft. -/
example : novelle = ⟨2024, 2, 9⟩ := by decide

/-- Beispiel (§ 4): am 28. Februar 2022 noch nicht in Geltung, ab dem 1. März 2022 schon. -/
example : gilt ⟨2022, 2, 28⟩ = nein ∧ gilt ⟨2022, 3, 1⟩ = ja := by decide

/-- Beispiel (§ 2 Z 3): Bestand im Grünland nur mit Aufenthaltsräumen. -/
example : raumordnungZulaessig ⟨2027, 1, 1⟩ true (.gruenlandBestand true) = ja ∧
    raumordnungZulaessig ⟨2027, 1, 1⟩ true (.gruenlandBestand false) = offen := by decide

/-- Beispiel (§ 3 Abs 1): Alle drei Tatsachen müssen vorliegen. -/
example : bestandBaubewilligungFrei ⟨2027, 1, 1⟩ true true true = ja ∧
    bestandBaubewilligungFrei ⟨2027, 1, 1⟩ false true true = offen ∧
    bestandBaubewilligungFrei ⟨2027, 1, 1⟩ true false true = offen ∧
    bestandBaubewilligungFrei ⟨2027, 1, 1⟩ true true false = offen := by decide

/-- Beispiel (§ 3 Abs 2): Der Tag der Aufstellung und der Tag des geplanten Abbaus zählen mit, auch wenn beide derselbe sind. -/
example : containerBefreit ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ ⟨2028, 3, 15⟩ true true = ja ∧
    containerBefreit ⟨2028, 3, 15⟩ ⟨2026, 3, 15⟩ ⟨2028, 3, 15⟩ true true = ja ∧
    containerBefreit ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ true true = ja := by decide

/-- Beispiel (§ 3 Abs 3): Fehlt allein der Schallschutz, ist den Anforderungen nicht entsprochen. -/
example : bautechnikBestandEntspricht ⟨2027, 1, 1⟩ ja ja ja ja nein = nein := by decide

end AustrianLawLean.SbgFluechtUnterkG.Gesetz
