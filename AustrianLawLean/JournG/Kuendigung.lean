import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Journalistengesetz: Geltungsbereich, Urlaub und Kündigungsfrist der Redakteure (§§ 1, 3, 4, 10, 14 JournG)

Journalistengesetz (JournG), StGBl. Nr. 88/1920, Gesetzesnummer 10008068. Fassung: RIS, geltende Fassung am
13. Dezember 2026, CC BY 4.0. § 1 (`NOR12161616`), § 3 (`NOR12092355`), § 4 (`NOR12092356`),
§ 10 (`NOR12092362`), § 14 (`NOR12092366`). Die Stellen gelten in diesen Fassungen seit 1. 9. 1999 (§ 1), 1. 1. 1984 (§ 3)
bzw. 29. 2. 1920 (§§ 4, 10, 14), laut den „ab“-Daten der RIS-Liste.

Zitate:
* **§ 1 Abs 1 JournG:** „Die Vorschriften dieses Gesetzes gelten für alle mit der Verfassung des Textes oder mit der Zeichnung
  von Bildern betrauten Mitarbeiter einer Zeitungsunternehmung, die mit festen Bezügen angestellt sind und diese Tätigkeit nicht
  bloß als Nebenbeschäftigung ausüben (Redakteure, Schriftleiter).“
* **§ 1 Abs 2 JournG:** „Die Vorschriften dieses Gesetzes gelten sinngemäß für die Mitarbeiter einer Nachrichtenagentur, einer
  Rundfunkunternehmung (Ton- oder Bildfunk) oder einer Filmunternehmung, die mit der Gestaltung des Textes oder mit der
  Herstellung von Bildern (Laufbildern) über aktuelles Tagesgeschehen betraut und mit festen Bezügen angestellt sind und diese
  Tätigkeit nicht bloß als Nebenbeschäftigung ausüben.“
* **§ 3 JournG:** „Die Dauer des dem Redakteur zu gewährenden jährlichen Urlaubes muß mindestens 30 Werktage, nach mehr als
  zehnjähriger Dauer des Arbeitsverhältnisses 39 Werktage betragen, innerhalb welcher Zeit die festen Bezüge fortlaufen. Im übrigen
  gilt Artikel I Abschnitt 1 des Bundesgesetzes vom 7. Juli 1976 betreffend die Vereinheitlichung des Urlaubsrechtes und die
  Einführung einer Pflegefreistellung, BGBl. Nr. 390.“
* **§ 4 JournG:** „Die Kündigungsfrist muß mindestens drei Monate betragen und erhöht sich nach fünfjähriger ununterbrochener
  Dauer des Arbeitsverhältnisses mit jedem Jahre um einen Monat bis zum Höchstausmaß von einem Jahr.“
* **§ 10 JournG:** „Wird die Zeitungsunternehmung aufgelassen, so kann dem Redakteur nur unter Einhaltung einer Kündigungsfrist
  von mindestens sechs Monaten gekündigt werden, wenn nicht gemäß § 4 oder zufolge Vertrages eine längere Kündigungsfrist
  einzuhalten ist.“
* **§ 14 JournG:** „Die Rechte, die den Redakteuren auf Grund dieses Gesetzes zustehen, können durch den Arbeitsvertrag weder
  aufgehoben noch beschränkt werden.“

## Wie das Modell liest

* **Geltungsbereich (§ 1):** Die Tatbestandsmerkmale „Zeitungsunternehmung“, „feste Bezüge“ und die Betrauung mit Text oder Bild
  sind Tatsachen (Pflichtfelder). „Nicht bloß als Nebenbeschäftigung“ ist eine Wertung (Parameter `Wertung`, ohne Voreinstellung);
  ebenso, ob eine Nachrichtenagentur, Rundfunk- oder Filmunternehmung „sinngemäß“ erfasst ist (Abs 2). Ergebnis ist eine
  `Wertung` nach Kleene (`geltung`): ein feststehend fehlendes Merkmal ergibt `nein`, auch wenn eine andere Wertung offen ist.
* **Urlaub (§ 3):** 30 Werktage, nach „mehr als zehnjähriger Dauer“ 39 Werktage. Das Modell misst die Dauer an einem Stichtag
  vom Eintritt aus: mehr als zehn Jahre heißt, der Stichtag liegt nach dem zehnten Jahrestag des Eintritts
  (`urlaubWerktage`). Der Stichtag (Beginn des Urlaubsjahres, Tag der Urlaubsvereinbarung) ist ein Parameter; welcher gemeint ist,
  sagt § 3 JournG nicht (**Lesart**).
