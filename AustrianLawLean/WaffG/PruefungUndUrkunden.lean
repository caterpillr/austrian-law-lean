import AustrianLawLean.WaffG.Besitzverbot
import AustrianLawLean.Grundlagen.Fristende

/-!
# Psychologisches Gutachten, Entziehung und verlorene Papiere (§§ 41 bis 41e, 44b, 47 Abs 4 und 4a WaffG)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026. § 41 (`NOR40271921`), § 41a (`NOR40271922`), § 41b (`NOR40271923`), § 41c (`NOR40271926`), § 41d (`NOR40271927`), § 41e (`NOR40271928`), § 44b (`NOR40271932`), § 47 (`NOR40271946`) in Kraft ab 28. April 2026.

* **Gutachten:** Wer eine Waffenbesitzkarte oder einen Waffenpass will und keine gültige Jagdkarte hat, braucht ein klinisch-psychologisches Gutachten. Ein gutes reicht fünf Jahre auch für weitere Anträge.
* **Schlechtes Ergebnis:** Der Gutachter meldet es der Behörde. Ein Gutachten, das innerhalb der nächsten zwölf Monate erstellt wird, zählt nie. Ist auch ein späteres schlecht, gibt es zehn Jahre lang kein Papier. Ob ein zweites schlechtes schon in den zwölf Monaten so lange sperrt, ist offen.
* **Papier entzogen:** Binnen zwei Wochen ab Rechtskraft sind Papier und Schusswaffen abzuliefern. Die Waffen kann man auch einem Berechtigten geben.
* **Papier mitnehmen:** Beim Führen und beim Transport muss es dabei sein. Ist es verloren oder gestohlen, ersetzt es eine Bestätigung über die Anzeige.

Ob jemand verlässlich ist, wann überprüft und wann entzogen wird (§§ 8, 41a Abs 1 und 3), rechnet `WaffG.Verlaesslichkeit`. Aus § 47 rechnet dieses Modul nur Abs 4 und 4a.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH, des VfGH und der Landesverwaltungsgerichte nach §§ 41 bis 41e WaffG und nach dem früheren § 25. Die Regeln standen bis 27. April 2026 in § 8 Abs 7 und § 25.

* **VwGH Ra 2024/03/0017** (`ECLI:AT:VWGH:2025:RA2024030017.L02`): Das Gutachten ist »zwingende Voraussetzung«. Fehlt es, weist die Behörde den Antrag ab.
* **VwGH 2010/03/0058** (Dokumentnummer `JWR_2010030058_20111021X04`): Bei Menschen mit Dienstwaffe darf die Behörde nicht von sich aus nach Bedenken suchen. Es müssen schon Anhaltspunkte da sein.
* **LVwG Niederösterreich LVwG-AV-123/001-2026** (`ECLI:AT:LVWGNI:2026:LVwG.AV.123.001.2026`): Bei Gefahr im Verzug sollen die Waffen »dem bisherigen Inhaber unverzüglich entzogen werden«. Danach kann er sie nicht mehr selbst verkaufen und einem Käufer übergeben lassen (zu § 25 alte Fassung).
* **LVwG Niederösterreich LVwG-AV-1653/001-2026** (`ECLI:AT:LVWGNI:2026:LVwG.AV.1653.001.2026`): Wer sein Papier während des Verfahrens freiwillig zurückgibt und ausdrücklich darauf verzichtet, dem kann es nicht mehr entzogen werden.
* **LVwG Niederösterreich LVwG-AV-1054/001-2026** (`ECLI:AT:LVWGNI:2026:LVwG.AV.1054.001.2026`): Ein gutes Gutachten hilft nicht gegen den Entzug wegen schlechter Verwahrung. Es »beantwortet jedoch eine andere Frage«.
* **VfGH E 2275/2025** (`ECLI:AT:VFGH:2026:E2275.2025`): Der Gesetzgeber darf es strenger behandeln, wenn jemand bei der Überprüfung nicht mitwirkt, als wenn er eine Waffe geringfügig schlecht verwahrt. Der VfGH hat die Behandlung der Beschwerde abgelehnt.

