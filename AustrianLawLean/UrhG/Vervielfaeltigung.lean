import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UrhG.Nutzung

/-!
# Kopien ohne Einwilligung: Verfahren, Zwischenspeicher, Forschung, Kulturerbe, Bestellung, Tagesberichte (§§ 41, 41a, 42, 42a, 42c UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 29. Dezember 2026, CC BY 4.0. § 41 (`NOR40041614`), § 41a (`NOR40041615`),
§ 42 (`NOR40241392`), § 42a (`NOR40173317`), § 42c (`NOR40041619`).

Jede Funktion sagt nur, ob **diese** Ausnahme greift. `nein` heißt: Diese Ausnahme hilft nicht. Andere Ausnahmen oder eine Einwilligung können die Nutzung
trotzdem tragen.

* **§ 41:** Sicherheit und ordnungsgemäße Verfahren (Gericht, Verwaltung, Parlament) gehen vor.
* **§ 41a:** Technische Zwischenkopien, etwa beim Surfen, sind frei, wenn alle vier Voraussetzungen erfüllt sind.
* **§ 42 Abs 2, 3 und 7:** Kopien zur Forschung, von Tagesberichten auf analogem Weg und durch Bibliotheken, Museen und Archive. Die Privatkopie selbst (Abs 1, 4, 5, 6, 8) rechnet `UrhG/Nutzung.lean`.
* **§ 42 Abs 5 Satz 2:** Eine Kopie für den eigenen Gebrauch darf nicht zum Zugänglichmachen verwendet werden.
* **§ 42a:** Kopien auf Bestellung eines anderen.
* **§ 42c:** Berichterstattung über Tagesereignisse.
* **Geltung:** Gerechnet ist die Fassung vom 29. Dezember 2026. In dieser Fassung gelten §§ 41, 41a und 42c seit 1. Juli 2003, § 42a seit 1. Oktober 2015 und § 42 seit 1. Jänner 2022. Ältere Fälle sind nicht geprüft; bei § 42 Abs 7 ist ein Fall vor 2022 `offen`.

## Rechtsprechung

Gelesen als Rechtssätze (RIS Justiz, am 29. Dezember 2026), nicht im Volltext.

* RS0133330: Erstellt der Betreiber eines Online-Videorekorders für mehrere Nutzer nur eine Kopie, »ist die Vervielfältigung dem Betreiber zuzurechnen und unterfällt nicht der Privatkopienausnahme.« Das rechnet `dienstKopieFuerViele`.
* RS0134688: Bei § 42c darf das Werk als solches »nicht allein Gegenstand des Tagesereignisses sein«. Das ist eine Eingabe von `tagesberichtNutzungGreift`.
* RS0109243: Die Berichterstattung selbst kann nicht der Vorgang sein, über den berichtet wird. Das steckt in der Eingabe `beimVorgangWahrnehmbar`.

## Zweifel

* **§ 42a und die Grenzen der Privatkopie (Lesart):** § 42a nennt „einzelne Vervielfältigungsstücke“ zum eigenen Gebrauch eines anderen. Das Modell wendet die Grenze des § 42 Abs 8
  („stets nur mit Einwilligung“) auch auf Kopien auf Bestellung an.
* **§ 42 Abs 2 und Abs 8 (Lesart):** Abs 8 gilt „stets“, also auch für Forschungskopien.
* **§ 42a Abs 2 für den Schulgebrauch (Lesart):** Abs 8 gilt „unbeschadet des Abs. 6“. Ob eine Sammlung ein ganzes Buch für den Schulgebrauch nach Abs 6 bestellt kopieren darf, ist zweifelhaft; das Modell sagt dort offen (Forschung: Abs 8 gilt).
* **§ 42 Abs 7 und § 40d (Lesart):** § 42 gilt für Computerprogramme nicht; die Kopien nach Abs 7 Satz 3 bis 5 greifen dort nicht. Bei der Erhaltungskopie (Satz 1) bleibt es
  offen, weil Art 6 der Richtlinie (EU) 2019/790 für die Erhaltung auch Computerprogramme nennt (sinngemäß, Verhältnis nicht geprüft).