* **Kündigungsfrist (§ 4):** Drei Monate; „nach fünfjähriger ununterbrochener Dauer“ erhöht sie sich „mit jedem Jahre um einen
  Monat“ bis zu zwölf Monaten. **Lesart** (`kuendigungsfristMonate`): Mit dem Tag, an dem fünf Jahre vollendet sind, beträgt sie
  vier Monate, mit jedem weiteren vollendeten Jahr einen Monat mehr, ab dem 13. vollendeten Jahr zwölf Monate. Das Gesetz zählt
  die Erhöhungen nicht aus; eine Lesart, in der die erste Erhöhung erst nach dem sechsten Jahr eintritt, wird nicht gewählt.
* **Auflassung (§ 10):** Die Frist beträgt mindestens sechs Monate, aber nie weniger als die Frist nach § 4 oder die
  vereinbarte (`kuendigungsfristAuflassung`).
* **Unabdingbarkeit (§ 14):** „Weder aufgehoben noch beschränkt“ wird als Günstigkeitsvergleich gelesen: Eine vereinbarte
  Kündigungsfrist, die kürzer als die gesetzliche ist, gilt nicht, eine längere schon (`massgeblicheFrist`, **Lesart**: § 4
  sagt selbst „mindestens“, die Richtung „länger ist günstiger“ stammt aus dem Zweck des Gesetzes).

## Rechtsprechung

Abgefragt bei der Justiz: `ris.py judikatur "JournG §1"` (11 Treffer, 10 gezeigt), `"JournG §3"`, `"JournG §4"`, `"JournG §14"`
(je keine Treffer), `"JournG §10"` (ein Treffer). Gelesen im Wortlaut des Rechtssatzes:
* **RS0063083** (OGH 9 ObS 16/93, `ECLI:AT:OGH0002:1993:RS0063083`): „Die Eröffnung des Konkurses ist nicht als Auflösung des
  Unternehmens im Sinne des § 10 JournG anzusehen.“ Das Modell setzt das um (Anwendung): Bei Konkurseröffnung gilt die Frist des § 4, nicht die
  Mindestfrist von sechs Monaten (`Anlass`, `konkurs_keine_auflassung`).
* **RS0112496** (OGH 9 ObA 67/99i, `ECLI:AT:OGH0002:1999:RS0112496`): Im Fall der Auflassung der Zeitungsunternehmung sei
  „§ 20 Abs 2 AngG - Einhaltung eines Kündigungstermins - anzuwenden“, weil das JournG keine günstigere Regelung des Kündigungstermins
  enthalte. Das ist der Grund, warum das Modell keinen Kündigungstermin rechnet (siehe „Nicht modelliert“).
* **RS0063021** (OGH 4 Ob 184/82 u. a., `ECLI:AT:OGH0002:1983:RS0063021`): Zeitungsunternehmung als Einheit der Mittel, die
  „ausschließlich auf die Herausgabe eines bestimmten Blattes gerichtet sind“, „weitgehend“ nach der Verkehrsauffassung. Das Modell
  führt `zeitungsunternehmung` deshalb als Tatsache, die der Aufrufer nach diesem Rechtssatz entscheidet.
* **RS0063034** (OGH 4 Ob 33/84, `ECLI:AT:OGH0002:1984:RS0063034`): Der Begriff des „aktuellen Tagesgeschehens“ sei „nur im Sinn
  eines bloßen Aktualitätsbezuges des Inhaltes der Berichterstattung zu verstehen und darf daher nicht eng ausgelegt werden“ (zu
  Abs 2): Maßstab für die Wertung `aktuellesTagesgeschehen`.
* **RS0063016** (OGH 4 Ob 152/57 u. a.): Das JournG findet auf fest besoldete, hauptberuflich tätige Mitarbeiter von reinen
  Fachschriften und Werbeschriften keine Anwendung; **RS0111275** (OGH 9 ObA 229/98m): Es findet auf periodische Schriften Anwendung,
  die sich vorwiegend mit dem aktuellen Tagesgeschehen befassen. Beide gehören zur Tatsache `zeitungsunternehmung` (Aufrufer).