## Befunde

* **Mit Jagdkarte kein Gutachten** (`waffg_gutachten`), auch nicht für mehr Plätze.
* **Alle fünf Jahre überprüft, aber nicht jedes Mal zum Psychologen** (`waffg_ueberpruefung_gutachten`): Bei der Überprüfung darf die Behörde ein Gutachten nur bei bestimmten Bedenken verlangen. Läuft die erste, auf fünf Jahre befristete Karte ab, braucht man für die neue ein Gutachten, wenn das alte älter als fünf Jahre ist.
* **Zweimal durchgefallen** (`waffg_gutachten_sperre`): Dann ist zehn Jahre lang Schluss, auch mit einem guten dritten Gutachten. So sagt es der Ausschussbericht 2025 (AB 204 BlgNR XXVIII. GP). Kam das zweite schon in den zwölf Monaten nach dem ersten, ist es offen.
* **Entzogene Karte, gültige Jagdkarte** (`waffg_entziehung_abliefern`): Gewehre der Kategorie C darf man dann behalten, muss das der Behörde aber nachweisen.
* **Der Erlös gehört dem früheren Besitzer** (`waffg_entziehung_sicherstellen`): Abgelieferte Waffen werden versteigert oder verkauft.
* **Die Jagdkarte fällt nicht unter § 41c** (`waffg_papier_mitnehmen`), weil sie nicht nach dem Waffengesetz ausgestellt ist. Ob man sie mithaben muss, steht im Jagdgesetz des Landes.

## Auslegung

* **Zweites schlechtes Gutachten in den zwölf Monaten:** Die Behörde darf es „in einem Verfahren zur Prüfung der Verlässlichkeit nicht verwerten“. Ob es trotzdem für die Sperre von zehn Jahren zählt, sagt das Gesetz nicht. Das Modell sagt `offen`.
* **Zwölf Monate, fünf und zehn Jahre:** Das sind keine Fristen für eine Handlung. Das Modell zählt Kalendertage ohne Verschiebung auf den nächsten Werktag. Bei den fünf Jahren zählt es bis zum Tag des Antrags; ob der Tag der Ausstellung zählt, sagt das Gesetz nicht.
* **Vierzehn Tage „gerechnet vom Tag der Anzeige an“:** Zählt der Tag der Anzeige mit, endet die Frist einen Tag früher. Für den letzten Tag sagt das Modell `offen`.
* **Ersatzdokument spät beantragt:** Mit dem Antrag gilt die Bestätigung bis zur Erledigung. Ob ein Antrag nach Ablauf der 14 Tage sie wieder aufleben lässt, sagt § 41c nicht. Das Modell sagt `offen`.
* **Verdacht trotz Jagdkarte:** Ob die Behörde bei der Überprüfung auch von einem Jäger ein Gutachten verlangen darf, sagt § 41a nicht ausdrücklich. Das Modell unterscheidet hier nicht nach der Jagdkarte.
* **Jagdkarte entzogen:** § 41b gilt nach dem Ausschussbericht nur, wenn die Waffenbehörde entzieht. Für die Jagdkarte gilt § 35 Abs 4 mit drei Monaten, siehe `WaffG.GewehreKategorieC`.
* **Gestohlen:** § 41e nennt nur „verlorene, abgelieferte oder eingezogene“ Dokumente. § 41c Abs 2 spricht auch bei der Entfremdung vom Ersatzdokument. Das Modell gibt es deshalb auch dann.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung ab 28. April 2026 wieder. Neu sind die Sperre von zehn Jahren schon nach dem zweiten schlechten Gutachten und zwölf statt sechs Monate Wartezeit. Für Anträge zwischen 1. Juni 2025 und 28. April 2026 verlangt § 58 Abs 30a ein Gutachten bis zur nächsten Überprüfung.

