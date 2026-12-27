import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fristberechnung vor dem Verfassungsgerichtshof (§ 35 VfGG, §§ 125 und 126 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 35 (`NOR40166292`);
ZPO (Gesetzesnummer `10001699`): § 125 (`NOR12020258`), § 126 (`NOR40138482`). Dieses Modul liefert den Baustein, den die Fristen der
§§ 36a, 36e, 39, 42, 47 und 48 VfGG in den Nachbarmodulen verwenden (`AustrianLawLean.VfGG.RechnungshofMeinungsverschiedenheitVfGH`,
`AustrianLawLean.VfGG.KlageVermoegensrechtlichVfGH`, `AustrianLawLean.VfGG.KompetenzkonfliktVerfahrenVfGH`). Das VfGG selbst enthält in den
gelesenen Paragraphen (§ 21 bis § 50) keine Regel zur Berechnung von Fristen und zum Fristende auf einem freien Tag; die §§ 33 und 34 VfGG
sind im RIS nicht als Dokument geführt (Textabruf ohne Treffer, Befund unten).

Zitate:
* **§ 35 VfGG:**
  * § 35 Abs 1: „Soweit in diesem Gesetz nicht anderes bestimmt ist, ist auf das Verfahren vor dem Verfassungsgerichtshof die Zivilprozessordnung – ZPO, RGBl. Nr. 113/1895, sinngemäß anzuwenden.“
  * § 35 Abs 2: „Insbesondere finden die Bestimmungen dieses Gesetzes auch auf die Berechnung von Fristen Anwendung; die Tage des Postlaufs werden in die Fristen nicht eingerechnet.“
* **§ 125 ZPO:**
  * § 125 Abs 1: „Bei Berechnung einer Frist, welche nach Tagen bestimmt ist, wird der Tag nicht mitgerechnet, in welchen der Zeitpunkt oder die Ereignung fällt, nach der sich der Anfang der Frist richten soll.“
  * § 125 Abs 2 Satz 1: „Nach Wochen, Monaten oder Jahren bestimmte Fristen enden mit dem Ablaufe desjenigen Tages der letzten Woche oder des letzten Monates, welcher durch seine Benennung oder Zahl dem Tage entspricht, an welchem die Frist begonnen hat.“
  * § 125 Abs 2 Satz 2: „Fehlt dieser Tag in dem letzten Monate, so endet die Frist mit Ablauf des letzten Tages dieses Monates.“
* **§ 126 ZPO:**
  * § 126 Abs 1: „Der Beginn und Lauf von gesetzlichen und richterlichen Fristen werden durch Samstage, Sonntage, Feiertage oder den Karfreitag nicht behindert.“
  * § 126 Abs 2: „Fällt das Ende einer Frist auf einen Samstag, Sonntag, Feiertag oder Karfreitag, so ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Für dieses Modul wurde keine Rechtsprechung abgefragt (VfGG § 35 steht in `AustrianLawLean.VfGG.Eingabengebuehr` mit der Rechtsprechung zur Verfahrenshilfe). Nicht abgefragt: VwGH und VfGH; gerade zur
Berechnung von Fristen nach § 35 VfGG und zur Frage, welche Fristregel dort gilt, wäre die Rechtsprechung des VfGH die maßgebliche Quelle. Rechtsprechung zu § 125 und § 126 ZPO: siehe
`AustrianLawLean.Grundlagen.Fristende`.

## Spannungen

**Wortlautfragen, nicht entschieden:**
* **Was „die Bestimmungen dieses Gesetzes“ in § 35 Abs 2 regeln:** Der Satz sagt, die Bestimmungen „dieses Gesetzes“ fänden auf die Berechnung von Fristen Anwendung. In den gelesenen Paragraphen (§ 21 bis § 50) steht keine
  Regel zur Fristberechnung. Das Modell liest Abs 2 zusammen mit Abs 1 so, dass für die Berechnung die ZPO sinngemäß gilt (`Verschiebung.zpo126`, Voreinstellung der Hauptlesart `hauptlesart`) und nur die Postlaufregel
  ausdrücklich im Satz steht. Die Gegenlesart, dass gar keine Verschiebung eines Fristendes auf einen freien Tag gilt, ist als `Verschiebung.keine` auswählbar; die beiden Lesarten gehen auseinander, wenn ein Fristende auf einen
  Samstag, Sonntag, Feiertag oder Karfreitag fällt (`lesarten_gehen_auseinander`).
* **Beginn bei „nach Ablauf des Tages“:** Mehrere Fristen des VfGG laufen „nach Ablauf des Tages“, an dem etwas geschehen ist (§ 42 Abs 2, § 47 Abs 2). § 125 Abs 2 Satz 1 ZPO lässt eine Wochenfrist mit dem Tag enden, der dem Tag
  entspricht, „an welchem die Frist begonnen hat“. Die Hauptlesart nimmt den Tag des Ereignisses als diesen Tag (`Beginn.ereignistag`). Begründung: § 125 Abs 1 ZPO rechnet bei Tagesfristen den Ereignistag nicht mit, und § 125 Abs 2 ZPO lässt die Frist mit dem Tag enden, der dem Tag des Fristbeginns entspricht; der Ereignistag als Bezugstag ist die zu Abs 2 passende Lesart (derselbe Ansatz wie in `AustrianLawLean.AVG.Fristen.fristEndeWochen`, aber nicht nur davon abgeleitet), die Gegenlesart den Tag danach
  (`Beginn.folgetag`, die Frist „beginnt“ erst nach Ablauf des Tages). Der Unterschied ist ein Tag (`folgetag_einen_tag_spaeter`).
* **Wie mit dem 24. Dezember zu rechnen ist:** § 126 Abs 2 ZPO nennt den 24. Dezember nicht (anders als § 33 Abs 2 AVG); das Modell folgt dem Wortlaut der ZPO (`heiligerAbend_kein_freier_tag`).

## Befunde

* **Wochenfrist am gleichen Wochentag (`wochenfristEnde_beispiele`):** Zur Kenntnis am Freitag, 4. 12. 2026, endet eine Vierwochenfrist am Freitag, 1. 1. 2027; das ist Neujahr, daher rückt das Ende auf Montag, 4. 1. 2027.
  Ohne Verschiebung (Gegenlesart) bliebe es beim 1. 1. 2027.
* **Karfreitag und Ostern (`wochenfristEnde_karfreitag`):** Ein Ende auf Karfreitag, 3. 4. 2026, rückt über Samstag, Sonntag und Ostermontag auf Dienstag, 7. 4. 2026.
* **Heiliger Abend (`heiligerAbend_kein_freier_tag`):** Ein Ende am Donnerstag, 24. 12. 2026, bleibt nach der ZPO dort; nach § 33 Abs 2 AVG rückte es auf Montag, 28. 12. 2026.
* **Jahresfrist (`jahresfristEnde_beispiele`):** Ein Ereignis am 29. 2. 2028 führt zu einem Ende am 28. 2. 2029 (Mittwoch); ein Ereignis am Freitag, 5. 12. 2025, zu einem Ende am Samstag, 5. 12. 2026, das auf Montag, 7. 12. 2026, rückt.
* **Karfreitag-Notifikation ohne Wirkung (`zpo126_unabhaengig_von_karfreitagsannahme`):** Die ZPO nennt den Karfreitag ausdrücklich; die offene Wertung des Art 5 EuFrÜb (`AustrianLawLean.Grundlagen.Fristende`) spielt für die ZPO-Regel
  keine Rolle.
* **Postlauf (`postlauf_unerheblich`, `rechtzeitig_grenzen`):** Das Modell stützt sich allein auf § 35 Abs 2 VfGG (Tage des Postlaufs werden nicht eingerechnet); § 89 GOG ist nicht gelesen. Bei Aufgabe zur Post zählt der Tag der Übergabe; wann die Sendung beim Gerichtshof einlangt, ändert das Ergebnis nicht. Am Endtag selbst ist es noch rechtzeitig, am Tag danach nicht.
* **§§ 33 und 34 VfGG:** Der Textabruf zu § 33 und § 34 lieferte im RIS-Zwischenspeicher keinen Text (kein Dokument in der Paketliste); sie sind hier weder gelesen noch modelliert.

**Annahmen:**
* Die Rechnung ist für Tage ab 2000 gedacht (`Grundlagen.Datum.toTag`). Der Feiertagskalender ist der des § 7 Abs 2 ARG (`Grundlagen.Fristende.argKalender`); Landesfeiertage zählen nicht.
* Die Ereignistage sind Eingaben des Aufrufers (Zustellung, Kenntnis, Auftreten).

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 18 Mutanten, 14 gültig, 13 getötet, 1 überlebt, 4 ungültig (Fehler in einer Definition).
* Überlebender: `verschiebeEnde`, `Regel.zpo126.verschiebe k false t` zu `… true t`: gleichwertig, bewiesen in `zpo126_unabhaengig_von_karfreitagsannahme` (die ZPO-Regel kennt den Karfreitag ausdrücklich, die Karfreitag-Annahme spielt keine Rolle).
* Sätze ohne brechenden Mutanten: `zpo126_unabhaengig_von_karfreitagsannahme` (derselbe Grund), `verschiebeEnde_nie_frueher` und `postlauf_unerheblich` (Strukturbeweise bzw. Unerheblichkeit: das Feld kommt in der Definition nicht vor).
* Definitionen ohne gültigen Mutanten: `monatsfristEnde`, `massgeblicherTag`. Handmutanten (Ergebnis verändert): beide GETÖTET (Übersetzungsfehler in einem Satz).

## Nicht modelliert

* @nicht-modelliert 10000245/p35/abs1: Verweisnorm (sinngemäße Anwendung der ZPO auf das Verfahren); der Verweis wirkt über die einzelnen Verfahrensmodule, die Gebührenseite steht in `AustrianLawLean.VfGG.Eingabengebuehr`
* @nicht-modelliert 10001699/p125/abs1: Fristen nach Tagen kommen in § 21 bis § 50 VfGG nicht vor; die Regel steht für das Verwaltungsverfahren in `AustrianLawLean.AVG.Fristen`
* @nicht-modelliert 10001699/p125/abs3: Das Ende einer Frist als bestimmter Kalendertag ist eine Eingabe (die Tageszahl des Endes), keine Rechnung
* Fristverlängerung, Wiedereinsetzung (§ 33 VfGG nicht gelesen), Fristen nach Stunden, Uhrzeit des Einlangens.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 35 VfGG, §§ 125 und 126 ZPO (Fristberechnung vor dem VfGH: Wochen-, Monats- und Jahresfristen, Verschiebung auf einen Werktag, Postlauf; Lesarten zu „Bestimmungen dieses Gesetzes“ und zum Fristbeginn) | `wochenfristEnde_beispiele`, `wochenfristEnde_karfreitag`, `heiligerAbend_kein_freier_tag`, `jahresfristEnde_beispiele`, `folgetag_einen_tag_spaeter`, `lesarten_gehen_auseinander`, `postlauf_unerheblich`, `rechtzeitig_grenzen`

namespace AustrianLawLean.VfGG.FristberechnungVfGH

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender istHeiligerAbend verschiebeP)