## Befunde

* **Die Kündigungsfrist wächst um höchstens einen Monat pro Dienstjahr und ist nie kürzer als drei, nie länger als zwölf Monate**
  (`kuendigungsfrist_grenzen`, `kuendigungsfrist_monoton`, `kuendigungsfrist_schritt`, jeweils für alle Dienstjahre): Der letzte
  Wert, der noch bei drei Monaten liegt, ist das vierte vollendete Jahr, der erste mit vier das fünfte
  (`kuendigungsfrist_sprung_fuenf`); die Höchstfrist von zwölf Monaten erreicht das 13. vollendete Jahr
  (`kuendigungsfrist_hoechstfrist`).
* **Der Urlaubsanspruch springt am Tag nach dem zehnten Jahrestag** (`urlaub_grenze_zehn_jahre`): Am zehnten Jahrestag des
  Eintritts selbst sind es noch 30 Werktage, am Tag danach 39 (Lesart, siehe oben).
* **Bei Auflassung verdrängt die längere Frist die Mindestfrist** (`auflassung_mindestens_sechs`, `auflassung_laengere_gilt`):
  Wer nach § 4 zwölf Monate hat, bekommt nicht nur sechs.
* **Eine vereinbarte kürzere Frist ist unwirksam, eine längere wirksam** (`vereinbarung_kuerzer_unwirksam`,
  `vereinbarung_laenger_gilt`).
* **Ein feststehend fehlendes Merkmal entscheidet gegen eine offene Wertung** (`geltung_nein_trotz_offen`); auch Abs 2 verlangt die Betrauung mit Text oder Bild (`geltung_rundfunk_ohne_text_oder_bild`).

## Nicht modelliert

* Der Kündigungstermin: § 4 JournG nennt keinen; nach RS0112496 gilt bei Auflassung § 20 Abs 2 AngG (Termin zum Quartal oder
  Monatsletzten); er ist nicht Gegenstand dieses Pakets. Auch Beginn und Ende der Frist werden nicht berechnet.
* Der Bezug der Redakteure während der Kündigungsfrist und der Verweis des § 3 auf das Urlaubsrecht von 1976 (dazu `UrlG`).
* Die Wertung, wann eine Tätigkeit bloß Nebenbeschäftigung ist, wann eine Unternehmung eine Zeitungsunternehmung ist, und die
  Auslegung von „sinngemäß“ in Abs 2.
* § 2 JournG (schriftliche Bescheinigung des Arbeitsvertrags, Inhalt Z 1 bis 5) und § 15 (Anwendung auf Altverträge).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.JournG.Kuendigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 1: Geltungsbereich -/

/-- Tatsachen und Wertungen zu § 1 JournG. Keine Voreinstellungen: Der Aufrufer legt jede Angabe fest. -/
structure Beschaeftigung where
  /-- § 1 Abs 1: Mitarbeiter einer Zeitungsunternehmung (Tatsache; Rechtssatz RS0063021). -/
  zeitungsunternehmung : Bool
  /-- § 1 Abs 1: mit der Verfassung des Textes oder der Zeichnung von Bildern betraut. -/
  textOderBild : Bool
  /-- § 1 Abs 1: mit festen Bezügen angestellt. -/
  festeBezuege : Bool
  /-- § 1 Abs 1: Tätigkeit „nicht bloß als Nebenbeschäftigung“ ausgeübt (Wertung; `ja` heißt: keine bloße
      Nebenbeschäftigung). -/
  hauptberuflich : Wertung
  /-- § 1 Abs 2: Nachrichtenagentur, Rundfunk- oder Filmunternehmung (statt Zeitungsunternehmung). -/
  andereMediumsunternehmung : Bool
  /-- § 1 Abs 2: mit Text oder Bild über aktuelles Tagesgeschehen betraut (Wertung). -/
  aktuellesTagesgeschehen : Wertung
  deriving Repr

open Wertung in
/-- § 1 Abs 1: gilt das Gesetz unmittelbar für den Mitarbeiter einer Zeitungsunternehmung? Kleene-Verknüpfung der
    Tatsachen mit der Wertung `hauptberuflich`. -/
def geltungAbs1 (b : Beschaeftigung) : Wertung :=
  Wertung.und (Wertung.ofBool (b.zeitungsunternehmung && b.textOderBild && b.festeBezuege)) b.hauptberuflich