## Nicht modelliert

* Wer Gutachter sein darf und wie das Gutachten abläuft (§ 41 Abs 4 und Verordnung).
* Die Ergebnisse der Stellung beim Bundesheer, die Antragsteller beibringen müssen (§ 58 Abs 38); siehe `WaffG.AlteWaffenBehalten`.
* Die Übergangsregeln des § 58; siehe `WaffG.AlteWaffenBehalten`.
* Strafen (§ 51); siehe `WaffG.Strafen`.

@nicht-modelliert p41/abs1/satz1: Prüfung der Verlässlichkeit, siehe Verlaesslichkeit
@nicht-modelliert p41/abs1/satz3: Angabe des Gutachters im Antrag
@nicht-modelliert p41/abs3/satz1: Meldung des Gutachters an die Behörde
@nicht-modelliert p41/abs3/satz4: Verständigung der Jagdbehörde
@nicht-modelliert p41/abs4: Verordnung und Liste der Gutachter
@nicht-modelliert p41a/abs1: gerechnet in Verlaesslichkeit
@nicht-modelliert p41a/abs2/satz1: gerechnet in Verlaesslichkeit
@nicht-modelliert p41a/abs3: gerechnet in Verlaesslichkeit
@nicht-modelliert p41c/abs2/satz1: Ausstellung der Bestätigung
@nicht-modelliert p41c/abs3: Verständigung zwischen Behörden
@nicht-modelliert p41d/abs1/satz2: Einziehung durch die Behörde
@nicht-modelliert p41d/abs3/satz3: Einziehung durch die Behörde
@nicht-modelliert p41e/abs2: Gebühren und Kennzeichnung
@nicht-modelliert p44b: Gestaltung der Dokumente und Datenverarbeitung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 41 bis 41e, 44b, 47 (Abs 4, 4a) WaffG, VwGH Ra 2024/03/0017, 2010/03/0058, VfGH E 2275/2025, LVwG Niederösterreich AV-123/001-2026, AV-1653/001-2026, AV-1054/001-2026 | `waffg_gutachten`, `waffg_gutachten_dienst`, `waffg_gutachten_sperre`, `waffg_ueberpruefung_gutachten`, `waffg_entziehung_abliefern`, `waffg_entziehung_sicherstellen`, `waffg_papier_mitnehmen`, `waffg_papier_verloren`, `waffg_papier_unlesbar`

namespace AustrianLawLean.WaffG.PruefungUndUrkunden

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Grundlagen.Fristende (rechtzeitigAvgOderArt5)

/-! ### Psychologisches Gutachten (§ 41, § 47 Abs 4 und 4a) -/

/-- Warum § 41 für jemanden nur gilt, wenn etwas gegen seine Verlässlichkeit spricht (§ 47 Abs 4 und 4a). -/
inductive Sonderstellung where
  | keine
  /-- Eine Gebietskörperschaft hat ihm im Dienstverhältnis eine Schusswaffe der Kategorie B als Dienstwaffe zugeteilt, oder er hat ein anerkanntes waffenrechtliches Dokument aus einer völkerrechtlichen Vereinbarung. -/
  | dienstwaffe
  /-- Das Bundesheer bestätigt eine bestandene psychologische Testung. `imDienstverhaeltnis`: Er steht beim Antrag im aufrechten Dienstverhältnis zum Bundesheer. -/
  | heerestestung (am : Datum) (imDienstverhaeltnis : Bool)
  deriving DecidableEq, Repr

/-- § 47 Abs 4 und 4a: Hilft die Sonderstellung beim Antrag an diesem Tag?
    * @key p47/abs4
    * @key p47/abs4a/satz1
    * @key p47/abs4a/satz2 -/
def Sonderstellung.hilft (antragAm : Datum) : Sonderstellung → Bool
  | .keine => false
  | .dienstwaffe => true
  | .heerestestung am imDienst => imDienst || Datum.le antragAm (am.plusMonate 60)

