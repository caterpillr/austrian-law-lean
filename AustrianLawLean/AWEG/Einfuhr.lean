import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Arzneiwaren-Einfuhr: Zweck, Bedenken und Reisemengen (§§ 3, 5, 11 Arzneiwareneinfuhrgesetz 2010)

Fassung: Arzneiwareneinfuhrgesetz 2010, Gesetzesnummer 20006868, geltende Fassung am 31. Dezember 2026 (RIS): § 3 (`NOR40120735`), § 5 (`NOR40256750`), § 11 (`NOR40259243`).

Zitate (Wortlaut der Fassung):
* **§ 3 Abs 1:** Die Einfuhr dosierter Arzneiwaren „ist, soweit dieses Bundesgesetz nichts anderes bestimmt, nur zulässig, wenn im Fall der Einfuhr eine Einfuhrbescheinigung
  ausgestellt wurde“.
* **§ 5 Abs 1:** „Eine Einfuhrbescheinigung gemäß § 3 darf nur für Arzneiwaren ausgestellt werden, die 1. zur Wiederausfuhr aus dem Bundesgebiet bestimmt sind, oder
  2. für wissenschaftliche Zwecke nicht zur Anwendung an Mensch oder Tier bestimmt sind, oder 3. zur Anwendung an Mensch oder Tier für medizinische, zahnmedizinische,
  veterinärmedizinische oder wissenschaftliche Zwecke benötigt werden.“
* **§ 5 Abs 2:** Bei Arzneispezialitäten im Fall des Abs 1 Z 3 „darf die Einfuhrbescheinigung nur ausgestellt werden, wenn diese 1. zur Durchführung von klinischen oder
  nichtklinischen Prüfungen oder klinischen Versuchen bestimmt sind, oder 2. zur ärztlichen, zahnärztlichen oder tierärztlichen Behandlung benötigt werden, weil der
  Behandlungserfolg mit einer in Österreich zugelassenen und verfügbaren Arzneispezialität oder Veterinärarzneispezialität voraussichtlich nicht erzielt werden kann.“
* **§ 5 Abs 3:** „Eine Einfuhrbescheinigung ist nur auszustellen, wenn gegen die Einfuhr der betreffenden Arzneiwaren aus gesundheitlichen Gründen keine Bedenken bestehen.“
* **§ 11 Abs 2:** „Die Ausnahme gemäß Abs. 1 Z 6 gilt nicht für in einem anderen Staat erworbene Arzneispezialitäten oder Veterinärarzneispezialitäten, die durch Reisende
  mit gewöhnlichem Wohnsitz (§ 4 Abs. 1 Z 8 ZollR-DG) im Inland in das Bundesgebiet eingeführt oder verbracht werden, wenn die mitgeführte Menge 1. drei für die Abgabe an
  Privatpersonen vorgesehene Handelspackungen einer Arzneispezialität übersteigt“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Annahmen (Lesart)

* **Zwecke sind Alternativen:** Die drei Zwecke des § 5 Abs 1 stehen nebeneinander („oder“). Die Anforderungen des Abs 2 gelten nur für Arzneispezialitäten und Veterinärarzneispezialitäten
  und Veterinärarzneispezialitäten im Fall der Z 3 (medizinischer Zweck); für andere Arzneiwaren ist die Prüfung nach Abs 2 ohne Wirkung und wird im Modell als erfüllt behandelt.
* **Bedenken (§ 5 Abs 3)** sind eine Wertung des Bundesamts. Das Modell nimmt sie als Eingabe; es entscheidet sie nicht.
* **Reise:** Die Ausnahme des § 11 Abs 1 Z 6 gilt nur, wenn die Menge dem üblichen persönlichen Bedarf entspricht; wie groß dieser Bedarf ist, sagt das Gesetz nicht.
  Die Grenze des Abs 2 (mehr als drei Handelspackungen) ist die einzige Zahl, die das Modell kennt.

## Rechtsprechung

Keine Entscheidung zum Arzneiwareneinfuhrgesetz 2010 gefunden: die Suche nach dem Gesetz (auch unter dem Titel ‚ArzneiwareneinfuhrG 1970‘) brachte im Volltext der neuesten
Treffer keine Entscheidung, die dieses Gesetz nennt.