open Wertung in
/-- § 1 Abs 2: gilt das Gesetz „sinngemäß“ für Nachrichtenagentur, Rundfunk oder Film? Ob „sinngemäß“ eine Einschränkung
    bedeutet, ist offen und nicht modelliert; das Ergebnis `ja` heißt: die Voraussetzungen des Abs 2 liegen vor. -/
def geltungAbs2 (b : Beschaeftigung) : Wertung :=
  Wertung.und (Wertung.ofBool (b.andereMediumsunternehmung && b.textOderBild && b.festeBezuege)) (Wertung.und b.aktuellesTagesgeschehen b.hauptberuflich)

open Wertung in
/-- § 1 Abs 1 oder Abs 2: Das Gesetz gilt (unmittelbar oder sinngemäß). -/
def geltung (b : Beschaeftigung) : Wertung :=
  Wertung.oder (geltungAbs1 b) (geltungAbs2 b)

/-- Beispiel: festangestellte Redakteurin einer Tageszeitung, hauptberuflich. -/
def musterRedakteur : Beschaeftigung :=
  { zeitungsunternehmung := true, textOderBild := true, festeBezuege := true, hauptberuflich := .ja,
    andereMediumsunternehmung := false, aktuellesTagesgeschehen := .nein }

/-- Nicht-Leerheit: Das Gesetz gilt für die festangestellte Redakteurin (`ja`). -/
theorem geltung_muster : geltung musterRedakteur = .ja := by decide

/-- Eine Mitarbeiterin der Zeitung ohne feste Bezüge fällt feststehend nicht unter Abs 1, auch wenn die Wertung offen ist:
    Abs 2 scheidet für die Zeitungsunternehmung aus, also `nein` (Ergebnis nicht `offen`). -/
theorem geltung_nein_trotz_offen :
    geltung { musterRedakteur with festeBezuege := false, hauptberuflich := .offen } = .nein := by decide

/-- Ohne die Entscheidung über „Nebenbeschäftigung“ bleibt das Ergebnis `offen`, nicht `ja` und nicht `nein`. -/
theorem geltung_offen_bei_nebenbeschaeftigung :
    geltung { musterRedakteur with hauptberuflich := .offen } = .offen := by decide

/-- Ohne Betrauung mit Text oder Bild greift auch Abs 2 nicht (`nein`). -/
theorem geltung_rundfunk_ohne_text_oder_bild :
    geltung { zeitungsunternehmung := false, textOderBild := false, festeBezuege := true, hauptberuflich := .ja,
              andereMediumsunternehmung := true, aktuellesTagesgeschehen := .ja } = .nein := by decide

/-- Eine Rundfunkjournalistin mit festen Bezügen, hauptberuflich und mit Tagesgeschehen: Abs 2 greift (`ja`). -/
theorem geltung_rundfunk :
    geltung { zeitungsunternehmung := false, textOderBild := true, festeBezuege := true, hauptberuflich := .ja,
              andereMediumsunternehmung := true, aktuellesTagesgeschehen := .ja } = .ja := by decide

/-- Eine bloße Nebenbeschäftigung (`nein`) schließt das Gesetz aus. -/
theorem geltung_nebenbeschaeftigung_nein :
    geltung { musterRedakteur with hauptberuflich := .nein } = .nein := by decide

/-! ## § 3: Urlaub -/

/-- § 3 JournG: Urlaubsausmaß in Werktagen am `stichtag` bei Eintritt am `eintritt`: 30 Werktage, nach mehr als
    zehnjähriger Dauer des Arbeitsverhältnisses 39 Werktage. Mehr als zehn Jahre: Der Stichtag liegt nach dem zehnten
    Jahrestag des Eintritts (`Datum.plusJahre`, Klemmregel am 29. Februar). Wahl des Stichtags: **Lesart**. -/
def urlaubWerktage (eintritt stichtag : Datum) : Nat :=
  if Datum.lt (Datum.plusJahre eintritt 10) stichtag then 39 else 30

/-- Der Urlaub ist nie kürzer als 30 und nie länger als 39 Werktage. -/
theorem urlaub_grenzen (e s : Datum) : 30 ≤ urlaubWerktage e s ∧ urlaubWerktage e s ≤ 39 := by
  unfold urlaubWerktage; split <;> omega