/-- Antrag auf eine Waffenbesitzkarte oder einen Waffenpass. -/
structure Antrag where
  am : Datum
  /-- Gültige Jagdkarte. -/
  jagdkarte : Bool
  /-- Tag des letzten Gutachtens mit gutem Ergebnis. -/
  letztesGutes : Option Datum
  /-- Es geht nur um mehr Plätze für Schusswaffen (§ 23). -/
  nurMehrPlaetze : Bool
  sonderstellung : Sonderstellung
  /-- Anhaltspunkte sprechen dafür, dass er aus einem Grund des § 8 Abs 2 nicht verlässlich ist oder mit Waffen unvorsichtig umgeht. -/
  anhaltspunkte : Wertung
  deriving DecidableEq, Repr

/-- § 41 Abs 1 und 2: Braucht man für den Antrag ein psychologisches Gutachten?
    * @key p41/abs1/satz2
    * @key p41/abs2/satz1
    * @key p41/abs2/z1
    * @key p41/abs2/z2 -/
def Antrag.gutachtenNoetig (a : Antrag) : Wertung :=
  if a.jagdkarte || a.nurMehrPlaetze || a.letztesGutes.any (fun g => Datum.le a.am (g.plusMonate 60)) then nein
  else if a.sonderstellung.hilft a.am then a.anhaltspunkte
  else ja

/-- § 41 Abs 3 Satz 2: Darf die Behörde ein neues Gutachten verwerten? Nicht in den zwölf Monaten nach einem schlechten.
    * @key p41/abs3/satz2 -/
def verwertbar (schlechtes neues : Datum) : Bool := Datum.lt (schlechtes.plusMonate 12) neues

/-- § 41 Abs 3 Satz 3: Ist wegen zweier gemeldeter schlechter Gutachten jede Ausstellung gesperrt? Zehn Jahre ab dem zweiten.
    Kam das zweite schon in den zwölf Monaten nach dem ersten, ist es `offen` (siehe „Auslegung“).
    * @key p41/abs3/satz3 -/
def gesperrt (erstes zweites heute : Datum) : Wertung :=
  if Datum.lt (zweites.plusMonate 120) heute then nein else if verwertbar erstes zweites then ja else offen

/-- Worauf ein Verdacht der Behörde bei jemandem beruht, der schon ein Papier hat. -/
inductive Verdacht where
  /-- Ein Grund des § 8 Abs 2, etwa Alkoholkrankheit, Sucht oder psychische Krankheit. -/
  | krankheitOderSucht
  /-- Er könnte unter psychischer Belastung unvorsichtig mit Waffen umgehen. -/
  | unvorsichtig
  /-- Etwas anderes, etwa eine Verurteilung oder schlechte Verwahrung. -/
  | anderer
  /-- Kein Verdacht, nur die Überprüfung alle fünf Jahre. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 41a Abs 2: Darf die Behörde bei einer Überprüfung ein Gutachten nach § 41 verlangen?
    * @key p41a/abs2/satz2 -/
def Verdacht.gutachtenVerlangen : Verdacht → Bool
  | .krankheitOderSucht | .unvorsichtig => true
  | .anderer | .keiner => false

/-! ### Nach der Entziehung (§ 41b) -/

/-- Lage nach der Entziehung eines Papiers, das zum Besitz von Schusswaffen berechtigt. -/
structure Entziehung where
  /-- Die Waffenbehörde hat entzogen. Entzieht die Jagdbehörde die Jagdkarte, gilt § 35 Abs 4, siehe `GewehreKategorieC.nochErlaubt`. -/
  durchWaffenbehoerde : Bool
  /-- Tag, an dem die Entziehung rechtskräftig wurde. -/
  rechtskraft : Option Datum
  /-- Nachgewiesen: Er hat die Waffe jemandem gegeben, der sie erwerben darf. -/
  weitergegeben : Bool
  /-- Nachgewiesen: Er darf die Waffe weiter besitzen, etwa ein Gewehr der Kategorie C mit gültiger Jagdkarte. -/
  weiterBerechtigt : Bool
  /-- Es besteht Gefahr im Verzug. -/
  gefahrImVerzug : Wertung
  deriving DecidableEq, Repr