## Befunde

* **Eine Einfuhrbescheinigung braucht den Zweck und die fehlenden Bedenken (`bescheinigungMoeglich`):** Keines von beiden kann die Bescheinigung allein tragen; fehlt einer
  der beiden, ist sie ohne Auflagen nach § 5 Abs 5 nicht möglich (`nein`). Ist einer offen, bleibt es offen.
* **Ohne Zweck entsteht nichts (`kein_zweck_kein_grund`):** Sind alle drei Zwecke ausgeschlossen, ist es ausgeschlossen, egal ob es eine Spezialität ist.
* **Die Reiseausnahme endet bei vier Packungen (`reiseAusnahmeAusgeschlossen`):** Die Gegenausnahme des Abs 2 Z 1 gilt nur für Reisende mit Wohnsitz im Inland und im Ausland erworbene Ware; dort schließt mehr als drei Handelspackungen die Reiseausnahme des Abs 1 Z 6 aus. Ob die Ausnahme dann greift, sagt das Gesetz nicht: Die Ausnahme ist nur ausgeschlossen, nicht erlaubt.

## Nicht modelliert

* § 3 Abs 2, § 4 (Antragsberechtigung) und § 5 Abs 4 bis 5 (Gutachten, Abweisung, Auflagen). § 5 Abs 5 gibt dem Bundesamt Auflagen auf, das Modell rechnet keine Auflagen.
* § 11 Abs 1 Z 1 (zugelassene Spezialitäten: §§ 3 bis 10 gelten dann nicht) und § 11 Abs 2 Z 2 (Tierarznei über dem Bedarf des Tieres).
* § 11 Abs 1 mit seinen Ziffern außer Z 1 und Z 6 (Zulassung in der EU, Katastrophenhilfe, Forschungseinrichtungen, Muster, Übersiedlungsgut u. a.) und Abs 3 bis 7.
* § 23 (Verordnungsermächtigung in Krisen, höchstens sechs Monate) und die Strafen (Modul `AWEG/Strafen`).
* Die Fassung vor 1. Jänner 2024 ist nicht verglichen.

## Geltungsbeginn

Die Regeln gelten in der Fassung des RIS. § 11 Abs 1 Z 6 und Abs 2 nennt die Übergangsbestimmung § 26 Abs 8 (Fassung von BGBl. I Nr. 186/2023, ab 1. Jänner 2024).
§ 5 Abs 1 und 3 sind dort nicht genannt: ob sie seit 2010 unverändert sind, ist nicht verglichen. `inGeltung` zeigt den Tag; die Ergebnisfunktionen rufen es nicht auf, Sachverhalte vor 2024 sind nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 5, 11 Abs 1 Z 6 und Abs 2 AWEG (Zweck als Alternativen, Spezialität nur mit Prüfung oder Behandlung, Bedenken, Reisemenge von drei Packungen) | `zweck_beispiele`, `bescheinigung_beispiele`, `reise_beispiele`, `kein_zweck_kein_grund`

namespace AustrianLawLean.AWEG.Einfuhr

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Der Tag, ab dem die Regeln dieses Moduls in der geprüften Fassung gelten (1. Jänner 2024). -/
def geltungsbeginn : Datum := ⟨2024, 1, 1⟩

/-- `ja` ab dem Geltungsbeginn. Davor kennt das Modell die frühere Fassung nicht und gibt `offen`, nie ein Ergebnis aus der neuen Fassung. -/
def inGeltung (tag : Datum) : Wertung :=
  if Datum.le geltungsbeginn tag then ja else offen

/-- Zweck nach § 5 Abs 1 und, für Arzneispezialitäten und Veterinärarzneispezialitäten im Fall der Z 3, nach § 5 Abs 2. `wiederausfuhr`, `wissenschaftlich` und `medizinisch` sind die Zweck-Wertungen
    der Z 1, Z 2 und Z 3, `pruefungOderBehandlung` die des Abs 2 (Prüfung oder Behandlung ohne verfügbare inländische Spezialität); `spezialitaet` ist
    eine Tatsache. Ist keine Spezialität, gilt Abs 2 nicht und die Prüfung ist ohne Wirkung. -/