/-- Grenze: Am zehnten Jahrestag (1. 3. 2024 bei Eintritt am 1. 3. 2014) sind es 30 Werktage, am Tag danach 39. -/
theorem urlaub_grenze_zehn_jahre :
    urlaubWerktage ⟨2014, 3, 1⟩ ⟨2024, 3, 1⟩ = 30 ∧ urlaubWerktage ⟨2014, 3, 1⟩ ⟨2024, 3, 2⟩ = 39 := by decide

/-- Beispiel: Wer zum 1. 3. 2020 eingetreten ist, hat 2026 noch 30 Werktage. -/
theorem urlaub_beispiel_kurz : urlaubWerktage ⟨2020, 3, 1⟩ ⟨2026, 12, 13⟩ = 30 := by decide

/-! ## § 4: Kündigungsfrist -/

/-- § 4 JournG: gesetzliche Mindestkündigungsfrist in Monaten bei `jahre` vollendeten Jahren ununterbrochener Dauer.
    **Lesart** (Dateikopf): vier Monate ab dem fünften vollendeten Jahr, dann je Jahr ein Monat mehr, höchstens zwölf. -/
def kuendigungsfristMonate (jahre : Nat) : Nat :=
  if jahre < 5 then 3 else min 12 (jahre - 1)

/-- § 4: nie unter drei, nie über zwölf Monate (für alle Dienstjahre). -/
theorem kuendigungsfrist_grenzen (j : Nat) : 3 ≤ kuendigungsfristMonate j ∧ kuendigungsfristMonate j ≤ 12 := by
  unfold kuendigungsfristMonate; split <;> omega

/-- § 4: Mit jedem Dienstjahr nie kürzer (für alle Dienstjahre). -/
theorem kuendigungsfrist_monoton (j : Nat) : kuendigungsfristMonate j ≤ kuendigungsfristMonate (j + 1) := by
  unfold kuendigungsfristMonate; split <;> split <;> omega

/-- § 4: „mit jedem Jahre um einen Monat“: höchstens ein Monat mehr je Dienstjahr (für alle Dienstjahre). -/
theorem kuendigungsfrist_schritt (j : Nat) : kuendigungsfristMonate (j + 1) ≤ kuendigungsfristMonate j + 1 := by
  unfold kuendigungsfristMonate; split <;> split <;> omega

/-- Grenze: Nach vier vollendeten Jahren noch drei Monate, nach fünf vier Monate. -/
theorem kuendigungsfrist_sprung_fuenf : kuendigungsfristMonate 4 = 3 ∧ kuendigungsfristMonate 5 = 4 := by decide

/-- Grenze: Nach zwölf vollendeten Jahren elf Monate, ab 13 Jahren das Höchstausmaß von zwölf Monaten (auch danach). -/
theorem kuendigungsfrist_hoechstfrist :
    kuendigungsfristMonate 12 = 11 ∧ kuendigungsfristMonate 13 = 12 ∧ kuendigungsfristMonate 14 = 12 ∧
    kuendigungsfristMonate 40 = 12 := by decide

/-- Ab dem 13. vollendeten Jahr ist die Frist unverändert zwölf Monate (für alle Dienstjahre ab 13). -/
theorem kuendigungsfrist_ab_13 (j : Nat) (h : 13 ≤ j) : kuendigungsfristMonate j = 12 := by
  unfold kuendigungsfristMonate; split <;> omega

/-! ## § 10 und § 14: Auflassung und Unabdingbarkeit -/

/-- § 14 JournG (Günstigkeit, **Lesart**; das Modell unterscheidet nicht, wer kündigt: es gibt die Frist des Arbeitgebers
    wieder, für die Kündigung durch den Redakteur ist die Richtung des Günstigkeitsvergleichs nicht modelliert): Maßgeblich ist die längere von vereinbarter und gesetzlicher Frist; eine kürzere
    Vereinbarung ist unwirksam. -/
def massgeblicheFrist (vereinbart gesetzlich : Nat) : Nat := max vereinbart gesetzlich

/-- § 14: Eine kürzere Vereinbarung ändert nichts (hier: Vereinbarung 1 Monat bei gesetzlich 4). -/
theorem vereinbarung_kuerzer_unwirksam : massgeblicheFrist 1 (kuendigungsfristMonate 5) = 4 := by decide