/-- Ob ein Fristende auf einem freien Tag verschoben wird (Lesart zu § 35 Abs 2 VfGG). -/
inductive Verschiebung where
  /-- Sinngemäß § 126 Abs 2 ZPO: Samstag, Sonntag, Feiertag und Karfreitag. -/
  | zpo126
  /-- Gegenlesart: keine Verschiebung. -/
  | keine
  deriving DecidableEq, Repr

/-- Welcher Tag bei einer Frist „nach Ablauf des Tages“ als Beginn zählt (Lesart zu § 125 Abs 2 Satz 1 ZPO). -/
inductive Beginn where
  /-- Der Tag des Ereignisses entspricht dem Tag, an dem die Frist beginnt (Hauptlesart). -/
  | ereignistag
  /-- Der Tag nach dem Ereignis. -/
  | folgetag
  deriving DecidableEq, Repr

/-- Eine Lesart der Fristberechnung. -/
structure Fristlesart where
  /-- Verschiebung auf einem freien Tag. -/
  verschiebung : Verschiebung
  /-- Beginn der Frist. -/
  beginn : Beginn
  deriving DecidableEq, Repr

/-- Die Hauptlesart: Verschiebung nach § 126 Abs 2 ZPO, Ereignistag als Beginntag. -/
def hauptlesart : Fristlesart := ⟨.zpo126, .ereignistag⟩