def zweckZulaessig (wiederausfuhr wissenschaftlich medizinisch pruefungOderBehandlung : Wertung) (spezialitaet : Bool) : Wertung :=
  let z3 := if spezialitaet then pruefungOderBehandlung else ja
  oder wiederausfuhr (oder wissenschaftlich (und medizinisch z3))

/-- Die Bescheinigung darf nur ausgestellt werden, wenn der Zweck passt (§ 5 Abs 1 und 2) und keine gesundheitlichen Bedenken bestehen (§ 5 Abs 3). Beides
    ist notwendig, daher `und`. Es sind nur notwendige Bedingungen (§ 4 und § 5 Abs 4 sind nicht geprüft); `nein` heißt „nicht ohne Auflagen nach § 5 Abs 5“. Die Bedenken sind eine Wertung, keine Voreinstellung. -/
def bescheinigungMoeglich (zweck bedenkenfrei : Wertung) : Wertung :=
  und zweck bedenkenfrei

/-- § 11 Abs 2 Z 1: Die Reiseausnahme des Abs 1 Z 6 gilt nicht für im Ausland erworbene Arzneispezialitäten von Reisenden mit Wohnsitz im Inland, wenn
    sie mehr als drei Handelspackungen mitführen. `true` bedeutet: die Ausnahme ist ausgeschlossen, nicht: sie ist erlaubt. -/
def reiseAusnahmeAusgeschlossen (wohnsitzImInland gekauftImAusland : Bool) (packungen : Nat) : Bool :=
  wohnsitzImInland && gekauftImAusland && decide (3 < packungen)

/-- Ausgewiesen: Sind alle Zwecke ausgeschlossen, gibt es keine Bescheinigung, auch nicht für eine Spezialität mit Prüfzweck (die Prüfung nach Abs 2 setzt
    einen Zweck nach Abs 1 Z 3 voraus, sie begründet keinen eigenen). -/
theorem kein_zweck_kein_grund (sp : Bool) : zweckZulaessig .nein .nein .nein .nein sp = .nein := by
  cases sp <;> decide

/-- Ausgewiesen: Ohne Bedenkenfreiheit gibt es die Bescheinigung nach § 5 Abs 3 nicht. Nach § 5 Abs 5 kann das Bundesamt sie trotzdem mit Auflagen erteilen; das ist nicht modelliert, daher heißt `nein` nur: ohne Auflagen. -/
theorem bedenken_schliesst_aus (z : Wertung) : bescheinigungMoeglich z .nein = .nein := by
  cases z <;> decide

/-- Beispiele: Eine Spezialität für die Behandlung, für die es in Österreich keine verfügbare Spezialität gibt, ist zulässig; eine Spezialität mit
    medizinischem Zweck, aber ohne Prüfung und ohne Versorgungslücke, nicht. Für keine Spezialität (`false`) entscheidet Abs 2 nicht. -/
example : zweckZulaessig .nein .nein .ja .ja true = .ja ∧ zweckZulaessig .nein .nein .ja .nein true = .nein ∧
    zweckZulaessig .nein .nein .ja .nein false = .ja ∧ zweckZulaessig .nein .nein .offen .offen false = .offen := by
  decide

/-- Beispiele zur Bescheinigung: Zweck ja und keine Bedenken ergibt ja; Bedenken nein oder fehlende Feststellung ergibt nein beziehungsweise offen. -/
example : bescheinigungMoeglich .ja .ja = .ja ∧ bescheinigungMoeglich .ja .nein = .nein ∧ bescheinigungMoeglich .ja .offen = .offen := by
  decide

/-- Beispiele zur Reiseausnahme: vier Packungen eines im Ausland gekauften Arzneimittels bei einem Wohnsitz im Inland schließen die Ausnahme aus; drei nicht,
    und ein Reisender mit Wohnsitz im Ausland fällt nicht unter Abs 2 Z 1. -/
example : reiseAusnahmeAusgeschlossen true true 4 = true ∧ reiseAusnahmeAusgeschlossen true true 3 = false ∧
    reiseAusnahmeAusgeschlossen false true 4 = false := by
  decide

example : inGeltung ⟨2023, 12, 31⟩ = .offen ∧ inGeltung ⟨2024, 1, 1⟩ = .ja := by
  decide

end AustrianLawLean.AWEG.Einfuhr