* **§ 42a und §§ 40d, 40h (Lesart):** § 42a nennt Computerprogramme und Datenbankwerke nicht. Weil § 40d Abs 1 und § 40h Abs 1 die eigene Kopie
  ausschließen, sagt das Modell für Programme und elektronisch zugängliche Datenbankwerke bei Bestellungen offen.
* **§ 42 Abs 7 Satz 5, „Unter dieser Einschränkung“ (Lesart):** Satz 4 beschränkt nur Kopien auf anderen Trägern als Papier. Das Modell sagt bei wirtschaftlichem Zweck auf anderen Trägern `nein`, auf Papier `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 41, 41a, 42 Abs 2, 3, 5, 7, 42a, 42c UrhG: Zwischenkopien, Forschungskopie, Kulturerbe, Kopie auf Bestellung, Tagesberichterstattung | `zwischenkopie_beispiele`, `bestellkopie_beispiele`

namespace AustrianLawLean.UrhG

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Kleene-Und über eine Liste von Voraussetzungen. -/
def allesErfuellt (l : List Wertung) : Wertung := l.foldl und ja

/-- Vergütungsansprüche, die nur Verwertungsgesellschaften geltend machen können (etwa § 42b Abs 5 UrhG): Wer selbst klagt, hat damit keinen Erfolg. `anspruch`: ob der Anspruch besteht. -/
def nurUeberVerwertungsgesellschaft (anspruch : Wertung) (verwertungsgesellschaft : Bool) : Wertung := if verwertungsgesellschaft then anspruch else nein

/-- **Beispiel:** Nur die Verwertungsgesellschaft kann den bestehenden Anspruch durchsetzen. -/
theorem nur_verwertungsgesellschaft_beispiele :
    nurUeberVerwertungsgesellschaft ja true = ja ∧ nurUeberVerwertungsgesellschaft ja false = nein ∧ nurUeberVerwertungsgesellschaft nein true = nein ∧ nurUeberVerwertungsgesellschaft offen true = offen := by decide

/-- Ist eine gesetzliche Vergütung zu zahlen, wenn die Nutzung von einer Ausnahme mit Vergütungspflicht getragen ist? `ja`, wenn die Ausnahme greift; sonst sagt die Vergütungsregel nichts (`offen`). -/
def verguetungGeschuldet (greift : Wertung) : Wertung := match greift with
  | .ja => ja
  | _ => offen

/-- **Beispiel:** Eine Vergütung ist geschuldet, wenn die Ausnahme greift; sonst sagt die Vergütungsregel nichts. -/
theorem urhg_verguetung_beispiele : verguetungGeschuldet ja = ja ∧ verguetungGeschuldet nein = offen ∧ verguetungGeschuldet offen = offen := by decide

namespace Vervielfaeltigung

open Nutzung (Kopie Traeger)

/-- § 41: Greift die Ausnahme für Sicherheit und Verfahren? `sicherheit`: Zweck der öffentlichen Sicherheit. `verfahren`: zur Sicherstellung des ordnungsgemäßen Ablaufs eines Verwaltungs-, parlamentarischen oder Gerichtsverfahrens.
    * @key 10001848/p41/t1 -/
def verfahrensnutzungGreift (sicherheit verfahren : Wertung) : Wertung := oder sicherheit verfahren

/-- § 41a: Ist die vorübergehende Vervielfältigung frei? Alle vier Ziffern müssen erfüllt sein, bei Z 3 reicht einer der beiden Zwecke.
    * @key 10001848/p41a/t1/satz1
    * @key 10001848/p41a/z1
    * @key 10001848/p41a/z2
    * @key 10001848/p41a/z3
    * @key 10001848/p41a/z4 -/
def zwischenkopieFrei (voruebergehend fluechtigOderBegleitend integralerTeil uebertragungImNetz rechtmaessigeNutzung keineEigeneBedeutung : Wertung) : Wertung :=
  allesErfuellt [voruebergehend, fluechtigOderBegleitend, integralerTeil, oder uebertragungImNetz rechtmaessigeNutzung, keineEigeneBedeutung]

/-- **Browser-Zwischenspeicher:** Sind alle Voraussetzungen erfüllt, ist die Kopie frei. Fehlt eine, hilft § 41a nicht. Ein Dauerspeicher ist nicht vorübergehend. -/
theorem zwischenkopie_beispiele :
    zwischenkopieFrei ja ja ja nein ja ja = ja ∧ zwischenkopieFrei ja ja ja ja nein ja = ja ∧ zwischenkopieFrei ja ja ja nein nein ja = nein ∧
    zwischenkopieFrei nein ja ja ja ja ja = nein ∧ zwischenkopieFrei ja nein ja ja ja ja = nein ∧ zwischenkopieFrei ja ja nein ja ja ja = nein ∧
    zwischenkopieFrei ja ja ja ja ja nein = nein ∧ zwischenkopieFrei ja offen ja ja ja ja = offen := by decide

/-- Träger der Forschungskopie: andere Träger als Papier, bei Datenbankwerken auch Papier (§ 40h Abs 2); nie bei Computerprogrammen.
    * @key 10001848/p40h/abs2 -/
def forschungsTraeger (k : Kopie) : Bool :=
  match k.werksorte with
  | .anderes => k.traeger == .andere
  | .computerprogramm => false
  | .datenbankElektronisch | .datenbankNichtElektronisch => true

/-- § 42a: Kopie auf Bestellung von Computerprogrammen und elektronisch zugänglichen Datenbankwerken. § 42a nennt sie nicht,
    §§ 40d und 40h schließen aber die eigene Kopie aus; das Modell lässt es offen (Lesart). -/
def bestellWerksorte (k : Kopie) : Wertung := if Nutzung.gesperrt40d40h k then offen else ja

/-- § 42 Abs 2: Forschungskopie auf anderen Trägern als Papier (etwa als Datei). Jedermann, einzelne Stücke, eigener Gebrauch zur Forschung, soweit für nicht kommerzielle Zwecke gerechtfertigt.
    Abs 5 (Zugänglichmachen, rechtswidrige Vorlage) und Abs 8 (ganze Bücher, Noten, Bauwerke) gelten auch hier.
    Computerprogramme sind ausgenommen (§ 40d Abs 1); für Datenbankwerke gilt Abs 2 auch auf Papier (§ 40h Abs 2).
    * @key 10001848/p42/abs2 -/
def forschungskopieGreift (k : Kopie) (forschung nichtKommerziellGerechtfertigt : Wertung) : Wertung :=
  allesErfuellt [ofBool (forschungsTraeger k && k.einzelne && !Nutzung.abs8Einwilligung k), forschung, nichtKommerziellGerechtfertigt, (Nutzung.abs5AusschlussW k).nicht]

/-- § 42 Abs 3: Kopie von Werken, die im Rahmen der Berichterstattung über Tagesereignisse veröffentlicht wurden, zum eigenen Gebrauch, nur bei analoger Nutzung.
    Abs 5 und Abs 8 gelten auch hier. Nicht für Computerprogramme (§ 40d Abs 1) und Datenbankwerke (§ 40h Abs 1 Satz 1).
    * @key 10001848/p42/abs3 -/
def tagesberichtKopieGreift (k : Kopie) (inTagesberichterstattungVeroeffentlicht analogeNutzung : Wertung) : Wertung :=
  allesErfuellt [ofBool (k.werksorte == .anderes && k.einzelne && !Nutzung.abs8Einwilligung k), inTagesberichterstattungVeroeffentlicht, analogeNutzung, (Nutzung.abs5AusschlussW k).nicht]

/-- **Forschung und Zeitungsausschnitt:** Die Forschungskopie braucht die Datei als Träger, Forschung und den nicht kommerziellen Zweck. Der Zeitungsausschnitt braucht die analoge Nutzung. -/
theorem forschungs_und_tageskopie :
    forschungskopieGreift Nutzung.digitaleKopie ja ja = ja ∧ forschungskopieGreift Nutzung.seiteAufPapier ja ja = nein ∧ forschungskopieGreift Nutzung.digitaleKopie nein ja = nein ∧
    forschungskopieGreift Nutzung.digitaleKopie ja offen = offen ∧ forschungskopieGreift { Nutzung.digitaleKopie with ganzesBuchZeitschriftNoten := true } ja ja = nein ∧
    forschungskopieGreift { Nutzung.digitaleKopie with vorlageOffensichtlichRechtswidrig := .ja } ja ja = nein ∧
    tagesberichtKopieGreift Nutzung.seiteAufPapier ja ja = ja ∧ tagesberichtKopieGreift Nutzung.seiteAufPapier ja nein = nein ∧ tagesberichtKopieGreift Nutzung.seiteAufPapier nein ja = nein ∧
    tagesberichtKopieGreift { Nutzung.seiteAufPapier with zumZugaenglichmachen := true } ja ja = nein ∧
    tagesberichtKopieGreift { Nutzung.seiteAufPapier with ganzesBuchZeitschriftNoten := true } ja ja = nein ∧ tagesberichtKopieGreift { Nutzung.seiteAufPapier with einzelne := false } ja ja = nein := by decide

/-- **Programm und Datenbank:** Die Forschungskopie ist für Computerprogramme ausgeschlossen und für Datenbankwerke auch auf Papier
    offen. Der Zeitungsausschnitt greift für beide nicht. -/
theorem urhg_forschung_werksorte_beispiele :
    forschungskopieGreift { Nutzung.digitaleKopie with werksorte := .computerprogramm } ja ja = nein ∧
    forschungskopieGreift { Nutzung.digitaleKopie with werksorte := .datenbankElektronisch } ja ja = ja ∧
    forschungskopieGreift { Nutzung.seiteAufPapier with werksorte := .datenbankNichtElektronisch } ja ja = ja ∧
    forschungskopieGreift { Nutzung.seiteAufPapier with werksorte := .datenbankElektronisch } ja ja = ja ∧
    tagesberichtKopieGreift { Nutzung.seiteAufPapier with werksorte := .computerprogramm } ja ja = nein ∧
    tagesberichtKopieGreift { Nutzung.seiteAufPapier with werksorte := .datenbankNichtElektronisch } ja ja = nein := by decide

/-- § 42 Abs 5 Satz 2: Darf eine zum eigenen oder privaten Gebrauch hergestellte Kopie dazu verwendet werden, das Werk der Öffentlichkeit zugänglich zu machen? `nein` ist das Verbot des Satzes; `offen` heißt, dass Satz 2 die Frage nicht trifft.
    * @key 10001848/p42/abs5/satz2 -/
def eigenkopieZugaenglichmachen (zumEigenenGebrauchHergestellt zugaenglichMachen : Bool) : Wertung :=
  if zumEigenenGebrauchHergestellt && zugaenglichMachen then nein else offen

/-- Eine Einrichtung im Sinn des § 42 Abs 7. -/
structure Einrichtung where
  /-- Öffentlich zugängliche Bibliothek oder Museum, Archiv oder Film- und Tonerbe-Einrichtung. -/
  kulturerbe : Bool
  /-- Der Öffentlichkeit zugänglich und Werkstücke sammelnd. -/
  oeffentlicheSammlung : Bool
  deriving DecidableEq, Repr

/-- § 42 Abs 7 Satz 1: Erhaltungskopie einer Einrichtung des Kulturerbes. Werke dauerhaft in der Sammlung, Zweck Erhaltung, soweit geboten. Format und Medium sind egal.
    * @key 10001848/p42/abs7/satz1 -/
def erhaltungskopieGreift (e : Einrichtung) (computerprogramm : Bool) (tag : AustrianLawLean.Grundlagen.Datum) (dauerhaftInSammlung zurErhaltung geboten : Wertung) : Wertung :=
  if tag.lt ⟨2022, 1, 1⟩ || computerprogramm then offen else allesErfuellt [ofBool e.kulturerbe, dauerhaftInSammlung, zurErhaltung, geboten]

/-- § 42 Abs 7 Satz 2: Wirkt eine Vertragsklausel, die die Erhaltungskopie ausschließt? `nein`: Sie wirkt nicht. Für andere Klauseln sagt der Satz nichts.
    * @key 10001848/p42/abs7/satz2 -/
def klauselGegenErhaltungWirkt (betrifftErhaltungskopie : Bool) : Wertung := if betrifftErhaltungskopie then nein else offen

/-- § 42 Abs 7 Satz 3 und 4: Kopie für das eigene Archiv einer öffentlich zugänglichen Sammlung, soweit geboten. Auf anderen Trägern als Papier nur ohne wirtschaftlichen oder kommerziellen Zweck.
    * @key 10001848/p42/abs7/satz3
    * @key 10001848/p42/abs7/satz4 -/
def archivKopieGreift (e : Einrichtung) (computerprogramm : Bool) (zumArchiv geboten : Wertung) (traeger : Traeger) (wirtschaftlicherZweck : Bool) : Wertung :=
  allesErfuellt [ofBool (!computerprogramm && e.oeffentlicheSammlung && !(traeger == .andere && wirtschaftlicherZweck)), zumArchiv, geboten]

/-- „Unter dieser Einschränkung“ (§ 42 Abs 7 Satz 5): Ohne wirtschaftlichen Zweck schadet nichts; mit ihm auf anderen Trägern als Papier nein, auf Papier offen (Lesart). -/
def einschraenkungEingehalten (traeger : Traeger) (wirtschaftlicherZweck : Bool) : Wertung :=
  if !wirtschaftlicherZweck then ja else if traeger == .andere then nein else offen

/-- § 42 Abs 7 Satz 5 Z 1: Kopie eines eigenen Werkstücks, die anstelle des Originals ausgestellt, verliehen oder nach § 56b benützt wird.
    * @key 10001848/p42/abs7/satz5
    * @key 10001848/p42/abs7/z1 -/
def ersatzstueckGreift (e : Einrichtung) (computerprogramm : Bool) (eigenesWerkstueck einStueck stattOriginal : Wertung) (traeger : Traeger) (wirtschaftlicherZweck : Bool) : Wertung :=
  allesErfuellt [ofBool (!computerprogramm && e.oeffentlicheSammlung), einschraenkungEingehalten traeger wirtschaftlicherZweck, eigenesWerkstueck, einStueck, stattOriginal]

/-- § 42 Abs 7 Satz 5 Z 2: Einzelne Kopien von veröffentlichten, aber nicht erschienenen oder von vergriffenen Werken, solange das so ist.
    * @key 10001848/p42/abs7/z2 -/
def vergriffenesWerkKopieGreift (e : Einrichtung) (computerprogramm : Bool) (einzelne veroeffentlicht nichtErschienenOderVergriffenHeute : Wertung) (traeger : Traeger) (wirtschaftlicherZweck : Bool) : Wertung :=
  allesErfuellt [ofBool (!computerprogramm && e.oeffentlicheSammlung), einschraenkungEingehalten traeger wirtschaftlicherZweck, einzelne, veroeffentlicht, nichtErschienenOderVergriffenHeute]

/-- **Kulturerbe und Archiv:** Die Erhaltungskopie braucht die Einrichtung, das Werk in der Sammlung und die Gebotenheit; vor 2022 ist sie `offen`. Die Archivkopie einer Datei braucht zusätzlich, dass kein wirtschaftlicher Zweck verfolgt wird, auf Papier nicht. -/
theorem kulturerbe_beispiele :
    erhaltungskopieGreift ⟨true, true⟩ false ⟨2026, 5, 1⟩ ja ja ja = ja ∧ erhaltungskopieGreift ⟨true, true⟩ false ⟨2022, 1, 1⟩ ja ja ja = ja ∧ erhaltungskopieGreift ⟨true, true⟩ false ⟨2021, 12, 31⟩ ja ja ja = offen ∧
    erhaltungskopieGreift ⟨false, true⟩ false ⟨2026, 5, 1⟩ ja ja ja = nein ∧ erhaltungskopieGreift ⟨true, true⟩ false ⟨2026, 5, 1⟩ nein ja ja = nein ∧ erhaltungskopieGreift ⟨true, true⟩ false ⟨2026, 5, 1⟩ ja ja nein = nein ∧
    klauselGegenErhaltungWirkt true = nein ∧ klauselGegenErhaltungWirkt false = offen ∧
    archivKopieGreift ⟨false, true⟩ false ja ja .andere false = ja ∧ archivKopieGreift ⟨false, true⟩ false ja ja .andere true = nein ∧ archivKopieGreift ⟨false, true⟩ false ja ja .papier true = ja ∧ archivKopieGreift ⟨true, false⟩ false ja ja .papier false = nein ∧
    ersatzstueckGreift ⟨false, true⟩ false ja ja ja .andere false = ja ∧ ersatzstueckGreift ⟨false, true⟩ false ja ja ja .andere true = nein ∧ ersatzstueckGreift ⟨false, true⟩ false ja ja ja .papier true = offen ∧ ersatzstueckGreift ⟨false, true⟩ false ja ja ja .papier false = ja ∧
    ersatzstueckGreift ⟨false, true⟩ false ja nein ja .andere false = nein ∧ ersatzstueckGreift ⟨false, true⟩ false nein ja ja .andere false = nein ∧ ersatzstueckGreift ⟨false, true⟩ false ja ja nein .andere false = nein ∧ ersatzstueckGreift ⟨true, false⟩ false ja ja ja .andere false = nein ∧
    vergriffenesWerkKopieGreift ⟨false, true⟩ false ja ja ja .andere false = ja ∧ vergriffenesWerkKopieGreift ⟨false, true⟩ false nein ja ja .andere false = nein ∧ vergriffenesWerkKopieGreift ⟨false, true⟩ false ja ja nein .andere false = nein ∧
    vergriffenesWerkKopieGreift ⟨false, true⟩ false ja ja ja .andere true = nein ∧ vergriffenesWerkKopieGreift ⟨false, true⟩ false ja ja ja .papier true = offen ∧ vergriffenesWerkKopieGreift ⟨false, true⟩ false ja nein ja .andere false = nein ∧ vergriffenesWerkKopieGreift ⟨true, false⟩ false ja ja ja .andere false = nein ∧
    eigenkopieZugaenglichmachen true true = nein ∧ eigenkopieZugaenglichmachen false true = offen ∧ eigenkopieZugaenglichmachen true false = offen := by decide

/-- **Computerprogramme:** § 42 gilt für sie nicht (§ 40d Abs 1), also auch nicht die Kopien der Sammlungen; die Erhaltungskopie bleibt offen. -/
theorem urhg_programm_keine_sammlungskopie (e : Einrichtung) (a b c : Wertung) (t : Traeger) (w : Bool) :
    archivKopieGreift e true a b t w = nein ∧ ersatzstueckGreift e true a b c t w = nein ∧
    vergriffenesWerkKopieGreift e true a b c t w = nein ∧ erhaltungskopieGreift ⟨true, true⟩ true ⟨2026, 5, 1⟩ ja ja ja = offen := by
  refine ⟨?_, ?_, ?_, by decide⟩ <;> simp [archivKopieGreift, ersatzstueckGreift, vergriffenesWerkKopieGreift] <;>
    cases a <;> cases b <;> (try cases c) <;> cases t <;> cases w <;> rfl

/-- Wie die Kopie auf Bestellung eines anderen hergestellt wird (§ 42a Abs 1). -/
inductive Verfahren where
  /-- Mit Hilfe reprographischer oder ähnlicher Verfahren, etwa im Kopiergeschäft. -/
  | reprographisch
  /-- Abschreiben eines Werkes der Literatur oder Tonkunst. -/
  | abschreiben
  /-- Kopie nach § 42 Abs 3 (Tagesberichterstattung). -/
  | tagesbericht
  /-- Ein anderes Verfahren. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 42a Abs 1: Kopie auf Bestellung zum eigenen Gebrauch eines anderen. Unentgeltlich jedes Verfahren, gegen Entgelt nur bei Z 1 bis 3. `k`: die Kopie für den Besteller;
    einzelne Stücke, Abs 5 (Zugänglichmachen, offensichtlich rechtswidrige Vorlage) und Abs 8 (ganze Bücher, Noten, Bauwerke) gelten auch hier.
    * @key 10001848/p42a/abs1/satz1
    * @key 10001848/p42a/abs1/satz2
    * @key 10001848/p42a/abs1/z1
    * @key 10001848/p42a/abs1/z2
    * @key 10001848/p42a/abs1/z3 -/
def bestellkopieGreift (entgeltlich : Bool) (v : Verfahren) (eigengebrauchDesBestellers : Bool) (k : Kopie) : Wertung :=
  allesErfuellt [ofBool (k.einzelne && eigengebrauchDesBestellers && !Nutzung.abs8Einwilligung k && (!entgeltlich || v != .anderes)), bestellWerksorte k, (Nutzung.abs5AusschlussW k).nicht]

/-- Zweck der Kopie einer Sammlung auf Bestellung (§ 42a Abs 2). -/
inductive Sammlungszweck where
  /-- Eigener Schulgebrauch. -/
  | schulgebrauch
  /-- Eigener oder privater Gebrauch für Zwecke der Forschung. -/
  | forschung
  deriving DecidableEq, Repr

/-- § 42a Abs 2 und § 42 Abs 8: Braucht die Kopie die Einwilligung? Abs 8 gilt „unbeschadet des Abs. 6“: Ob das auch die Sammlung trägt, die
    ein ganzes Buch auf Bestellung für den Schulgebrauch kopiert, ist offen. Für die Forschung und den Nachbau von Baukunst gilt Abs 8.
    `ja`: Abs 8 steht nicht im Weg. -/
def abs8FreiFuerSammlung (zweck : Sammlungszweck) (k : Kopie) : Wertung :=
  if !Nutzung.abs8Einwilligung k then ja
  else if zweck == .schulgebrauch && !k.baukunstNachbau then offen else nein

/-- § 42a Abs 2: Eine öffentlich zugängliche Sammlung darf auf Bestellung kopieren, auf beliebigen Trägern, für den Schulgebrauch oder den eigenen oder privaten Gebrauch zur Forschung, unentgeltlich oder höchstens zu den Kosten. `zweckGegeben`: Der genannte Zweck liegt vor. Abs 5 und Abs 8 gelten auch hier.
    * @key 10001848/p42a/abs2 -/
def sammlungsBestellkopieGreift (oeffentlicheSammlung : Wertung) (zweck : Sammlungszweck) (zweckGegeben : Wertung) (entgeltCent kostenCent : Nat) (k : Kopie) : Wertung :=
  allesErfuellt [oeffentlicheSammlung, zweckGegeben, ofBool (decide (entgeltCent ≤ kostenCent)), abs8FreiFuerSammlung zweck k, bestellWerksorte k, (Nutzung.abs5AusschlussW k).nicht]

/-- **Kopiergeschäft und Bibliothek:** Das Kopiergeschäft darf gegen Entgelt kopieren, ein Download gegen Entgelt nicht. Ein ganzes Buch nie. Die Bibliothek darf höchstens die Kosten verlangen. -/
theorem bestellkopie_beispiele :
    bestellkopieGreift true .reprographisch true Nutzung.seiteAufPapier = ja ∧ bestellkopieGreift true .abschreiben true Nutzung.seiteAufPapier = ja ∧ bestellkopieGreift true .tagesbericht true Nutzung.seiteAufPapier = ja ∧
    bestellkopieGreift true .anderes true Nutzung.seiteAufPapier = nein ∧ bestellkopieGreift false .anderes true Nutzung.seiteAufPapier = ja ∧
    bestellkopieGreift false .reprographisch true { Nutzung.seiteAufPapier with ganzesBuchZeitschriftNoten := true } = nein ∧
    bestellkopieGreift false .reprographisch true { Nutzung.seiteAufPapier with einzelne := false } = nein ∧ bestellkopieGreift false .reprographisch false Nutzung.seiteAufPapier = nein ∧
    bestellkopieGreift false .reprographisch true { Nutzung.seiteAufPapier with zumZugaenglichmachen := true } = nein ∧
    bestellkopieGreift false .reprographisch true { Nutzung.seiteAufPapier with vorlageOffensichtlichRechtswidrig := .offen } = offen ∧
    sammlungsBestellkopieGreift ja .forschung ja 500 500 Nutzung.seiteAufPapier = ja ∧ sammlungsBestellkopieGreift ja .forschung ja 501 500 Nutzung.seiteAufPapier = nein ∧ sammlungsBestellkopieGreift ja .schulgebrauch ja 0 0 Nutzung.seiteAufPapier = ja ∧
    sammlungsBestellkopieGreift ja .forschung ja 0 0 { Nutzung.seiteAufPapier with ganzesBuchZeitschriftNoten := true } = nein ∧
    sammlungsBestellkopieGreift ja .schulgebrauch ja 0 0 { Nutzung.seiteAufPapier with ganzesBuchZeitschriftNoten := true } = offen ∧
    sammlungsBestellkopieGreift ja .schulgebrauch ja 0 0 { Nutzung.seiteAufPapier with baukunstNachbau := true } = nein ∧
    sammlungsBestellkopieGreift ja .schulgebrauch ja 1 0 { Nutzung.seiteAufPapier with ganzesBuchZeitschriftNoten := true } = nein ∧
    sammlungsBestellkopieGreift ja .forschung ja 0 0 { Nutzung.seiteAufPapier with vorlageOffensichtlichRechtswidrig := .ja } = nein ∧
    sammlungsBestellkopieGreift ja .forschung nein 0 0 Nutzung.seiteAufPapier = nein ∧ sammlungsBestellkopieGreift nein .forschung ja 0 0 Nutzung.seiteAufPapier = nein ∧
    sammlungsBestellkopieGreift ja .forschung ja 0 0 { Nutzung.digitaleKopie with werksorte := .computerprogramm } = offen ∧
    bestellkopieGreift false .reprographisch true { Nutzung.digitaleKopie with werksorte := .datenbankElektronisch } = offen := by decide

/-- Privatkopie, wenn ein Dienst nur eine Kopie für mehrere Nutzer anlegt (RS0133330): `nein`, sie ist dem Betreiber zuzurechnen. Sonst sagt der Rechtssatz nichts. -/
def dienstKopieFuerViele (eineKopieFuerMehrereNutzer : Bool) : Wertung := if eineKopieFuerMehrereNutzer then nein else offen

/-- **Online-Rekorder:** Eine Kopie für viele ist keine Privatkopie. -/
theorem dienst_kopie_beispiele : dienstKopieFuerViele true = nein ∧ dienstKopieFuerViele false = offen := by decide

/-- § 42c: Berichterstattung über Tagesereignisse. `beimVorgangWahrnehmbar`: Das Werk wird bei dem Vorgang, über den berichtet wird, öffentlich wahrnehmbar.
    Erfasst sind Vervielfältigen, Verbreiten, Senden, Zurverfügungstellen und öffentliches Vortragen, Aufführen und Vorführen.
    * @key 10001848/p42c/t1 -/
def tagesberichtNutzungGreift (berichtUeberTagesereignis beimVorgangWahrnehmbar umfangDurchZweckGerechtfertigt nichtAlleinGegenstand : Wertung) : Wertung :=
  allesErfuellt [berichtUeberTagesereignis, beimVorgangWahrnehmbar, umfangDurchZweckGerechtfertigt, nichtAlleinGegenstand]

/-- **Bericht vom Ereignis:** Das beim Ereignis gespielte Lied darf im Bericht zu hören sein, soweit der Informationszweck reicht. Ein nachträglich unterlegtes Lied ist nicht wahrnehmbar gewesen. -/
theorem tagesbericht_beispiele :
    tagesberichtNutzungGreift ja ja ja ja = ja ∧ tagesberichtNutzungGreift ja nein ja ja = nein ∧ tagesberichtNutzungGreift ja ja nein ja = nein ∧ tagesberichtNutzungGreift nein ja ja ja = nein ∧ tagesberichtNutzungGreift ja ja ja nein = nein ∧
    verfahrensnutzungGreift ja nein = ja ∧ verfahrensnutzungGreift nein ja = ja ∧ verfahrensnutzungGreift nein nein = nein ∧ verfahrensnutzungGreift offen nein = offen := by decide

end Vervielfaeltigung
end AustrianLawLean.UrhG