/-- § 41b Abs 1: Muss er die Waffe der Behörde abliefern?
    * @key p41b/abs1 -/
def Entziehung.waffeAbliefern (e : Entziehung) : Bool := e.durchWaffenbehoerde && e.rechtskraft.isSome && !e.weitergegeben && !e.weiterBerechtigt

/-- § 41b Abs 1: Sind die zwei Wochen ab Rechtskraft eingehalten? Die Papiere selbst sind immer abzuliefern. -/
def abliefernRechtzeitig (rechtskraft am : Datum) : Wertung := rechtzeitigAvgOderArt5 (rechtskraft.plusTage 14) am

/-- § 41b Abs 2: Muss die Behörde die noch nicht abgelieferte Waffe sicherstellen?
    * @key p41b/abs2/satz1
    * @key p41b/abs2/z1
    * @key p41b/abs2/z2 -/
def Entziehung.sicherstellen (e : Entziehung) (heute : Datum) : Wertung :=
  if !e.durchWaffenbehoerde || e.weitergegeben then nein
  else oder e.gefahrImVerzug (match e.rechtskraft with
    | none => nein
    | some r => und (ofBool e.waffeAbliefern) (nicht (abliefernRechtzeitig r heute)))

/-- Was mit einer Waffe geschieht, die bei der Behörde ist. -/
inductive Weiteres where
  | behoerdeWartetAufRechtskraft
  /-- Versteigerung oder Verkauf durch einen Händler. Der frühere Besitzer bekommt den Erlös. -/
  | verkaufErloesAnBesitzer
  deriving DecidableEq, Repr

/-- § 41b Abs 3: Wie geht es mit der abgelieferten oder sichergestellten Waffe weiter?
    * @key p41b/abs3/satz1
    * @key p41b/abs3/satz2 -/
def beiDerBehoerde (rechtskraeftig : Bool) : Weiteres := if rechtskraeftig then .verkaufErloesAnBesitzer else .behoerdeWartetAufRechtskraft

/-! ### Papiere mitnehmen, verlieren, erneuern (§§ 41c bis 41e) -/

/-- Was jemand mit der Waffe tut. -/
inductive Umgang where
  | zuHause
  /-- Führen (§ 7 Abs 1). -/
  | fuehrt
  /-- Transport ungeladen im geschlossenen Behältnis (§ 7 Abs 3). -/
  | transportiert
  deriving DecidableEq, Repr

/-- § 41c Abs 1: Muss er sein Papier mithaben? `nurDamit`: Er darf die Waffe nur wegen eines Papiers nach dem Waffengesetz haben. Eine Jagdkarte ist keines.
    * @key p41c/abs1 -/
def papierMitnehmen (nurDamit : Bool) (u : Umgang) : Bool := nurDamit && u != .zuHause

/-- Antrag auf ein Ersatzdokument. -/
inductive Ersatzantrag where
  | keiner
  | laeuft (gestelltAm : Datum)
  /-- Rechtskräftig erledigt. -/
  | erledigt (gestelltAm erledigtAm : Datum)
  deriving DecidableEq, Repr

/-- § 41c Abs 2, § 41d Abs 2: Liegt dieser Tag in den 14 Tagen ab der Anzeige? Der vierzehnte Tag nach der Anzeige ist `offen` (siehe „Auslegung“). -/
def inVierzehnTagen (anzeigeAm tag : Datum) : Wertung :=
  if Datum.le tag (anzeigeAm.plusTage 13) then ja else if Datum.le tag (anzeigeAm.plusTage 14) then offen else nein