/-- Das Fristende nach der Verschiebung: Nach § 126 Abs 2 ZPO der nächste Tag, der kein Samstag, Sonntag, Feiertag oder Karfreitag ist.
    @key 10001699/p126/abs2
    @key 10000245/p35/abs2 -/
def verschiebeEnde (v : Verschiebung) (k : Fristkalender) (t : Tag) : Tag :=
  match v with
  | .zpo126 => Regel.zpo126.verschiebe k false t
  | .keine => t

/-- Der Tag, von dem die Wochen, Monate oder Jahre gezählt werden. -/
def beginnTag (b : Beginn) (ereignis : Tag) : Tag :=
  match b with
  | .ereignistag => ereignis
  | .folgetag => ereignis + 1

/-- § 125 Abs 2 Satz 1 ZPO: Eine nach Wochen bestimmte Frist endet am gleichen Wochentag, `wochen` Wochen nach dem Beginntag; danach § 126 Abs 2 ZPO. Samstage, Sonntage, Feiertage und der Karfreitag zählen mit (§ 126 Abs 1 ZPO).
    @key 10001699/p125/abs2/satz1
    @key 10001699/p126/abs1 -/
def wochenfristEnde (l : Fristlesart) (k : Fristkalender) (ereignis : Tag) (wochen : Nat) : Tag :=
  verschiebeEnde l.verschiebung k (beginnTag l.beginn ereignis + 7 * wochen)

