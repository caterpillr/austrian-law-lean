import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Offene Gesellschaft: Anmeldung, Gestaltungsfreiheit, Beteiligung und Nachschüsse (§§ 106 bis 109 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 106 (`NOR40069822`), § 107 (`NOR40069823`), § 108 (`NOR40165277`), § 109 (`NOR40165296`).

Die §§ 106 und 107 regeln die Anmeldung der offenen Gesellschaft zum Firmenbuch (Gericht, Inhalt, Anmeldepflichtige, Musterzeichnung). § 108 stellt die Rechtsverhältnisse der Gesellschafter untereinander unter den Gesellschaftsvertrag; die §§ 109 bis 122 gelten nur, soweit er nichts anderes bestimmt. § 109 regelt Beteiligung, Beiträge und Nachschüsse. Die Entstehung der Gesellschaft (§ 123) und die Haftung (§ 128) stehen im Modul `Personengesellschaften`; die folgenden Titel der §§ 110 bis 134 in den Modulen `OGGesellschafterpflichten`, `OGBeschlussfassung`, `OGGeschaeftsfuehrung`, `OGGewinnVertretung`, `OGHaftungEinwendungen` und `OGAufloesung`. Die Regel, dass der Gesellschaftsvertrag vorgeht (§ 108), ist hier als `massgeblich` ein Baustein für diese Module.

Zitate:
* **§ 106 UGB:**
  * § 106 Satz 1: „Die Gesellschaft ist bei dem Gericht, in dessen Sprengel sie ihren Sitz hat, zur Eintragung in das Firmenbuch anzumelden.“
  * § 106 Satz 2: „Die Anmeldung hat die in § 3 Z 2 bis 4, 5, 7, 8 und 16, gegebenenfalls auch die in § 3 Z 6, 9, 11 und 15 und § 4 Z 2, 3, 5 und 7 FBG genannten Tatsachen zu enthalten.“
* **§ 107 UGB:**
  * § 107 Abs 1: „Die Anmeldungen sind von sämtlichen Gesellschaftern zu bewirken.“
  * § 107 Abs 2: „Die Gesellschafter, welche die Gesellschaft vertreten sollen, haben ihre Namensunterschrift zur Aufbewahrung bei Gericht zu zeichnen.“
* **§ 108 UGB:**
  * § 108: „Die Rechtsverhältnisse der Gesellschafter untereinander richten sich nach dem Gesellschaftsvertrag; die Vorschriften der §§ 109 bis 122 finden nur insoweit Anwendung, als nicht durch den Gesellschaftsvertrag anderes bestimmt ist.“
* **§ 109 UGB:**
  * § 109 Abs 1 Satz 1: „Soweit die Gesellschafter nichts anderes vereinbart haben, bestimmt sich ihre Beteiligung an der Gesellschaft nach dem Verhältnis des Wertes der vereinbarten Einlagen (Kapitalanteil).“
  * § 109 Abs 1 Satz 2: „Im Zweifel sind die Gesellschafter zu gleichen Teilen beteiligt.“
  * § 109 Abs 2 Satz 1: „Soweit nichts anderes vereinbart ist, sind die Gesellschafter im gleichen Ausmaß zur Mitwirkung an der Förderung des Gesellschaftszwecks verpflichtet.“
  * § 109 Abs 2 Satz 2: „Der Beitrag eines Gesellschafters kann sich auch auf die Leistung von Diensten beschränken (Arbeitsgesellschafter).“
  * § 109 Abs 3: „Die Gesellschafter sind nicht verpflichtet, Nachschüsse zur vertraglich zugesagten Einlage zu leisten.“
  * § 109 Abs 4 Satz 1: „Auch ohne Vereinbarung im Gesellschaftsvertrag können die Gesellschafter mit Stimmenmehrheit die Leistung von Nachschüssen im Verhältnis ihrer Kapitalanteile beschließen, wenn die Fortführung der Gesellschaft sonst nicht möglich wäre.“
  * § 109 Abs 4 Satz 2: „Ein Gesellschafter, der dem Beschluss nicht zugestimmt hat und den Nachschuss nicht leistet, kann innerhalb angemessener Frist aus der Gesellschaft austreten oder aufgrund einer Klage der übrigen Gesellschafter vom Gericht ausgeschlossen werden.“
  * § 109 Abs 4 Satz 3: „Auf das Austrittsrecht kann im Vorhinein nicht verzichtet werden.“
  * § 109 Abs 4 Satz 4: „Für die Auseinandersetzung mit dem ausgetretenen oder ausgeschlossenen Gesellschafter und für die Ermittlung seiner Beteiligung an schwebenden Geschäften ist der Zeitpunkt der Beschlussfassung über die Nachschusspflicht maßgeblich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 106 (1 Treffer), § 107 (4 Treffer), § 108 (5 Treffer), § 109 (1 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut (nur die gelesenen Sätze):
* **RS0111762** (`ECLI:AT:OGH0002:1999:RS0111762`, 6Ob328/98y; 6Ob149/03k; 6Ob90/08s; 6Ob214/25a; 2026-02-24), zu § 107 Abs 1: »Die alle Gesellschafter einer OHG treffende öffentlich-rechtliche Anmeldungspflicht ist - bei Vorliegen der gesetzlichen Voraussetzungen - zwingend und im Wege des Zwangsstrafenverfahrens erzwingbar. Sie besteht auch noch nach Auflösung der Gesellschaft.« Im Modell: `OGAnmeldungBeteiligung.anmeldepflicht_auch_nach_aufloesung`.
* **RS0061538** (`ECLI:AT:OGH0002:1994:RS0061538`, 6Ob4/94; 6Ob90/08s; 2008-05-08), zu § 107 Abs 1: »Es besteht eine öffentlich - rechtliche Pflicht sämtlicher Gesellschafter, die Sitzverlegung beim Firmenbuchgericht anzumelden; dies selbst dann, wenn die Veränderung erst während der Abwicklung der Gesellschaft eintritt.« Dieselbe Pflicht aller Gesellschafter für eine spätere Änderung; die Sitzverlegung selbst ist nicht eigens modelliert.
* **RI0100154** (`ECLI:AT:OLG0819:2023:RI0100154`, 3R37/23z; 2023-05-16; Rechtssatz einer Entscheidung des Berufungsgerichts), zu den §§ 106, 107 Abs 1: »Das korrespondierende Eintragungsbegehren der übrigen Gesellschafter:innen ist dann mangels Unterfertigung durch alle Gesellschafter:innen abzuweisen.« Das Modell verlangt die Anmeldung durch alle Gesellschafter (`OGAnmeldungBeteiligung.alleHabenAngemeldet`); ob eine Person Gesellschafter ist, ist dort Eingabe (siehe Spannungen).
* **RS0119012** (`ECLI:AT:OGH0002:2004:RS0119012`, 7Ob126/04m; 2Ob281/05w; 4Ob51/07i; 2007-05-22), zu § 107: Rechtssatz zur Feststellungsklage nach § 16 Abs 1 HGB (§ 228 ZPO): Verfahrensrecht, nicht modelliert.
* **RS0061585** (`ECLI:AT:OGH0002:1982:RS0061585`, 7Ob607/82 u. a.; 2024-06-18), zu § 108: »Der Gesellschaftsvertrag führt zu einer engen persönlichen Verbundenheit der Beteiligten.« Der Rechtssatz beschreibt die Treuepflicht und begrenzt die Gestaltungsfreiheit nicht ausdrücklich; die Treuepflicht und die Rechtssätze RS0107912, RS0061745, RS0107913 und RS0061582 (Treuepflicht, Interessenabwägung, Kündigungsrecht als eigennütziges Recht) stehen bei § 112 (Modul `OGGesellschafterpflichten`) und werden hier nicht als Schranke von § 108 modelliert (Wertungsfrage, nicht abgefragt, ob die Rechtsprechung Abweichungen im Vertrag begrenzt).
* **RS0022088** (`ECLI:AT:OGH0002:1986:RS0022088`, 7Ob635/86 u. a.; 2019-07-24), zu § 109: »Wird eine körperliche Sache in die Gesellschaft "quoad sortem" eingebracht, dh, daß der Eigentümer zwar sachenrechtlich verfügungsberechtigt bleibt, im Innenverhältnis zwischen den Gesellschaftern die Sache jedoch wie Eigentum der Gesellschafter behandelt werden soll, fällt sie im Falle der Auflösung der Gesellschaft im Zweifel nicht an den Eigentümer, sondern in die Liquidationsmasse.« Weiter: »Nur Sachen, die bloß "quoad usum", bloß zum Gebrauch, der Gesellschaft zur Verfügung gestellt wurden, fallen im Auflösungsfalle an den Eigentümer zurück.« Ein Rechtsprechungssatz über das Gesetz hinaus (der Text des § 109 nennt die Art der Einbringung nicht), modelliert als `OGAnmeldungBeteiligung.sacheBeiAufloesung`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 106 Satz 2: Der Satz nennt die Tatsachen des Firmenbuchgesetzes nur mit Nummern (§ 3 Z 2 bis 4, 5, 7, 8 und 16, gegebenenfalls Z 6, 9, 11 und 15, § 4 Z 2, 3, 5 und 7 FBG). Was diese Tatsachen sind, steht im FBG (nicht Teil dieses Pakets); das Modell prüft die Vollständigkeit nach Nummern. Welche der „gegebenenfalls“ geforderten Tatsachen im Einzelfall vorliegen, ist Eingabe.
* § 106 Satz 1: Ob der Sitz im Sprengel des Gerichts liegt, ist Eingabe (Zeichenkette für den Sprengel).
* § 107 Abs 1: „sämtlichen Gesellschaftern“: Wer Gesellschafter ist, kann streitig sein (der Rechtssatz RI0100154 betrifft Zweifel am Beitritt einer Gesellschafterin); das Modell nimmt die Liste der Gesellschafter als feststehend an.
* § 107 Abs 2: Wer „die Gesellschaft vertreten soll“, ergibt sich aus dem Gesellschaftsvertrag und § 125; das Modell nimmt das Merkmal als Eingabe je Gesellschafter.
* § 108: „nur insoweit“: Der Satz erfasst die §§ 109 bis 122. Für andere Vorschriften (etwa § 124 Abs 1 mit eigener Klausel zum Vorrang des Gesellschaftsvertrags) sagt § 108 nichts; `OGAnmeldungBeteiligung.quelleP108` gibt dort `none` (`Option.none`). Einzelne Vorschriften des Bereichs schließen Abweichungen selbst aus (etwa § 109 Abs 4 Satz 3, § 117 Abs 2 Satz 2, § 118 Abs 2): das ist eine feststehende Eingabe.
* § 109 Abs 1 Satz 1 und 2: Ein Arbeitsgesellschafter, dem der Gesellschaftsvertrag keinen Kapitalanteil zubilligt, hat keinen bestimmten Wert der Einlage. Der Text sagt nicht, ob dann Satz 1 mit dem Wert null (kein Anteil) oder Satz 2 („im Zweifel“ gleiche Teile) gilt. Das Modell gibt `offen`, solange ein Beitrag keinen bestimmten Wert hat (`OGAnmeldungBeteiligung.og_anmeldung_beteiligung_beispiele`); sind alle Werte null, gilt Satz 2 (gleiche Teile).
* § 109 Abs 4 Satz 1: „Im Verhältnis ihrer Kapitalanteile“ rechnet das Modell ganzzahlig und rundet je Anteil ab; ein Rest bleibt unverteilt (der Text nennt keine Rundungsregel). Ergeben die Kapitalanteile zusammen null und ist ein Betrag zu verteilen, ist die Verteilung `offen`.
* § 109 Abs 4 Satz 2: „innerhalb angemessener Frist“ ist eine Wertung; „kann“ gibt das Recht zum Austritt oder die Möglichkeit der Klage, nicht ihr Gelingen. Das Modell gibt Voraussetzungen, keine Entscheidung des Gerichts.
* § 109 Abs 3 und 4: „Auch ohne Vereinbarung im Gesellschaftsvertrag“ setzt voraus, dass der Gesellschaftsvertrag Nachschüsse vorsehen kann; das Modell nimmt an, dass eine vertragliche Nachschusspflicht besteht (und gilt), wenn sie vereinbart ist.

## Befunde

* **Anmeldung beim Gericht des Sitzes, Pflichttatsachen und Vollständigkeit (`OGAnmeldungBeteiligung.gericht_beispiele`, `OGAnmeldungBeteiligung.anmeldung_vollstaendig_beispiele`).**
* **Anmeldung durch sämtliche Gesellschafter, Pflicht auch nach der Auflösung, Musterzeichnung der Vertretenden (`OGAnmeldungBeteiligung.og_anmeldung_anmelder_beispiele`, `OGAnmeldungBeteiligung.anmeldepflicht_auch_nach_aufloesung`, `OGAnmeldungBeteiligung.og_anmeldung_zeichnung_beispiele`).**
* **Gesellschaftsvertrag geht vor, nur im Bereich der §§ 109 bis 122 (`OGAnmeldungBeteiligung.quelle_beispiele`, `OGAnmeldungBeteiligung.og_anmeldung_massgeblich_beispiele`).**
* **Beteiligung nach dem Wert der Einlagen, im Zweifel gleiche Teile, Arbeitsgesellschafter offen (`OGAnmeldungBeteiligung.og_anmeldung_beteiligung_beispiele`, `OGAnmeldungBeteiligung.arbeitsgesellschafter_ohne_anteil_offen`).**
* **Mitwirkung im gleichen Ausmaß, Einbringung quoad sortem und quoad usum (`OGAnmeldungBeteiligung.og_anmeldung_mitwirkung_beispiele`, `OGAnmeldungBeteiligung.og_anmeldung_einbringung_beispiele`).**
* **Nachschüsse: keine Pflicht ohne Vereinbarung oder Beschluss, Folgen der Weigerung, Verzicht, Stichtag (`OGAnmeldungBeteiligung.og_anmeldung_nachschuss_beispiele`, `OGAnmeldungBeteiligung.nachschuss_verteilung_beispiele`, `OGAnmeldungBeteiligung.nichtleistung_beispiele`, `OGAnmeldungBeteiligung.og_anmeldung_verzicht_beispiele`, `OGAnmeldungBeteiligung.stichtag_beispiele`).**

**Annahmen:** (1) Gesellschafter werden durch Zahlen bezeichnet; die Liste der Gesellschafter steht fest. (2) Beträge und Kapitalanteile sind ganze Zahlen (Cent), Teilungen runden ab. (3) „Im Zweifel“ in Satz 2 des Abs 1 wird nur angewandt, wenn alle Werte null sind; ein Beitrag ohne bestimmten Wert macht das Ergebnis `offen`. (4) Beschlüsse nach Abs 4 Satz 1 stehen als Tatsache (Mehrheit vorhanden) fest; wie die Mehrheit zu berechnen ist, regelt § 119 (Modul `OGBeschlussfassung`).

## Mutationstest

Geprüft am 16. Dezember 2026 mit `tools/mutiere.py`: 98 Mutanten, 86 gültig, 85 getötet, 1 überlebt, 12 ungültig. Der Überlebende vertauscht die Argumente von `Wertung.und` in `nachschusspflicht` und ist gleichwertig (kommutativ). Für `alleHabenAngemeldet`, `zeichnungspflichtige`, `massgeblich`, `beteiligungMitAbrede` und `stichtagAuseinandersetzung` gab es keinen gültigen Werkzeug-Mutanten; Handmutanten (`all` zu `any`, Filter umgekehrt, Vorrang des Vertrags entfernt, Abrede ignoriert, Stichtag auf den Austrittstag) werden von den zugehörigen Beispielsätzen getötet. Der Satz `arbeitsgesellschafter_ohne_anteil_offen` bindet einen Sonderfall (die Rechenregel prüft `og_anmeldung_beteiligung_beispiele`). Ungültige Mutanten übersetzen nicht und zählen nicht.

Nachtrag 22. Dezember 2026 (geändert: `nachschussVerteilung`): nur diese erneut mutiert, 8 Mutanten, 7 gültig, 7 getötet, 0 überlebt, 1 ungültig.

## Nicht modelliert

* Keine: Alle Absätze und Sätze der §§ 106 bis 109 sind einer Definition zugeordnet. Das Firmenbuchverfahren, die Zwangsstrafen und die Tatsachen des Firmenbuchgesetzes selbst stehen außerhalb dieser Paragraphen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 106 bis 109 UGB (offene Gesellschaft: Anmeldung, Gestaltungsfreiheit, Beteiligung, Nachschüsse), OGH RS0111762, RS0022088 | `anmeldung_vollstaendig_beispiele`, `anmeldepflicht_auch_nach_aufloesung`, `og_anmeldung_beteiligung_beispiele`, `arbeitsgesellschafter_ohne_anteil_offen`, `og_anmeldung_nachschuss_beispiele`

namespace AustrianLawLean.UGB.OGAnmeldungBeteiligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 106: Anmeldung -/

/-- § 106 Satz 1: Die Gesellschaft ist bei dem Gericht, in dessen Sprengel sie ihren Sitz hat, zur Eintragung anzumelden. Das Gericht ist zuständig, wenn sein Sprengel
    der Sprengel des Sitzes ist (beide als Zeichenketten).
    @key p106/t1/satz1 -/
def gerichtZustaendig (sitzSprengel gerichtSprengel : String) : Bool := sitzSprengel == gerichtSprengel

theorem gericht_beispiele :
    gerichtZustaendig "Wien" "Wien" = true ∧ gerichtZustaendig "Wien" "Graz" = false := by
  decide

/-- Die Tatsachen, die eine Anmeldung enthält: Nummern der Ziffern des § 3 und des § 4 des Firmenbuchgesetzes (FBG). -/
structure Anmeldung where
  /-- Die Ziffern des § 3 FBG, deren Tatsachen die Anmeldung enthält. -/
  z3 : List Nat
  /-- Die Ziffern des § 4 FBG, deren Tatsachen die Anmeldung enthält. -/
  z4 : List Nat
  deriving DecidableEq, Repr

/-- Die im Einzelfall vorliegenden („gegebenenfalls“ geforderten) Tatsachen nach Ziffern. -/
structure Vorliegend where
  /-- Ziffern des § 3 FBG. -/
  z3 : List Nat
  /-- Ziffern des § 4 FBG. -/
  z4 : List Nat
  deriving DecidableEq, Repr

/-- § 106 Satz 2: Die Anmeldung hat die in § 3 Z 2 bis 4, 5, 7, 8 und 16 FBG genannten Tatsachen zu enthalten, gegebenenfalls auch die in § 3 Z 6, 9, 11 und 15 und
    § 4 Z 2, 3, 5 und 7 FBG genannten. Das Ergebnis sind die erforderlichen Ziffern (§ 3, § 4), wobei die bedingten nur zählen, wenn sie im Einzelfall vorliegen.
    @key p106/t1/satz2 -/
def erforderlich (v : Vorliegend) : List Nat × List Nat :=
  ([2, 3, 4, 5, 7, 8, 16] ++ [6, 9, 11, 15].filter v.z3.contains, [2, 3, 5, 7].filter v.z4.contains)

/-- Die erforderlichen Ziffern, die die Anmeldung nicht enthält. -/
def fehlendeTatsachen (a : Anmeldung) (v : Vorliegend) : List Nat × List Nat :=
  ((erforderlich v).1.filter (fun n => !a.z3.contains n), (erforderlich v).2.filter (fun n => !a.z4.contains n))

/-- Die Anmeldung enthält alle erforderlichen Tatsachen. -/
def anmeldungVollstaendig (a : Anmeldung) (v : Vorliegend) : Bool := fehlendeTatsachen a v == ([], [])

theorem anmeldung_vollstaendig_beispiele :
    -- ohne bedingte Tatsachen genügen die Pflichtziffern des § 3
    anmeldungVollstaendig ⟨[2, 3, 4, 5, 7, 8, 16], []⟩ ⟨[], []⟩ = true ∧
    -- eine fehlende Pflichtziffer
    anmeldungVollstaendig ⟨[2, 3, 4, 5, 7, 8], []⟩ ⟨[], []⟩ = false ∧
    fehlendeTatsachen ⟨[2, 3, 4, 5, 7, 8], []⟩ ⟨[], []⟩ = ([16], []) ∧
    -- eine vorliegende bedingte Tatsache muss enthalten sein, eine nicht vorliegende nicht
    anmeldungVollstaendig ⟨[2, 3, 4, 5, 7, 8, 16], []⟩ ⟨[9], []⟩ = false ∧
    anmeldungVollstaendig ⟨[2, 3, 4, 5, 7, 8, 16, 9], []⟩ ⟨[9], []⟩ = true ∧
    -- bedingte Tatsachen nach § 4 FBG
    anmeldungVollstaendig ⟨[2, 3, 4, 5, 7, 8, 16], []⟩ ⟨[], [3]⟩ = false ∧
    anmeldungVollstaendig ⟨[2, 3, 4, 5, 7, 8, 16], [3]⟩ ⟨[], [3]⟩ = true ∧
    -- jede bedingte Ziffer wirkt
    (erforderlich ⟨[6, 9, 11, 15], [2, 3, 5, 7]⟩).1 = [2, 3, 4, 5, 7, 8, 16, 6, 9, 11, 15] ∧
    (erforderlich ⟨[6, 9, 11, 15], [2, 3, 5, 7]⟩).2 = [2, 3, 5, 7] := by
  decide

/-! ## § 107: Anmeldeverpflichtete -/

/-- § 107 Abs 1: Die Anmeldungen sind von sämtlichen Gesellschaftern zu bewirken: Jeder Gesellschafter (`gesellschafter`) muss unter den Anmeldenden sein.
    @key p107/abs1 -/
def alleHabenAngemeldet (gesellschafter anmelder : List Nat) : Bool := gesellschafter.all anmelder.contains

/-- RS0111762: Die Anmeldepflicht besteht auch noch nach der Auflösung der Gesellschaft (`_aufgeloest` ist unerheblich). -/
def anmeldepflichtBesteht (_aufgeloest : Bool) : Bool := true

theorem og_anmeldung_anmelder_beispiele :
    alleHabenAngemeldet [1, 2, 3] [3, 2, 1] = true ∧
    -- fehlt einer, ist die Anmeldung nicht von sämtlichen bewirkt (auch wenn ein Fremder mitwirkt)
    alleHabenAngemeldet [1, 2, 3] [1, 2] = false ∧ alleHabenAngemeldet [1, 2, 3] [1, 2, 4] = false ∧
    alleHabenAngemeldet [1, 2] [1, 2, 4] = true := by
  decide

theorem anmeldepflicht_auch_nach_aufloesung : anmeldepflichtBesteht true = true ∧ anmeldepflichtBesteht false = true := by decide

/-- § 107 Abs 2: Die Gesellschafter, welche die Gesellschaft vertreten sollen, haben ihre Namensunterschrift zur Aufbewahrung bei Gericht zu zeichnen. Aus der Liste
    der Gesellschafter mit dem Merkmal „soll vertreten“ sind das die zeichnungspflichtigen.
    @key p107/abs2 -/
def zeichnungspflichtige (gesellschafter : List (Nat × Bool)) : List Nat :=
  (gesellschafter.filter (fun g => g.2)).map (fun g => g.1)

theorem og_anmeldung_zeichnung_beispiele :
    zeichnungspflichtige [(1, true), (2, false), (3, true)] = [1, 3] ∧ zeichnungspflichtige [(1, false)] = [] ∧
    zeichnungspflichtige [] = [] := by
  decide

/-! ## § 108: Gestaltungsfreiheit -/

/-- Woraus sich ein Rechtsverhältnis der Gesellschafter untereinander ergibt. -/
inductive Quelle where
  /-- Aus dem Gesellschaftsvertrag. -/
  | gesellschaftsvertrag
  /-- Aus der gesetzlichen Regel. -/
  | gesetz
  deriving DecidableEq, Repr

/-- § 108: Die Rechtsverhältnisse der Gesellschafter untereinander richten sich nach dem Gesellschaftsvertrag; die Vorschriften der §§ 109 bis 122 finden nur insoweit
    Anwendung, als der Vertrag nichts anderes bestimmt. Für eine Vorschrift außerhalb dieses Bereichs sagt § 108 nichts (`none`); eine Vorschrift, die Abweichungen
    selbst ausschließt (`zwingendNachNorm`), geht vor.
    @key p108/t1 -/
def quelleP108 (paragraph : Nat) (vertragRegeltAnders zwingendNachNorm : Bool) : Option Quelle :=
  if 109 ≤ paragraph && paragraph ≤ 122 then
    some (if vertragRegeltAnders && !zwingendNachNorm then .gesellschaftsvertrag else .gesetz)
  else none

theorem quelle_beispiele :
    quelleP108 110 true false = some .gesellschaftsvertrag ∧ quelleP108 110 false false = some .gesetz ∧
    -- zwingende Vorschrift: das Gesetz bleibt
    quelleP108 118 true true = some .gesetz ∧
    -- Grenzen des Bereichs 109 bis 122
    quelleP108 109 true false = some .gesellschaftsvertrag ∧ quelleP108 122 true false = some .gesellschaftsvertrag ∧
    quelleP108 108 true false = none ∧ quelleP108 123 true false = none := by
  decide

/-- Der Baustein für den Vorrang des Gesellschaftsvertrags (§ 108): Ist im Vertrag etwas bestimmt (`vertraglich`), gilt es; sonst die gesetzliche Regel. -/
def massgeblich {α : Type} (vertraglich : Option α) (gesetzlich : α) : α := vertraglich.getD gesetzlich

theorem og_anmeldung_massgeblich_beispiele :
    massgeblich (some 3) 5 = 3 ∧ massgeblich (none : Option Nat) 5 = 5 ∧ massgeblich (some false) true = false := by
  decide

/-! ## § 109: Beteiligung, Beiträge, Nachschüsse -/

/-- Der Beitrag eines Gesellschafters (Abs 2): eine Einlage mit bestimmtem Wert (Cent) oder Dienste (Arbeitsgesellschafter), wobei der Gesellschaftsvertrag einen am Wert der
    Arbeit orientierten Kapitalanteil zubilligen kann.
    @key p109/abs2/satz2 -/
inductive Beitrag where
  /-- Eine Einlage mit dem Wert in Cent. -/
  | einlage (wert : Nat)
  /-- Dienste; `kapitalanteil` ist der zugebilligte Kapitalanteil, falls der Vertrag einen vorsieht. -/
  | dienste (kapitalanteil : Option Nat)
  deriving DecidableEq, Repr

/-- Der Kapitalanteil eines Beitrags, falls er einen bestimmten Wert hat. -/
def Beitrag.kapitalanteil : Beitrag → Option Nat
  | .einlage w => some w
  | .dienste k => k

/-- Das Ergebnis der Beteiligung. -/
inductive Beteiligung where
  /-- Beteiligung im Verhältnis der Zähler zum Nenner (Kapitalanteile). -/
  | nachKapitalanteilen (zaehler : List Nat) (nenner : Nat)
  /-- Gleiche Teile unter `anzahl` Gesellschaftern. -/
  | gleicheTeile (anzahl : Nat)
  /-- Das hängt von einer offenen Frage ab (siehe Spannungen). -/
  | offen
  deriving DecidableEq, Repr

/-- § 109 Abs 1: Soweit die Gesellschafter nichts anderes vereinbart haben, bestimmt sich ihre Beteiligung nach dem Verhältnis des Wertes der vereinbarten Einlagen
    (Kapitalanteil, Satz 1); im Zweifel sind sie zu gleichen Teilen beteiligt (Satz 2). Haben alle Beiträge einen bestimmten Wert und sind nicht alle null, gilt
    Satz 1; sind alle null, Satz 2; hat ein Beitrag keinen bestimmten Wert (Arbeitsgesellschafter ohne Kapitalanteil), ist das Ergebnis offen. Die Vereinbarung
    geht vor (`beteiligungMitAbrede`).
    @key p109/abs1/satz1, p109/abs1/satz2 -/
def beteiligung (beitraege : List Beitrag) : Beteiligung :=
  let kap := beitraege.map Beitrag.kapitalanteil
  if kap.all Option.isSome then
    (if (kap.filterMap id).sum == 0 then .gleicheTeile beitraege.length
     else .nachKapitalanteilen (kap.filterMap id) (kap.filterMap id).sum)
  else .offen

/-- Die Beteiligung unter Vorrang einer Vereinbarung (`vereinbart`). -/
def beteiligungMitAbrede (vereinbart : Option Beteiligung) (beitraege : List Beitrag) : Beteiligung :=
  massgeblich vereinbart (beteiligung beitraege)

theorem og_anmeldung_beteiligung_beispiele :
    beteiligung [.einlage 300, .einlage 100] = .nachKapitalanteilen [300, 100] 400 ∧
    beteiligung [.einlage 0, .einlage 0] = .gleicheTeile 2 ∧
    -- ein Arbeitsgesellschafter mit zugebilligtem Kapitalanteil zählt mit, ohne einen nicht
    beteiligung [.einlage 100, .dienste (some 100)] = .nachKapitalanteilen [100, 100] 200 ∧
    beteiligung [.einlage 100, .dienste none] = .offen ∧
    beteiligung [] = .gleicheTeile 0 ∧
    -- eine Vereinbarung geht vor
    beteiligungMitAbrede (some (.nachKapitalanteilen [1, 3] 4)) [.einlage 300, .einlage 100] = .nachKapitalanteilen [1, 3] 4 ∧
    beteiligungMitAbrede none [.einlage 300, .einlage 100] = .nachKapitalanteilen [300, 100] 400 := by
  decide

/-- Ein Arbeitsgesellschafter ohne Kapitalanteil macht die Beteiligung offen. -/
theorem arbeitsgesellschafter_ohne_anteil_offen (rest : List Beitrag) :
    beteiligung (.dienste none :: rest) = .offen := by
  simp [beteiligung, Beitrag.kapitalanteil]

/-- § 109 Abs 2 Satz 1: Soweit nichts anderes vereinbart ist, sind die Gesellschafter im gleichen Ausmaß zur Mitwirkung an der Förderung des Gesellschaftszwecks
    verpflichtet: je Gesellschafter das Gewicht 1, sonst das vereinbarte Ausmaß.
    @key p109/abs2/satz1 -/
def mitwirkungsausmass (vereinbart : Option (List Nat)) (anzahl : Nat) : List Nat := massgeblich vereinbart (List.replicate anzahl 1)

theorem og_anmeldung_mitwirkung_beispiele :
    mitwirkungsausmass none 3 = [1, 1, 1] ∧ mitwirkungsausmass (some [2, 1]) 2 = [2, 1] ∧ mitwirkungsausmass none 0 = [] := by
  decide

/-- Wie eine Sache in die Gesellschaft eingebracht wird (Rechtsprechung zu § 109). -/
inductive Einbringung where
  /-- „Quoad sortem“: Der Eigentümer bleibt verfügungsberechtigt, im Innenverhältnis wird die Sache wie Eigentum der Gesellschafter behandelt. -/
  | quoadSortem
  /-- „Quoad usum“: Die Sache wird bloß zum Gebrauch zur Verfügung gestellt. -/
  | quoadUsum
  deriving DecidableEq, Repr

/-- Wohin die Sache bei der Auflösung fällt. -/
inductive Zuordnung where
  /-- In die Liquidationsmasse. -/
  | liquidationsmasse
  /-- An den Eigentümer zurück. -/
  | eigentuemer
  deriving DecidableEq, Repr

/-- **Rechtsprechungssatz (RS0022088):** Quoad sortem eingebrachte Sachen fallen bei der Auflösung im Zweifel in die Liquidationsmasse, bloß zum Gebrauch (quoad usum)
    zur Verfügung gestellte an den Eigentümer zurück. Eine Abrede (`abrede`) geht vor, nach dem Grundsatz des § 108.
    @key p109/abs2/satz2 -/
def sacheBeiAufloesung (e : Einbringung) (abrede : Option Zuordnung) : Zuordnung :=
  massgeblich abrede (match e with | .quoadSortem => .liquidationsmasse | .quoadUsum => .eigentuemer)

theorem og_anmeldung_einbringung_beispiele :
    sacheBeiAufloesung .quoadSortem none = .liquidationsmasse ∧ sacheBeiAufloesung .quoadUsum none = .eigentuemer ∧
    sacheBeiAufloesung .quoadSortem (some .eigentuemer) = .eigentuemer ∧
    sacheBeiAufloesung .quoadUsum (some .liquidationsmasse) = .liquidationsmasse := by
  decide

/-- Ob eine Nachschusspflicht besteht. -/
inductive Nachschusspflicht where
  /-- Die Gesellschafter sind zu Nachschüssen verpflichtet. -/
  | besteht
  /-- Keine Pflicht zu Nachschüssen (Abs 3). -/
  | keine
  /-- Das hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 109 Abs 3: Die Gesellschafter sind nicht verpflichtet, Nachschüsse zur vertraglich zugesagten Einlage zu leisten. Abs 4 Satz 1: Auch ohne Vereinbarung im
    Gesellschaftsvertrag können sie mit Stimmenmehrheit Nachschüsse im Verhältnis der Kapitalanteile beschließen, wenn die Fortführung der Gesellschaft sonst nicht
    möglich wäre (`fortfuehrungSonstUnmoeglich`: Wertung); die Stimmenmehrheit (`stimmenmehrheitBeschluss`) ist ebenfalls eine Wertung, damit der Aufrufer das Ergebnis von `OGBeschlussfassung.mehrheit` (Enthaltungen) einsetzen kann. Ist die Pflicht im Vertrag vereinbart, besteht sie (Annahme).
    @key p109/abs3, p109/abs4/satz1 -/
def nachschusspflicht (imVertragVereinbart : Bool) (stimmenmehrheitBeschluss fortfuehrungSonstUnmoeglich : Wertung) : Nachschusspflicht :=
  if imVertragVereinbart then .besteht
  else
    match Wertung.und stimmenmehrheitBeschluss fortfuehrungSonstUnmoeglich with
    | .ja => .besteht
    | .nein => .keine
    | .offen => .offen

theorem og_anmeldung_nachschuss_beispiele :
    nachschusspflicht false .nein .ja = .keine ∧
    nachschusspflicht false .ja .ja = .besteht ∧ nachschusspflicht false .ja .nein = .keine ∧
    nachschusspflicht false .ja .offen = .offen ∧
    -- die Stimmenmehrheit ist eine Wertung (Enthaltungen, `OGBeschlussfassung.mehrheit`): offen bleibt offen
    nachschusspflicht false .offen .ja = .offen ∧ nachschusspflicht false .offen .nein = .keine ∧
    nachschusspflicht true .nein .nein = .besteht ∧ nachschusspflicht true .ja .nein = .besteht := by
  decide

/-- Das Ergebnis der Verteilung der Nachschüsse. -/
inductive Nachschussverteilung where
  /-- Die Beträge je Gesellschafter. -/
  | zugewiesen (betraege : List Nat)
  /-- Ein Betrag ist zu verteilen, aber die Kapitalanteile ergeben zusammen null: Es gibt kein Verhältnis. -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 4 Satz 1: Die beschlossenen Nachschüsse verteilen sich im Verhältnis der Kapitalanteile (ganzzahlig abgerundet; ein Rest aus dem Abrunden bleibt unverteilt). Ist ein Betrag
    zu verteilen und die Summe der Kapitalanteile null, gibt es kein Verhältnis (`offen`). -/
def nachschussVerteilung (betrag : Nat) (kapitalanteile : List Nat) : Nachschussverteilung :=
  if decide (0 < betrag) && kapitalanteile.sum == 0 then .offen
  else .zugewiesen (kapitalanteile.map (fun k => betrag * k / kapitalanteile.sum))

theorem nachschuss_verteilung_beispiele :
    nachschussVerteilung 1000 [60, 40] = .zugewiesen [600, 400] ∧ nachschussVerteilung 100 [1, 1, 1] = .zugewiesen [33, 33, 33] ∧
    -- Gewichtssumme null: mit Betrag offen, ohne Betrag ist nichts zu verteilen
    nachschussVerteilung 100 [] = .offen ∧ nachschussVerteilung 1 [0, 0] = .offen ∧
    nachschussVerteilung 0 [0, 0] = .zugewiesen [0, 0] := by
  decide

/-- Abs 4 Satz 2: Ein Gesellschafter, der dem Beschluss nicht zugestimmt und den Nachschuss nicht geleistet hat, kann innerhalb angemessener Frist (`innerhalbAngemessenerFrist`:
    Wertung) aus der Gesellschaft austreten. Hat er zugestimmt oder geleistet, gibt Satz 2 das Recht nicht (`none`).
    @key p109/abs4/satz2 -/
def austrittNachSatz2 (zugestimmt nachschussGeleistet : Bool) (innerhalbAngemessenerFrist : Wertung) : Option Wertung :=
  if !zugestimmt && !nachschussGeleistet then some innerhalbAngemessenerFrist else none

/-- Abs 4 Satz 2: Derselbe Gesellschafter kann auf Klage der übrigen Gesellschafter (`klageDerUebrigen`) vom Gericht ausgeschlossen werden: Das Ergebnis sagt, ob die
    Voraussetzungen vorliegen; ob das Gericht ausschließt, sagt der Text nicht („kann“). -/
def ausschlussVoraussetzungen (zugestimmt nachschussGeleistet klageDerUebrigen : Bool) : Option Bool :=
  if !zugestimmt && !nachschussGeleistet then some klageDerUebrigen else none

theorem nichtleistung_beispiele :
    austrittNachSatz2 false false .ja = some .ja ∧ austrittNachSatz2 false false .offen = some .offen ∧
    austrittNachSatz2 true false .ja = none ∧ austrittNachSatz2 false true .ja = none ∧
    ausschlussVoraussetzungen false false true = some true ∧ ausschlussVoraussetzungen false false false = some false ∧
    ausschlussVoraussetzungen true false true = none ∧ ausschlussVoraussetzungen false true true = none := by
  decide

/-- Abs 4 Satz 3: Auf das Austrittsrecht kann im Vorhinein nicht verzichtet werden. Ein Verzicht im Vorhinein ist unwirksam (`nein`); für einen späteren Verzicht sagt
    der Satz nichts (`offen`).
    @key p109/abs4/satz3 -/
def verzichtAufAustrittWirksam (imVorhinein : Bool) : Wertung := if imVorhinein then .nein else .offen

theorem og_anmeldung_verzicht_beispiele : verzichtAufAustrittWirksam true = .nein ∧ verzichtAufAustrittWirksam false = .offen := by decide

/-- Abs 4 Satz 4: Für die Auseinandersetzung mit dem ausgetretenen oder ausgeschlossenen Gesellschafter und die Ermittlung seiner Beteiligung an schwebenden
    Geschäften ist der Zeitpunkt der Beschlussfassung über die Nachschusspflicht maßgeblich, nicht der des Austritts oder Ausschlusses (`_austrittOderAusschluss`).
    @key p109/abs4/satz4 -/
def stichtagAuseinandersetzung (beschlussfassung : Datum) (_austrittOderAusschluss : Datum) : Datum := beschlussfassung

theorem stichtag_beispiele :
    stichtagAuseinandersetzung ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ = ⟨2026, 3, 1⟩ ∧
    stichtagAuseinandersetzung ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = ⟨2026, 3, 1⟩ ∧
    stichtagAuseinandersetzung ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ ≠ ⟨2026, 5, 1⟩ := by
  decide

end AustrianLawLean.UGB.OGAnmeldungBeteiligung