/-- § 41c Abs 2 und § 41d Abs 2: Ersetzt die Bestätigung heute noch das Papier? Kam der Antrag auf Ersatz erst nach den 14 Tagen, ist es `offen` (siehe „Auslegung“).
    * @key p41c/abs2/satz2
    * @key p41d/abs2 -/
def bestaetigungGilt (anzeigeAm heute : Datum) : Ersatzantrag → Wertung
  | .keiner => inVierzehnTagen anzeigeAm heute
  | .laeuft gestellt => oder (inVierzehnTagen anzeigeAm gestellt) offen
  | .erledigt gestellt am => und (oder (inVierzehnTagen anzeigeAm gestellt) offen) (ofBool (Datum.le heute am))

/-- Zustand eines Waffenpasses, einer Waffenbesitzkarte oder eines Europäischen Feuerwaffenpasses. -/
structure Papier where
  /-- Behördliche Eintragungen, Unterschriften oder Stempel sind unkenntlich. -/
  unkenntlich : Bool
  fotoFehlt : Bool
  /-- Das Foto lässt den Inhaber nicht mehr einwandfrei erkennen. -/
  fotoUnaehnlich : Bool
  /-- Er hat schon ein neues bekommen. -/
  durchNeuesErsetzt : Bool
  deriving DecidableEq, Repr

/-- Was mit dem Papier zu tun ist. -/
inductive Folge where
  | behalten
  /-- Unverzüglich abliefern. Man kann ein Ersatzdokument beantragen. -/
  | abliefern
  /-- Es gilt nicht mehr und ist unverzüglich abzuliefern. -/
  | ungueltigUndAbliefern
  deriving DecidableEq, Repr

/-- § 41d Abs 1 und 3: Was muss der Inhaber mit dem Papier tun?
    * @key p41d/abs1/satz1
    * @key p41d/abs1/z1
    * @key p41d/abs1/z2
    * @key p41d/abs3/satz1
    * @key p41d/abs3/satz2 -/
def Papier.folge (p : Papier) : Folge :=
  if p.durchNeuesErsetzt then .ungueltigUndAbliefern else if p.unkenntlich || p.fotoFehlt || p.fotoUnaehnlich then .abliefern else .behalten

/-- Warum das Papier weg ist. -/
inductive Weg where
  | verloren
  | gestohlen
  /-- Nach § 41d abgeliefert oder eingezogen, weil es unlesbar ist. -/
  | abgeliefertOderEingezogen
  /-- Entzogen, weil der Inhaber nicht mehr verlässlich ist (§ 41a Abs 3). -/
  | entzogen
  deriving DecidableEq, Repr

/-- § 41e Abs 1: Bekommt man auf Antrag ein Ersatzdokument? Gestohlene Papiere nennt nur § 41c Abs 2.
    * @key p41e/abs1 -/
def Weg.ersatz : Weg → Bool
  | .entzogen => false
  | _ => true

/-! ### Sätze -/

/-- Erster Antrag am 1. März 2027 ohne Jagdkarte und ohne früheres Gutachten. -/
def ersterAntrag : Antrag := { am := ⟨2027, 3, 1⟩, jagdkarte := false, letztesGutes := none, nurMehrPlaetze := false, sonderstellung := .keine, anhaltspunkte := nein }

/-- Befund: Ohne Jagdkarte braucht man ein psychologisches Gutachten. Ein gutes reicht fünf Jahre lang auch für weitere Anträge. -/
theorem waffg_gutachten :
    ersterAntrag.gutachtenNoetig = ja ∧ { ersterAntrag with jagdkarte := true }.gutachtenNoetig = nein ∧ { ersterAntrag with nurMehrPlaetze := true }.gutachtenNoetig = nein ∧
    { ersterAntrag with letztesGutes := some ⟨2022, 3, 1⟩ }.gutachtenNoetig = nein ∧ { ersterAntrag with letztesGutes := some ⟨2022, 2, 28⟩ }.gutachtenNoetig = ja := by
  decide +kernel