/-- § 125 Abs 2 ZPO für Monate und Jahre: Der Tag gleicher Zahl im letzten Monat, fehlt er, der letzte Tag dieses Monats
    (`Grundlagen.Datum.plusMonate`); danach § 126 Abs 2 ZPO.
    @key 10001699/p125/abs2/satz1
    @key 10001699/p125/abs2/satz2 -/
def monatsfristEnde (l : Fristlesart) (k : Fristkalender) (ereignis : Datum) (monate : Nat) : Tag :=
  let beginnDatum := match l.beginn with
    | .ereignistag => ereignis
    | .folgetag => Datum.folgetag ereignis
  verschiebeEnde l.verschiebung k (Datum.plusMonate beginnDatum monate).toTag

/-- Eine Frist von `jahre` Jahren als `12 * jahre` Monate. -/
def jahresfristEnde (l : Fristlesart) (k : Fristkalender) (ereignis : Datum) (jahre : Nat) : Tag :=
  monatsfristEnde l k ereignis (12 * jahre)

/-- Wie eine Eingabe bei Gericht einlangt: unmittelbar oder über die Post (Übergabe und Einlangen). -/
inductive Einbringung where
  /-- Die Eingabe langt am Tag `tag` bei Gericht ein. -/
  | einlangen (tag : Tag)
  /-- Die Eingabe wird am Tag `uebergabe` zur Post gegeben und langt am Tag `einlangen` ein. -/
  | post (uebergabe einlangen : Tag)
  deriving DecidableEq, Repr

/-- Der für die Frist maßgebliche Tag: bei Aufgabe zur Post der Tag der Übergabe (Postlauf wird nicht eingerechnet), sonst der des Einlangens.
    @key 10000245/p35/abs2 -/
def massgeblicherTag : Einbringung → Tag
  | .einlangen t => t
  | .post u _ => u

/-- Ist die Eingabe am oder vor dem Endtag der Frist eingebracht? -/
def rechtzeitig (ende : Tag) (e : Einbringung) : Bool := decide (massgeblicherTag e ≤ ende)

/-! ## Sätze -/

/-- Die ZPO-Verschiebung hängt nicht von der Annahme zum Karfreitag in Art 5 EuFrÜb ab. -/
theorem zpo126_unabhaengig_von_karfreitagsannahme (k : Fristkalender) (t : Tag) :
    Regel.zpo126.verschiebe k true t = Regel.zpo126.verschiebe k false t := by
  have h : Regel.zpo126.frei k true = Regel.zpo126.frei k false := rfl
  simp [Regel.verschiebe, h]

