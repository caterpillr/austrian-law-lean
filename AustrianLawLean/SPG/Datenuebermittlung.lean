import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wem darf die Polizei meine Daten weitergeben? (§ 56 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 56 (`NOR40271216`) in Kraft ab 1. September 2025.

* **Nur in den Fällen des Gesetzes:** Etwa mit Ihrer Einwilligung, an andere Behörden, die die Daten für ihre Aufgabe brauchen, oder zum Schutz gefährdeter Menschen.
* **Einwilligung widerrufen:** Das geht jederzeit. Danach dürfen die Daten nicht weiter verarbeitet werden.
* **Nach einem Betretungsverbot:** Beratungsstellen bekommen die Dokumentation. Ist ein Kind gefährdet, erfährt zum Beispiel der Kindergarten Namen und Dauer.
* **Fußball:** ÖFB und Bundesliga bekommen Daten über Gewalttäter, damit sie ein Stadionverbot prüfen können.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach § 56 SPG. Beim OGH und beim VwGH gab es keine Treffer. Die zwei Treffer beim VfGH (G3063/2023 und G590/2023) betreffen das Betretungsverbot (`SPG/Betretungsverbot`).

## Befunde

* **Fußballdaten: sechs Monate oder zwei Jahre** (`spg_fussball_loeschen`): Kommt binnen sechs Monaten kein Stadionverbot, müssen die Verbände löschen. Sonst löschen sie mit dem Ende des Verbots, spätestens nach zwei Jahren.
* **Der Betroffene erfährt es** (`spg_uebermitteln_fussball`): Von der Weitergabe an die Fußballverbände muss ihn die Behörde schriftlich verständigen.
* **Schule und Kindergarten erfahren wenig** (`spg_uebermitteln_kind`): Namen von Gefährder und Kind, Dauer des Verbots und seine Aufhebung, aber nicht den Vorfall.

## Auslegung

* **Fristen beim Fußball:** Das Modell zählt den letzten Tag noch zur erlaubten Zeit. Sechs Monate und zwei Jahre laufen ab der Übermittlung.
* **Widerruf:** Er wirkt nach dem Modell ab seinem Tag. Ob andere Gründe die Weitergabe weiter tragen, ist getrennt zu prüfen.
* **Lebenswichtige Interessen:** Z 5 nennt nicht nur Interessen des Betroffenen, sondern die „eines Menschen“.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Alle Bestimmungen zusammen gelten so seit 1. September 2025; für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p56/abs1/s1: Verweis auf das Polizeikooperationsgesetz für die internationale Amtshilfe.
* @nicht-modelliert p56/abs3: Vorgehen bei unrichtigen übermittelten Daten nach § 37 DSG.
* @nicht-modelliert p56/abs5/s1/satz1: Anhörung des Datenschutzrates vor dem Vertrag.
* @nicht-modelliert p56/abs5/s1/satz5: Kontrolle der Fußballverbände durch die Sicherheitsbehörden.
* Beschwerde an die Datenschutzbehörde (§ 90 SPG); siehe `SPG.Beschwerde`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 56 SPG | `spg_uebermitteln`, `spg_uebermitteln_kind`, `spg_uebermitteln_fussball`, `spg_fussball_vertrag`, `spg_fussball_loeschen`, `spg_fussball_sperre`

namespace AustrianLawLean.SPG.Datenuebermittlung

open Grundlagen (Datum)
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- An wen oder wofür die Polizei die Daten weitergibt. -/
inductive Weitergabe where
  /-- Mit Einwilligung des Betroffenen. `besondereDaten`: zum Beispiel über Gesundheit oder Religion. -/
  | einwilligung (ausdruecklich besondereDaten widerrufen : Bool)
  /-- An eine inländische Behörde. `sicherheitsbehoerde`: Der Empfänger ist selbst eine. `umgehtRedaktionsgeheimnis`: Hinweise, dass der Schutz des Redaktionsgeheimnisses umgangen würde. -/
  | behoerde (gesetzlichVorgesehen : Bool) (wesentlichFuerAufgabe : Wertung) (sicherheitsbehoerde : Bool) (umgehtRedaktionsgeheimnis : Wertung)
  /-- An Interventionsstellen (Gewaltschutzzentren) und Beratungsstellen für Gewaltprävention. -/
  | beratungsstelle (fuerSchutzOderBeratung : Wertung)
  /-- An einen Menschen, der durch einen gefährlichen Angriff bedroht ist, über Art und Umfang der Bedrohung. -/
  | bedrohter (fuerKenntnisNoetig : Wertung)
  | lebenswichtigesInteresse (erforderlich : Wertung)
  /-- Durch Medien oder eigene Veröffentlichung. `voraussetzungen71`: Die Voraussetzungen des § 71 Abs 3 Z 1 liegen vor. -/
  | veroeffentlichung (voraussetzungen71 : Wertung)
  | forschungUndStatistik
  /-- An Teilnehmer einer Fallkonferenz. `nach22Abs2`: Es ist eine sicherheitspolizeiliche Fallkonferenz nach § 22 Abs 2. -/
  | fallkonferenz (nach22Abs2 : Wertung)
  /-- An andere, zum Beispiel an Nachbarn oder den Arbeitgeber. -/
  | andere
  deriving DecidableEq, Repr

/-- § 56 Abs 1 und 4: Darf die Polizei die Daten so weitergeben?
    * @key p56/abs1/satz1
    * @key p56/abs1/z1
    * @key p56/abs1/z2
    * @key p56/abs1/z3
    * @key p56/abs1/z4
    * @key p56/abs1/z5
    * @key p56/abs1/z6
    * @key p56/abs1/z7
    * @key p56/abs1/z9/satz1
    * @key p56/abs4 -/
def Weitergabe.erlaubt : Weitergabe → Wertung
  | .einwilligung a b w => ofBool ((a || !b) && !w)
  | .behoerde g w s r => und (oder (ofBool g) w) (oder (ofBool s) (nicht r))
  | .beratungsstelle w | .bedrohter w | .lebenswichtigesInteresse w | .veroeffentlichung w | .fallkonferenz w => w
  | .forschungUndStatistik => ja
  | .andere => nein

/-- § 56 Abs 1 Z 9 Satz 2: Muss die Polizei die Empfänger informieren, dass sie die Daten vertraulich behandeln müssen? Unterbleibt es, sagt das Gesetz nicht, dass die Weitergabe unzulässig war. Für andere Empfänger nennt es diese Pflicht nicht.
    * @key p56/abs1/z9/satz2 -/
def Weitergabe.vertraulichkeitMitteilen : Weitergabe → Wertung
  | .fallkonferenz w => w
  | _ => offen

/-- Was bei einem Betretungsverbot mitgeteilt werden kann. -/
inductive Angabe where
  | nameGefaehrder
  | nameKind
  | dauer
  | aufhebung
  /-- Was passiert ist. -/
  | vorfall
  deriving DecidableEq, Repr

/-- § 56 Abs 1 Z 8: Darf die Polizei das jemandem mitteilen, der den gefährdeten Menschen betreut, zum Beispiel der Schule? `regelmaessigInObhut`: Der Gefährdete ist regelmäßig in dessen Obhut.
    * @key p56/abs1/z8/satz1
    * @key p56/abs1/z8/satz2 -/
def anBetreuer (betretungsverbot minderjaehrig regelmaessigInObhut : Bool) (a : Angabe) : Bool :=
  betretungsverbot && minderjaehrig && regelmaessigInObhut && a != .vorfall

/-- Welche Tat bei einem Fußballspiel begangen wurde. -/
inductive Tat where
  /-- Gefährlicher Angriff gegen Leben, Gesundheit oder Eigentum mit Gewalt. -/
  | gewalt
  | verbotsgesetz
  /-- § 283 StGB. -/
  | verhetzung
  /-- Zum Beispiel ein Platzsturm ohne Gewalt. -/
  | andere
  deriving DecidableEq, Repr

/-- § 56 Abs 5: Wozu sich die Verbände vertraglich verpflichtet haben. -/
structure Vertrag where
  nurFuerDenZweck : Bool
  gesichert : Bool
  loeschen : Bool
  protokollieren : Bool
  kontrolleZulassen : Bool
  deriving DecidableEq, Repr

/-- § 56 Abs 5 Satz 1: Genügt der Vertrag mit ÖFB und Bundesliga? Alle fünf Pflichten müssen darin stehen.
    * @key p56/abs5/satz1
    * @key p56/abs5/z1
    * @key p56/abs5/z2
    * @key p56/abs5/z3
    * @key p56/abs5/z4
    * @key p56/abs5/z5 -/
def Vertrag.genuegt (v : Vertrag) : Bool := v.nurFuerDenZweck && v.gesichert && v.loeschen && v.protokollieren && v.kontrolleZulassen

/-- § 56 Abs 5 letzter Satz: Ab diesem Tag darf die Behörde nach einem Vertragsbruch wieder Daten schicken.
    * @key p56/abs5/s1/satz6 -/
def wiederAb (festgestellt : Datum) : Datum := plusTage (plusJahre festgestellt 3) 1

/-- § 56 Abs 1 Z 3a: Darf die Behörde an ÖFB und Bundesliga übermitteln? `grossveranstaltung`: im Zusammenhang mit einer Fußballsportgroßveranstaltung. `vertragsbruch`: Tag, an dem zuletzt ein Vertragsbruch des Empfängers festgestellt wurde.
    * @key p56/abs1/z3a/satz1 -/
def darfAnFussballverband (t : Tat) (grossveranstaltung : Bool) (v : Vertrag) (vertragsbruch : Option Datum) (tag : Datum) : Bool :=
  t != .andere && grossveranstaltung && v.genuegt && match vertragsbruch with
    | some d => le (wiederAb d) tag
    | none => true

/-- § 56 Abs 1 Z 3a Satz 2: Was die Verbände bekommen. -/
inductive FussballAngabe where
  /-- Name, Geburtsdatum, Anschrift. -/
  | person
  /-- Grund und maßgebliche Umstände des Einschreitens. -/
  | anlass
  /-- Wie das Strafverfahren ausgegangen ist, soweit bekannt. -/
  | verfahrensausgang
  | bilder
  /-- Zum Beispiel frühere Vorfälle ohne Bezug zum Fußball. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 56 Abs 1 Z 3a Satz 2: Darf die Behörde diese Angabe an die Verbände weitergeben? Bilder nur auf begründete Nachfrage.
    * @key p56/abs1/z3a/satz2 -/
def FussballAngabe.erlaubt (begruendeteNachfrage : Bool) : FussballAngabe → Bool
  | .person | .anlass | .verfahrensausgang => true
  | .bilder => begruendeteNachfrage
  | .anderes => false

/-- § 56 Abs 5: Muss der Betroffene schriftlich verständigt werden? `anFussballverband`: Daten gingen nach Abs 1 Z 3a an die Verbände.
    * @key p56/abs5/s1/satz4 -/
def mussVerstaendigen (anFussballverband : Bool) : Option Bool := if anFussballverband then some true else none

/-- § 56 Abs 5: Letzter Tag, an dem die Verbände die Daten noch haben dürfen. `verbot`: Tag, an dem ein Stadionverbot verhängt wurde, und sein Ende.
    * @key p56/abs5/s1/satz2
    * @key p56/abs5/s1/satz3 -/
def letzterTag (uebermittelt : Datum) (verbot : Option (Datum × Datum)) : Datum :=
  let halb := plusMonate uebermittelt 6
  let zwei := plusJahre uebermittelt 2
  match verbot with
  | some (verhaengt, ende) => if le verhaengt halb then (if le ende zwei then ende else zwei) else halb
  | none => halb

/-- Wem die Polizei Daten geben darf. -/
theorem spg_uebermitteln :
    (Weitergabe.einwilligung false false false).erlaubt = ja ∧ (Weitergabe.einwilligung false true false).erlaubt = nein ∧ (Weitergabe.einwilligung true true false).erlaubt = ja ∧ (Weitergabe.einwilligung true true true).erlaubt = nein ∧
    (Weitergabe.behoerde true nein false nein).erlaubt = ja ∧ (Weitergabe.behoerde false ja false nein).erlaubt = ja ∧ (Weitergabe.behoerde false nein false nein).erlaubt = nein ∧ (Weitergabe.behoerde true nein false ja).erlaubt = nein ∧
    (Weitergabe.behoerde true nein true ja).erlaubt = ja ∧ (Weitergabe.beratungsstelle ja).erlaubt = ja ∧ (Weitergabe.beratungsstelle nein).erlaubt = nein ∧ (Weitergabe.bedrohter ja).erlaubt = ja ∧ (Weitergabe.bedrohter offen).erlaubt = offen ∧
    (Weitergabe.lebenswichtigesInteresse ja).erlaubt = ja ∧ (Weitergabe.lebenswichtigesInteresse nein).erlaubt = nein ∧ (Weitergabe.veroeffentlichung ja).erlaubt = ja ∧ (Weitergabe.veroeffentlichung nein).erlaubt = nein ∧
    Weitergabe.forschungUndStatistik.erlaubt = ja ∧ (Weitergabe.fallkonferenz ja).erlaubt = ja ∧ (Weitergabe.fallkonferenz nein).erlaubt = nein ∧ (Weitergabe.fallkonferenz ja).vertraulichkeitMitteilen = ja ∧ (Weitergabe.bedrohter ja).vertraulichkeitMitteilen = offen ∧ Weitergabe.andere.erlaubt = nein := by
  decide

/-- Befund: Schule oder Kindergarten erfahren Namen und Dauer, nicht den Vorfall. -/
theorem spg_uebermitteln_kind :
    anBetreuer true true true .nameGefaehrder = true ∧ anBetreuer true true true .nameKind = true ∧ anBetreuer true true true .dauer = true ∧ anBetreuer true true true .aufhebung = true ∧ anBetreuer true true true .vorfall = false ∧
    anBetreuer false true true .dauer = false ∧ anBetreuer true false true .dauer = false ∧ anBetreuer true true false .dauer = false := by
  decide

/-- Befund: An die Fußballverbände nur nach Gewalt, Verbotsgesetz oder Verhetzung; Bilder nur auf begründete Nachfrage. Der Betroffene wird verständigt. -/
theorem spg_uebermitteln_fussball :
    let v : Vertrag := ⟨true, true, true, true, true⟩
    darfAnFussballverband .gewalt true v none ⟨2026, 9, 1⟩ = true ∧ darfAnFussballverband .verbotsgesetz true v none ⟨2026, 9, 1⟩ = true ∧ darfAnFussballverband .verhetzung true v none ⟨2026, 9, 1⟩ = true ∧
    darfAnFussballverband .andere true v none ⟨2026, 9, 1⟩ = false ∧ darfAnFussballverband .gewalt false v none ⟨2026, 9, 1⟩ = false ∧ darfAnFussballverband .gewalt true { v with loeschen := false } none ⟨2026, 9, 1⟩ = false ∧
    FussballAngabe.person.erlaubt false = true ∧ FussballAngabe.anlass.erlaubt false = true ∧ FussballAngabe.verfahrensausgang.erlaubt false = true ∧ FussballAngabe.bilder.erlaubt false = false ∧ FussballAngabe.bilder.erlaubt true = true ∧
    FussballAngabe.anderes.erlaubt true = false ∧ mussVerstaendigen true = some true ∧ mussVerstaendigen false = none := by
  decide +kernel

/-- Fehlt eine der fünf vertraglichen Pflichten, bekommen die Verbände nichts. -/
theorem spg_fussball_vertrag :
    Vertrag.genuegt ⟨true, true, true, true, true⟩ = true ∧ Vertrag.genuegt ⟨false, true, true, true, true⟩ = false ∧ Vertrag.genuegt ⟨true, false, true, true, true⟩ = false ∧ Vertrag.genuegt ⟨true, true, false, true, true⟩ = false ∧
    Vertrag.genuegt ⟨true, true, true, false, true⟩ = false ∧ Vertrag.genuegt ⟨true, true, true, true, false⟩ = false := by
  decide

/-- Befund: Ohne Stadionverbot nach sechs Monaten löschen, sonst mit dem Ende des Verbots, spätestens nach zwei Jahren. -/
theorem spg_fussball_loeschen :
    letzterTag ⟨2026, 3, 1⟩ none = ⟨2026, 9, 1⟩ ∧ letzterTag ⟨2026, 3, 1⟩ (some (⟨2026, 4, 1⟩, ⟨2027, 4, 1⟩)) = ⟨2027, 4, 1⟩ ∧ letzterTag ⟨2026, 3, 1⟩ (some (⟨2026, 4, 1⟩, ⟨2030, 4, 1⟩)) = ⟨2028, 3, 1⟩ ∧
    letzterTag ⟨2026, 3, 1⟩ (some (⟨2026, 9, 1⟩, ⟨2027, 4, 1⟩)) = ⟨2027, 4, 1⟩ ∧ letzterTag ⟨2026, 3, 1⟩ (some (⟨2026, 9, 2⟩, ⟨2027, 4, 1⟩)) = ⟨2026, 9, 1⟩ := by
  decide +kernel

/-- Bricht ein Verband den Vertrag, bekommt er drei Jahre lang nichts. -/
theorem spg_fussball_sperre :
    let v : Vertrag := ⟨true, true, true, true, true⟩
    darfAnFussballverband .gewalt true v (some ⟨2026, 9, 1⟩) ⟨2029, 9, 1⟩ = false ∧ darfAnFussballverband .gewalt true v (some ⟨2026, 9, 1⟩) ⟨2029, 9, 2⟩ = true := by
  decide +kernel

end AustrianLawLean.SPG.Datenuebermittlung