/-- Befund: Wer im öffentlichen Dienst eine Dienstpistole hat, braucht das Gutachten nur bei Bedenken. Eine alte Testung beim Bundesheer hilft fünf Jahre, im aufrechten Dienstverhältnis auch länger. -/
theorem waffg_gutachten_dienst :
    { ersterAntrag with sonderstellung := .dienstwaffe }.gutachtenNoetig = nein ∧ { ersterAntrag with sonderstellung := .dienstwaffe, anhaltspunkte := ja }.gutachtenNoetig = ja ∧ { ersterAntrag with sonderstellung := .dienstwaffe, anhaltspunkte := offen }.gutachtenNoetig = offen ∧
    { ersterAntrag with sonderstellung := .heerestestung ⟨2022, 3, 1⟩ false }.gutachtenNoetig = nein ∧ { ersterAntrag with sonderstellung := .heerestestung ⟨2022, 2, 28⟩ false }.gutachtenNoetig = ja ∧ { ersterAntrag with sonderstellung := .heerestestung ⟨2010, 1, 1⟩ true }.gutachtenNoetig = nein := by
  decide +kernel

/-- Befund: Ein Gutachten aus den zwölf Monaten nach einem schlechten zählt nie. Ist ein späteres auch schlecht, ist zehn Jahre lang Schluss. -/
theorem waffg_gutachten_sperre :
    verwertbar ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = false ∧ verwertbar ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = true ∧
    gesperrt ⟨2027, 3, 1⟩ ⟨2028, 5, 1⟩ ⟨2038, 5, 1⟩ = ja ∧ gesperrt ⟨2027, 3, 1⟩ ⟨2028, 5, 1⟩ ⟨2038, 5, 2⟩ = nein ∧ gesperrt ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ ⟨2030, 1, 1⟩ = offen := by
  decide +kernel

/-- Befund: Bei der Überprüfung alle fünf Jahre braucht man ohne Verdacht kein neues Gutachten. -/
theorem waffg_ueberpruefung_gutachten :
    Verdacht.keiner.gutachtenVerlangen = false ∧ Verdacht.anderer.gutachtenVerlangen = false ∧ Verdacht.krankheitOderSucht.gutachtenVerlangen = true ∧ Verdacht.unvorsichtig.gutachtenVerlangen = true := by
  decide

/-- Die Waffenbesitzkarte ist seit 1. März 2027 rechtskräftig entzogen, die Waffe noch zu Hause. -/
def karteEntzogen : Entziehung := { durchWaffenbehoerde := true, rechtskraft := some ⟨2027, 3, 1⟩, weitergegeben := false, weiterBerechtigt := false, gefahrImVerzug := nein }

/-- Befund: Nach der rechtskräftigen Entziehung hat man zwei Wochen, die Waffe abzuliefern oder weiterzugeben. Mit gültiger Jagdkarte darf man Gewehre der Kategorie C behalten. -/
theorem waffg_entziehung_abliefern :
    karteEntzogen.waffeAbliefern = true ∧ { karteEntzogen with weiterBerechtigt := true }.waffeAbliefern = false ∧ { karteEntzogen with weitergegeben := true }.waffeAbliefern = false ∧ { karteEntzogen with rechtskraft := none }.waffeAbliefern = false ∧
    { karteEntzogen with durchWaffenbehoerde := false }.waffeAbliefern = false ∧ abliefernRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = ja ∧ abliefernRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = nein ∧
    abliefernRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 22⟩ = ja ∧ abliefernRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 23⟩ = nein := by
  decide +kernel