/-- Die Verschiebung macht das Ende nie kürzer. -/
theorem verschiebeEnde_nie_frueher (v : Verschiebung) (k : Fristkalender) (t : Tag) : t ≤ verschiebeEnde v k t := by
  cases v with
  | zpo126 => exact Fristende.verschiebeP_nie_frueher _ _ _
  | keine => exact Nat.le_refl t

/-- Eine Wochenfrist endet nie vor dem rechnerischen Ende. -/
theorem wochenfristEnde_nie_frueher (l : Fristlesart) (k : Fristkalender) (ereignis : Tag) (w : Nat) :
    beginnTag l.beginn ereignis + 7 * w ≤ wochenfristEnde l k ereignis w :=
  verschiebeEnde_nie_frueher _ _ _

/-- Beispiele zur Wochenfrist in der Hauptlesart (ZPO-Verschiebung, Ereignistag): Ende auf Freitag, 1. 1. 2027 (Neujahr) rückt auf Montag, 4. 1. 2027;
    Ende auf Samstag, 5. 12. 2026, rückt auf Montag, 7. 12. 2026; Ende auf Freitag, 4. 12. 2026, bleibt; Ende auf Dienstag, 8. 12. 2026 (Feiertag), rückt
    auf Mittwoch, 9. 12. 2026. In der Gegenlesart ohne Verschiebung bleibt das Ende am 1. 1. 2027. -/
theorem wochenfristEnde_beispiele :
    wochenfristEnde hauptlesart (argKalender) (tagNr 2026 12 4) 4 = tagNr 2027 1 4 ∧
    wochenfristEnde hauptlesart (argKalender) (tagNr 2026 11 7) 4 = tagNr 2026 12 7 ∧
    wochenfristEnde hauptlesart (argKalender) (tagNr 2026 11 6) 4 = tagNr 2026 12 4 ∧
    wochenfristEnde hauptlesart (argKalender) (tagNr 2026 11 10) 4 = tagNr 2026 12 9 ∧
    wochenfristEnde ⟨.keine, .ereignistag⟩ (argKalender) (tagNr 2026 12 4) 4 = tagNr 2027 1 1 := by
  decide +kernel

/-- Ein Ende auf Karfreitag, 3. 4. 2026, rückt über Samstag, Sonntag und Ostermontag auf Dienstag, 7. 4. 2026 (Ereignis Freitag, 6. 3. 2026). -/
theorem wochenfristEnde_karfreitag :
    wochenfristEnde hauptlesart (argKalender) (tagNr 2026 3 6) 4 = tagNr 2026 4 7 := by
  decide +kernel

/-- Der 24. Dezember ist nach der ZPO kein freier Tag: Ereignis Donnerstag, 26. 11. 2026, Vierwochenfrist, Ende Donnerstag, 24. 12. 2026. Nach § 33 Abs 2 AVG
    wäre das Ende auf Montag, 28. 12. 2026 gerückt. -/
theorem heiligerAbend_kein_freier_tag :
    wochenfristEnde hauptlesart (argKalender) (tagNr 2026 11 26) 4 = tagNr 2026 12 24 ∧
    Regel.avg33.verschiebe (argKalender) false (tagNr 2026 12 24) = tagNr 2026 12 28 ∧
    istHeiligerAbend (tagNr 2026 12 24) = true := by
  decide +kernel

/-- Jahresfrist: 29. 2. 2028 führt zum 28. 2. 2029 (Mittwoch, kein freier Tag); 5. 12. 2025 zum 5. 12. 2026 (Samstag), das auf Montag, 7. 12. 2026 rückt. -/
theorem jahresfristEnde_beispiele :
    jahresfristEnde hauptlesart (argKalender) ⟨2028, 2, 29⟩ 1 = tagNr 2029 2 28 ∧
    jahresfristEnde hauptlesart (argKalender) ⟨2025, 12, 5⟩ 1 = tagNr 2026 12 7 ∧
    jahresfristEnde ⟨.keine, .ereignistag⟩ (argKalender) ⟨2025, 12, 5⟩ 1 = tagNr 2026 12 5 ∧
    jahresfristEnde hauptlesart (argKalender) ⟨2024, 12, 5⟩ 2 = tagNr 2026 12 7 := by
  decide +kernel