/-- § 14: Eine längere Vereinbarung gilt (6 Monate bei gesetzlich 4). -/
theorem vereinbarung_laenger_gilt : massgeblicheFrist 6 (kuendigungsfristMonate 5) = 6 := by decide

/-- § 14: Die maßgebliche Frist ist nie kürzer als die gesetzliche und nie kürzer als die vereinbarte (für alle Werte). -/
theorem massgeblich_mindestens (v g : Nat) : g ≤ massgeblicheFrist v g ∧ v ≤ massgeblicheFrist v g := by
  unfold massgeblicheFrist; omega

/-- § 10 JournG: Kündigungsfrist in Monaten bei Auflassung der Zeitungsunternehmung: mindestens sechs Monate, aber nie
    weniger als die Frist nach § 4 (bei `jahre` vollendeten Jahren) oder die vereinbarte. -/
def kuendigungsfristAuflassung (vereinbart jahre : Nat) : Nat :=
  max 6 (massgeblicheFrist vereinbart (kuendigungsfristMonate jahre))

/-- § 10: Mindestens sechs Monate (für alle Vereinbarungen und Dienstjahre). -/
theorem auflassung_mindestens_sechs (v j : Nat) : 6 ≤ kuendigungsfristAuflassung v j := by
  unfold kuendigungsfristAuflassung; omega

/-- § 10: Die längere Frist nach § 4 oder Vertrag gilt, wenn sie über sechs Monaten liegt (für alle Werte). -/
theorem auflassung_laengere_gilt (v j : Nat) (h : 6 ≤ massgeblicheFrist v (kuendigungsfristMonate j)) :
    kuendigungsfristAuflassung v j = massgeblicheFrist v (kuendigungsfristMonate j) := by
  unfold kuendigungsfristAuflassung; omega

/-- Beispiele zu § 10: Nach drei Jahren (gesetzlich 3 Monate, nichts vereinbart) sechs Monate; nach 13 Jahren (zwölf Monate)
    bleibt es bei zwölf; bei vereinbarten acht Monaten und fünf Jahren acht. -/
theorem auflassung_beispiele :
    kuendigungsfristAuflassung 0 3 = 6 ∧ kuendigungsfristAuflassung 0 13 = 12 ∧ kuendigungsfristAuflassung 8 5 = 8 := by decide

/-! ## Rechtsprechung: Auflassung und Konkurs -/

/-- Anlass der Kündigung durch die Zeitungsunternehmung (Eingabe für die Frist). -/
inductive Anlass where
  /-- Die Zeitungsunternehmung wird aufgelassen (§ 10 JournG). -/
  | auflassung
  /-- Der Konkurs ist eröffnet; nach RS0063083 keine Auflassung im Sinn des § 10. -/
  | konkurseroeffnung
  /-- Jeder andere Anlass. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Kündigungsfrist des Arbeitgebers in Monaten: bei `auflassung` § 10, sonst § 4 samt Vereinbarung (§ 14). -/
def fristNachAnlass (a : Anlass) (vereinbart jahre : Nat) : Nat :=
  match a with
  | .auflassung => kuendigungsfristAuflassung vereinbart jahre
  | .konkurseroeffnung => massgeblicheFrist vereinbart (kuendigungsfristMonate jahre)
  | .sonstiger => massgeblicheFrist vereinbart (kuendigungsfristMonate jahre)

/-- Rechtsprechungssatz zu RS0063083 (`konkurseroeffnung` und `sonstiger` rechnen absichtlich gleich: Der Rechtssatz sagt nur, was
    keine Auflassung ist): Nach Konkurseröffnung gilt bei drei Dienstjahren die Frist von drei Monaten, bei
    Auflassung sechs Monate. -/
theorem konkurs_keine_auflassung :
    fristNachAnlass .konkurseroeffnung 0 3 = 3 ∧ fristNachAnlass .auflassung 0 3 = 6 := by decide

/-- Die Frist bei Konkurseröffnung ist nie länger als bei Auflassung (für alle Eingaben). -/
theorem konkurs_hoechstens_auflassung (v j : Nat) :
    fristNachAnlass .konkurseroeffnung v j ≤ fristNachAnlass .auflassung v j := by
  simp only [fristNachAnlass, kuendigungsfristAuflassung]; omega

end AustrianLawLean.JournG.Kuendigung