/-- Befund: Bei Gefahr im Verzug holt die Behörde die Waffen sofort, auch vor der Rechtskraft. Sonst erst nach den zwei Wochen. -/
theorem waffg_entziehung_sicherstellen :
    karteEntzogen.sicherstellen ⟨2027, 3, 15⟩ = nein ∧ karteEntzogen.sicherstellen ⟨2027, 3, 16⟩ = ja ∧ { karteEntzogen with rechtskraft := none, gefahrImVerzug := ja }.sicherstellen ⟨2027, 3, 1⟩ = ja ∧ { karteEntzogen with rechtskraft := none }.sicherstellen ⟨2027, 3, 1⟩ = nein ∧
    { karteEntzogen with rechtskraft := none, gefahrImVerzug := offen }.sicherstellen ⟨2027, 3, 1⟩ = offen ∧ { karteEntzogen with weiterBerechtigt := true }.sicherstellen ⟨2027, 4, 1⟩ = nein ∧ { karteEntzogen with weitergegeben := true, gefahrImVerzug := ja }.sicherstellen ⟨2027, 4, 1⟩ = nein ∧
    { karteEntzogen with durchWaffenbehoerde := false, gefahrImVerzug := ja }.sicherstellen ⟨2027, 4, 1⟩ = nein ∧
    beiDerBehoerde false = .behoerdeWartetAufRechtskraft ∧ beiDerBehoerde true = .verkaufErloesAnBesitzer := by
  decide +kernel

/-- Befund: Beim Führen und beim Transport muss das Papier dabei sein, zu Hause nicht. -/
theorem waffg_papier_mitnehmen :
    papierMitnehmen true .fuehrt = true ∧ papierMitnehmen true .transportiert = true ∧ papierMitnehmen true .zuHause = false ∧ papierMitnehmen false .fuehrt = false := by
  decide

/-- Befund: Ist das Papier weg, ersetzt es die Bestätigung über die Anzeige zwei Wochen lang. Mit einem Antrag auf Ersatz in dieser Zeit gilt sie bis zu dessen Erledigung. -/
theorem waffg_papier_verloren :
    bestaetigungGilt ⟨2027, 3, 1⟩ ⟨2027, 3, 14⟩ .keiner = ja ∧ bestaetigungGilt ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ .keiner = offen ∧ bestaetigungGilt ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ .keiner = nein ∧ bestaetigungGilt ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ (.laeuft ⟨2027, 3, 14⟩) = ja ∧ bestaetigungGilt ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ (.laeuft ⟨2027, 3, 15⟩) = offen ∧ bestaetigungGilt ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ (.laeuft ⟨2027, 3, 16⟩) = offen ∧
    bestaetigungGilt ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ (.erledigt ⟨2027, 3, 8⟩ ⟨2027, 6, 1⟩) = ja ∧ bestaetigungGilt ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ (.erledigt ⟨2027, 3, 8⟩ ⟨2027, 6, 1⟩) = nein ∧ bestaetigungGilt ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ (.erledigt ⟨2027, 4, 5⟩ ⟨2027, 6, 1⟩) = offen ∧ bestaetigungGilt ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ (.erledigt ⟨2027, 3, 15⟩ ⟨2027, 6, 1⟩) = offen ∧
    Weg.verloren.ersatz = true ∧ Weg.gestohlen.ersatz = true ∧ Weg.abgeliefertOderEingezogen.ersatz = true ∧ Weg.entzogen.ersatz = false := by
  decide +kernel

/-- § 41d: Ein unlesbares Papier, eines mit altem Foto und eines, das durch ein neues ersetzt ist, sind abzuliefern. -/
theorem waffg_papier_unlesbar :
    Papier.folge ⟨false, false, false, false⟩ = .behalten ∧ Papier.folge ⟨true, false, false, false⟩ = .abliefern ∧ Papier.folge ⟨false, true, false, false⟩ = .abliefern ∧ Papier.folge ⟨false, false, true, false⟩ = .abliefern ∧
    Papier.folge ⟨false, false, false, true⟩ = .ungueltigUndAbliefern ∧ Papier.folge ⟨true, true, true, true⟩ = .ungueltigUndAbliefern := by
  decide

end AustrianLawLean.WaffG.PruefungUndUrkunden