/-- Die Gegenlesart zum Beginn („nach Ablauf des Tages“): Ereignis Montag, 7. 12. 2026, Vierwochenfrist: Hauptlesart Montag, 4. 1. 2027; mit dem Folgetag als Beginn
    Dienstag, 5. 1. 2027. -/
theorem folgetag_einen_tag_spaeter :
    wochenfristEnde hauptlesart (argKalender) (tagNr 2026 12 7) 4 = tagNr 2027 1 4 ∧
    wochenfristEnde ⟨.zpo126, .folgetag⟩ (argKalender) (tagNr 2026 12 7) 4 = tagNr 2027 1 5 := by
  decide +kernel

/-- Auch bei Monats- und Jahresfristen trennt die Beginn-Lesart: Ereignis Sonntag, 7. 12. 2025, ein Jahr: Hauptlesart Montag, 7. 12. 2026; mit dem Folgetag als Beginn der
    8. 12. 2026 (Feiertag), der auf Mittwoch, 9. 12. 2026 rückt. -/
theorem monatsfristEnde_beginn_lesarten :
    jahresfristEnde hauptlesart (argKalender) ⟨2025, 12, 7⟩ 1 = tagNr 2026 12 7 ∧
    jahresfristEnde ⟨.zpo126, .folgetag⟩ (argKalender) ⟨2025, 12, 7⟩ 1 = tagNr 2026 12 9 ∧
    monatsfristEnde hauptlesart (argKalender) ⟨2026, 1, 31⟩ 1 = tagNr 2026 3 2 := by
  decide +kernel

/-- Ohne Verschiebung ist der Unterschied der Beginn-Lesarten genau ein Tag. -/
theorem folgetag_ohne_verschiebung_ein_tag (k : Fristkalender) (ereignis : Tag) (w : Nat) :
    wochenfristEnde ⟨.keine, .folgetag⟩ k ereignis w = wochenfristEnde ⟨.keine, .ereignistag⟩ k ereignis w + 1 := by
  simp [wochenfristEnde, verschiebeEnde, beginnTag]
  exact Nat.add_right_comm ereignis 1 (7 * w)

/-- Die beiden Verschiebungslesarten gehen auseinander: Ende am Samstag, 5. 12. 2026 (Ereignis Samstag, 7. 11. 2026, vier Wochen): ZPO Montag, 7. 12.; ohne
    Verschiebung Samstag, 5. 12. -/
theorem lesarten_gehen_auseinander :
    wochenfristEnde ⟨.zpo126, .ereignistag⟩ (argKalender) (tagNr 2026 11 7) 4 ≠
      wochenfristEnde ⟨.keine, .ereignistag⟩ (argKalender) (tagNr 2026 11 7) 4 := by
  decide +kernel

/-- Der Postlauf ändert die Rechtzeitigkeit nicht: bei Aufgabe zur Post zählt nur der Tag der Übergabe, gleich wann die Sendung einlangt. -/
theorem postlauf_unerheblich (ende uebergabe e1 e2 : Tag) :
    rechtzeitig ende (.post uebergabe e1) = rechtzeitig ende (.post uebergabe e2) := rfl

/-- Grenzfälle, beidseitig: Am Endtag ist es rechtzeitig, am Tag danach nicht; bei Aufgabe zur Post am Endtag ist es rechtzeitig, auch wenn die Sendung erst
    am Tag danach einlangt; bei Übergabe am Tag danach nicht. -/
theorem rechtzeitig_grenzen :
    rechtzeitig 100 (.einlangen 100) = true ∧ rechtzeitig 100 (.einlangen 101) = false ∧
    rechtzeitig 100 (.post 100 101) = true ∧ rechtzeitig 100 (.post 101 102) = false := by
  decide

end AustrianLawLean.VfGG.FristberechnungVfGH
