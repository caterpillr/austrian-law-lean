import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinde-Vertragsbedienstetengesetz Steiermark (GVBG 1962): Probe, Kündigungsgründe, vorzeitige Auflösung, Sonderurlaub

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Gemeinde-Vertragsbedienstetengesetz (GVBG, Gesetzesnummer 20001642), Gesamtfassung vom
26. Dezember 2026.

**§ 8 Abs 4 letzter Satz GVBG (LST40030905, in Kraft seit 16. Juni 2023):** „Bei einer Vertragsverlängerung für dieselbe
Funktion und dieselben Aufgaben gilt für das Dienstverhältnis keine neue Probezeit.“

**§ 33 GVBG (LST40027536, seit 9. Oktober 1962).** Abs 2: „Ein Dienstverhältnis auf Probe kann von jedem Vertragsteil
jederzeit gelöst werden.“ Abs 3: „Eine entgegen den Vorschriften des § 35 ausgesprochene Kündigung ist rechtsunwirksam. Eine
entgegen den Vorschriften des § 37 ausgesprochene Entlassung gilt als Kündigung, wenn der angeführte Auflösungsgrund einen
Kündigungsgrund im Sinne des § 35 Abs. 2 darstellt; liegt auch kein Kündigungsgrund vor, so ist die ausgesprochene Entlassung
rechtsunwirksam.“

**§ 35 Abs 2 GVBG (LST40027538, in Kraft seit 14. Oktober 2020):** Ein Grund, der nach der Frist des Abs 1 zur Kündigung
berechtigt, liegt „insbesondere vor“: a) gröbliche Verletzung der Dienstpflicht, „sofern nicht die Entlassung in Frage
kommt“; b) Ungeeignetheit; c) Arbeitserfolg trotz Ermahnungen nicht erreicht (mit demselben Vorbehalt); d) Handlungsunfähigkeit;
e) abträgliches Verhalten (mit Vorbehalt); f) Änderung von Arbeitsumfang, Organisation oder Arbeitsbedingungen, „es sei denn,
dass das Dienstverhältnis des Vertragsbediensteten zur Gemeinde bereits zehn Jahre ununterbrochen gedauert hat“; g) wenn vor
dem Ende des Dienstverhältnisses das Anfallsalter der gesetzlichen Pensionsversicherung erreicht ist; h) wenn das 65.
Lebensjahr vollendet ist und ein Anspruch auf einen Ruhegenuss besteht oder mit Erfolg geltend gemacht werden kann.

**§ 36 Abs 3 GVBG (LST40027539):** „Während der Kündigungsfrist sind dem Vertragsbediensteten auf sein Verlangen wöchentlich
mindestens 8 Arbeitsstunden zum Aufsuchen eines neuen Dienstpostens ohne Schmälerung des Entgeltes freizugeben.“

**§ 37 GVBG (LST40027540, in Kraft seit 14. Oktober 2020).** Abs 3: Ein strafgerichtliches Urteil, das den Verlust jedes
öffentlichen Amtes unmittelbar zur Folge hat, löst das Dienstverhältnis mit Rechtskraft auf. Abs 4: Dasselbe gilt „bei
Vertragsbediensteten in einer gemäß § 4a vorbehaltenen Verwendung für den Fall des Verlustes der österreichischen
Staatsbürgerschaft“, und bei anderen beim Verlust der österreichischen Staatsbürgerschaft oder der eines erfassten Landes (§ 2
Abs 1 lit a Z 2), wenn keine andere erfasste Staatsangehörigkeit bleibt und keine Nachsicht vor dem Verlust erteilt ist.
Abs 5: Austritt „insbesondere“, wenn die oder der Bedienstete zur Dienstleistung unfähig wird, sie ohne Schaden für die
Gesundheit nicht fortsetzen kann oder Anspruch auf Alterspension oder vorzeitige Alterspension bei langer Versicherungsdauer
hat.

**§ 30 GVBG (LST40027526, in Kraft seit 1. März 2015).** Abs 2: Sonderurlaub zur Pflege eines im gemeinsamen Haushalt
lebenden behinderten Kindes (erhöhte Familienbeihilfe) „im Ausmaß von bis zu fünf Arbeitstagen im Kalenderjahr zu gewähren.“
Abs 4: „Der Sonderurlaub darf nur gewährt werden, wenn keine zwingenden dienstlichen Erfordernisse entgegenstehen“. Abs 5: Ein
ununterbrochener Sonderurlaub von mehr als drei Monaten „bedarf der Zustimmung des Gemeinderates.“

## Geltungsbeginn

Die §§ 35 und 37 stehen in der seit dem 14. Oktober 2020 geltenden Fassung (§ 43 Abs 17 GVBG, LGBl. Nr. 90/2020, dort lit a
des § 35 Abs 2 und § 37 Abs 5); die Funktionen dazu nehmen den Tag der Erklärung oder des Ereignisses als `stichtag` und geben
davor `none`. Bei `urteilLoestAuf` zählt der Tag der Frage; `entlassungsFolge` hat kein Datum. § 30 gilt in dieser Fassung seit dem 1. März 2015. Die §§ 33 und 36 Abs 3 sind seit 1962 unverändert.

## Lesarten

* **Katalog des § 35 Abs 2 („insbesondere“):** Ist eine Ziffer nicht erfüllt, folgt daraus nicht, dass kein Grund vorliegt
  (`offen`). Die Ausnahme zur lit f („es sei denn“) schließt nur die Berufung auf lit f aus; auch dann bleibt die Antwort `offen`.
* **Vorbehalt der Entlassung (lit a, c, e):** Kommt die Entlassung in Frage, trägt die Ziffer die Kündigung nicht.
* **Entlassung als Kündigung (§ 33 Abs 3 Satz 2):** Ob die umgedeutete Kündigung die Form und Begründung des § 35 Abs 1 braucht,
  sagt der Satz nicht.
* **Zehn Jahre (lit f):** `ununterbrocheneMonate` ist die Dauer beim Ausspruch der Kündigung („bereits … gedauert hat“).
* **Sonderurlaub (Abs 2 und 4):** Abs 2 sagt „zu gewähren“, Abs 4 „darf nur gewährt werden“, wenn keine zwingenden
  Erfordernisse entgegenstehen; das Modell folgt Abs 4 als Schranke (bei feststehenden Erfordernissen 0 Tage).

## Befunde

* **Entlassung: drei Ausgänge (`stmk_entlassung_dreistufig`):** Eine Entlassung ohne Entlassungsgrund bleibt als Kündigung
  wirksam, wenn der Grund zur Kündigung berechtigt; sonst ist sie unwirksam.
* **Zehn Jahre schützen nur vor lit f (`stmk_organisationsgrund_grenze`).**

## Rechtsprechung

Abfragen (RIS, 26. 12. 2026), Entscheidungstexte der Justiz: ‚Gemeinde-Vertragsbedienstetengesetz Entlassung‘ (18 Treffer),
‚… Kündigung Salzburg‘ (3), ‚… Urlaub Erkrankung‘ (0), ‚Gemeindevertragsbedienstetengesetz Ausbildungskosten‘ (1, anderes Land);
Rechtssätze zu ‚Stmk GVBG §35‘, ‚Sbg Gem-VBG §116‘ und ‚§119‘: keine Treffer. Die Treffer wurden nur auf Fundstellen zu den
modellierten Bestimmungen durchsucht. OGH 9ObA46/20k (ECLI:AT:OGH0002:2020:009OBA00046.20K.0729.000) betraf Entlassung und
Eventualkündigung nach dem Stmk G-VBG, bei der die Vorinstanzen keinen Entlassungs- oder Kündigungsgrund sahen.

## Nicht modelliert

* § 33 Abs 1 (Aufzählung der Endigungsarten), Abs 2 (jederzeitige Lösung auf Probe ohne Rechengröße), Abs 4 (Zeugnis), § 34
  (Zeitablauf).
* § 35 Abs 3 (Kündigungsbeschränkungen bei Mutterschaft: allgemeine Gesetze).
* § 37 Abs 1 (wichtiger Grund) und Abs 2 (Entlassungsgründe lit a bis e: Wertungen ohne Rechengröße).
* § 30 Abs 1 und 3 (Ermessen, volle Bezüge).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 Abs 4, 30, 33, 35 Abs 2, 36 Abs 3, 37 GVBG (Steiermark) | `stmk_entlassung_dreistufig`, `stmk_staatsbuergerschaft`

namespace AustrianLawLean.StmkGVBG.Aufloesung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Fassung der §§ 35 und 37 seit dem 14. Oktober 2020. -/
def geltungsbeginn : Datum := ⟨2020, 10, 14⟩

/-- § 8 Abs 4 letzter Satz: `some false`: keine neue Probezeit, `none` in den anderen Fällen (dort sagt der Satz nichts). -/
def neueProbezeit (stichtag : Datum) (gleicheFunktion gleicheAufgaben : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2023, 6, 16⟩ then none
  else if gleicheFunktion && gleicheAufgaben then some false else none

/-- § 33 Abs 3 Satz 1: Kündigung entgegen § 35. -/
def kuendigungWirksamkeit (entgegenParagraph35 : Wertung) : Option Wertung :=
  match entgegenParagraph35 with
  | .ja => some .nein
  | .offen => some .offen
  | .nein => none

/-- Folge einer ausgesprochenen Entlassung. -/
inductive Entlassung where
  | entlassung
  | kuendigung
  | unwirksam
  | offen
  deriving DecidableEq, Repr

/-- § 33 Abs 3 Satz 2: `gerechtfertigt`: die Entlassung entspricht § 37; `kuendigungsgrund`: der angeführte Grund ist ein
Kündigungsgrund nach § 35 Abs 2. -/
def entlassungsFolge (gerechtfertigt kuendigungsgrund : Wertung) : Entlassung :=
  match gerechtfertigt, kuendigungsgrund with
  | .ja, _ => .entlassung
  | .offen, _ => .offen
  | .nein, .ja => .kuendigung
  | .nein, .nein => .unwirksam
  | .nein, .offen => .offen

/-- Ziffern des § 35 Abs 2. -/
inductive Grund where
  | a | b | c | d | e | f | g | h
  deriving DecidableEq, Repr

/-- Tatsachen zu einer Kündigung. -/
structure Lage where
  /-- Ununterbrochene Dauer zur Gemeinde in vollen Monaten. -/
  ununterbrocheneMonate : Nat
  /-- Der Tatbestand der Ziffer (ohne Ausnahme und Vorbehalt) ist erfüllt. -/
  tatbestand : Wertung
  /-- lit a, c, e: die Entlassung kommt in Frage. -/
  entlassungInFrage : Wertung
  /-- lit g: vor dem Ende des Dienstverhältnisses ist das Anfallsalter erreicht. -/
  anfallsalterErreicht : Bool
  /-- lit h: das 65. Lebensjahr ist vollendet. -/
  vollendet65 : Bool
  /-- lit h: Anspruch auf Ruhegenuss besteht oder ist mit Erfolg geltend zu machen. -/
  ruhegenuss : Wertung

/-- § 35 Abs 2: Trägt die Ziffer die Kündigung? `nein` heißt nur: Die Ziffer trägt nicht. `none` vor dem 14. Oktober 2020. -/
def zifferTraegt (stichtag : Datum) (z : Grund) (l : Lage) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else some <| match z with
    | .a | .c | .e => Wertung.und l.tatbestand (Wertung.nicht l.entlassungInFrage)
    | .b | .d => l.tatbestand
    | .f => if 120 ≤ l.ununterbrocheneMonate then .nein else l.tatbestand
    | .g => .ofBool l.anfallsalterErreicht
    | .h => if l.vollendet65 then l.ruhegenuss else .nein

/-- § 35 Abs 2 („insbesondere“): Liegt ein Kündigungsgrund vor? Trägt die angeführte Ziffer, ist das `ja`, sonst bleibt es `offen`
(die Aufzählung ist nicht abschließend). -/
def kuendigungsgrund (stichtag : Datum) (z : Grund) (l : Lage) : Option Wertung :=
  (zifferTraegt stichtag z l).map fun w => if w = .ja then .ja else .offen

/-- § 36 Abs 3: Freizeit in Stunden, die während der Kündigungsfrist mindestens freizugeben ist. -/
def freizeitStunden (wochen : Nat) (verlangt : Bool) : Nat := if verlangt then 8 * wochen else 0

/-- § 37 Abs 3 und 4: Verlust der Staatsbürgerschaft. -/
structure Verlust where
  /-- Verwendung, die § 4a österreichischen Staatsbürgern vorbehält. -/
  vorbehalteneVerwendung : Bool
  /-- Die verlorene Staatsbürgerschaft ist die österreichische (sonst die eines erfassten Landes). -/
  oesterreichisch : Bool
  /-- Nach dem Verlust besteht die österreichische oder die Staatsbürgerschaft eines erfassten Landes. -/
  andereErfasste : Bool
  /-- Die Nachsicht nach § 2 Abs 2 wurde vor dem Verlust erteilt. -/
  nachsicht : Bool

/-- § 37 Abs 4: Löst der Verlust das Dienstverhältnis auf? Bei einer vorbehaltenen Verwendung nennt Z 1 nur den Verlust der
österreichischen Staatsbürgerschaft, sonst `none`. `none` auch vor dem 14. Oktober 2020. -/
def verlustLoestAuf (stichtag : Datum) (v : Verlust) : Option Bool :=
  if Datum.lt stichtag geltungsbeginn then none
  else if v.vorbehalteneVerwendung then
    if v.oesterreichisch then some true else none
  else some (!v.andereErfasste && !v.nachsicht)

/-- § 37 Abs 3: Ein Urteil mit Amtsverlust löst das Dienstverhältnis mit seiner Rechtskraft auf; ohne Rechtskraft nicht. -/
def urteilLoestAuf (tag : Datum) (rechtskraft : Option Datum) (amtsverlustFolge : Bool) : Option Bool :=
  if Datum.lt tag geltungsbeginn then none
  else some (amtsverlustFolge && rechtskraft.any fun r => Datum.le r tag)

/-- § 37 Abs 5 („insbesondere“): Austrittsgrund. `ja`, wenn einer der genannten Gründe vorliegt, sonst `offen`. -/
def austrittsgrund (stichtag : Datum) (dienstunfaehig gesundheitsschaden alterspensionsanspruch : Bool) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else some (if dienstunfaehig || gesundheitsschaden || alterspensionsanspruch then .ja else .offen)

/-- § 30 Abs 2 bis 4: auf Ansuchen noch zu gewährende Tage (höchstens fünf je Jahr und höchstens die dem Anlass angemessene
Dauer `angemesseneTage`): Sonderurlaub zur Pflege eines behinderten Kindes. `none` vor dem 1. März 2015
oder wenn offen ist, ob zwingende dienstliche Erfordernisse entgegenstehen. Stehen sie fest entgegen (Abs 4: „darf nur gewährt
werden“), ohne gemeinsamen Haushalt oder ohne erhöhte Familienbeihilfe 0. -/
def sonderurlaubKind (stichtag : Datum) (ansuchen gemeinsamerHaushalt erhoehteBeihilfe : Bool)
    (verbraucht angemesseneTage : Nat) (zwingendeErfordernisse : Wertung) : Option Nat :=
  if Datum.lt stichtag ⟨2015, 3, 1⟩ then none
  else if !(ansuchen && gemeinsamerHaushalt && erhoehteBeihilfe) then some 0
  else match zwingendeErfordernisse with
    | .nein => some (min angemesseneTage (5 - verbraucht))
    | .ja => some 0
    | .offen => none

/-- § 30 Abs 5: Braucht ein ununterbrochener Sonderurlaub vom `beginn` bis `ende` die Zustimmung des Gemeinderates (mehr als
drei Monate, Monatsrechnung)? `none` vor dem 1. März 2015 und, wenn der dritte Monat den Tag des Beginns nicht hat
(Beginn 31. März), für ein Ende am geklemmten letzten Tag (dort offen), und bei einem Ende vor dem Beginn. -/
def brauchtGemeinderat (beginn ende : Datum) : Option Bool :=
  if Datum.lt beginn ⟨2015, 3, 1⟩ || Datum.lt ende beginn then none
  else if (Datum.plusMonate beginn 3).tag < beginn.tag ∧ ende = Datum.plusMonate beginn 3 then none
  else some (Datum.lt (Datum.vortag (Datum.plusMonate beginn 3)) ende)

/-! ## Sätze -/

/-- § 33 Abs 3 Satz 2: die drei Ausgänge. -/
theorem stmk_entlassung_dreistufig :
    entlassungsFolge .ja .nein = .entlassung ∧ entlassungsFolge .nein .ja = .kuendigung ∧
    entlassungsFolge .nein .nein = .unwirksam ∧ entlassungsFolge .nein .offen = .offen ∧
    entlassungsFolge .offen .ja = .offen := by
  decide

/-- § 33 Abs 3 Satz 2: Eine nicht gerechtfertigte Entlassung ist nie eine wirksame Entlassung. -/
theorem stmk_entlassung_nie_wirksam (k : Wertung) : entlassungsFolge .nein k ≠ .entlassung := by
  cases k <;> decide

/-- Beispiel: Anwendung auf einen offenen Kündigungsgrund. -/
example : entlassungsFolge .nein .offen ≠ .entlassung := stmk_entlassung_nie_wirksam .offen

/-- § 33 Abs 3 Satz 1: entgegen § 35 unwirksam; zur Kündigung nach den Vorschriften sagt der Satz nichts. -/
theorem stmk_kuendigung_entgegen :
    kuendigungWirksamkeit .ja = some .nein ∧ kuendigungWirksamkeit .offen = some .offen ∧
    kuendigungWirksamkeit .nein = none := by
  decide

/-- § 8 Abs 4: keine neue Probezeit nur bei gleicher Funktion und gleichen Aufgaben. -/
theorem stmk_probezeit_verlaengerung :
    neueProbezeit ⟨2027, 1, 1⟩ true true = some false ∧ neueProbezeit ⟨2027, 1, 1⟩ true false = none ∧
    neueProbezeit ⟨2023, 6, 15⟩ true true = none := by
  decide

/-- Beispiellage: zehn Jahre, Organisationsänderung. -/
def beispielLage : Lage :=
  { ununterbrocheneMonate := 119, tatbestand := .ja, entlassungInFrage := .nein, anfallsalterErreicht := false,
    vollendet65 := false, ruhegenuss := .nein }

/-- § 35 Abs 2 lit f: bei 119 Monaten trägt die Ziffer, bei 120 nicht; dann bleibt der Kündigungsgrund offen. -/
theorem stmk_organisationsgrund_grenze :
    zifferTraegt ⟨2027, 1, 1⟩ .f beispielLage = some .ja ∧
    zifferTraegt ⟨2027, 1, 1⟩ .f { beispielLage with ununterbrocheneMonate := 120 } = some .nein ∧
    kuendigungsgrund ⟨2027, 1, 1⟩ .f { beispielLage with ununterbrocheneMonate := 120 } = some .offen ∧
    zifferTraegt ⟨2020, 10, 13⟩ .f beispielLage = none := by
  decide

/-- § 35 Abs 2: Vorbehalt der Entlassung bei lit a, c und e, nicht bei b; lit g und h. -/
theorem stmk_ziffern :
    zifferTraegt ⟨2027, 1, 1⟩ .a beispielLage = some .ja ∧
    zifferTraegt ⟨2027, 1, 1⟩ .a { beispielLage with entlassungInFrage := .ja } = some .nein ∧
    zifferTraegt ⟨2027, 1, 1⟩ .c { beispielLage with entlassungInFrage := .offen } = some .offen ∧
    zifferTraegt ⟨2027, 1, 1⟩ .b { beispielLage with entlassungInFrage := .ja } = some .ja ∧
    zifferTraegt ⟨2027, 1, 1⟩ .g beispielLage = some .nein ∧
    zifferTraegt ⟨2027, 1, 1⟩ .g { beispielLage with anfallsalterErreicht := true } = some .ja ∧
    zifferTraegt ⟨2027, 1, 1⟩ .h { beispielLage with vollendet65 := true, ruhegenuss := .offen } = some .offen ∧
    zifferTraegt ⟨2027, 1, 1⟩ .h { beispielLage with ruhegenuss := .ja } = some .nein := by
  decide

/-- § 36 Abs 3: acht Stunden je Woche der Frist, nur auf Verlangen. -/
theorem stmk_freizeit : freizeitStunden 4 true = 32 ∧ freizeitStunden 4 false = 0 := by
  decide

/-- § 37 Abs 4: Grenzfälle des Staatsbürgerschaftsverlusts. -/
theorem stmk_staatsbuergerschaft :
    verlustLoestAuf ⟨2027, 1, 1⟩ ⟨true, true, true, true⟩ = some true ∧
    verlustLoestAuf ⟨2027, 1, 1⟩ ⟨true, false, false, false⟩ = none ∧
    verlustLoestAuf ⟨2027, 1, 1⟩ ⟨false, true, false, false⟩ = some true ∧
    verlustLoestAuf ⟨2027, 1, 1⟩ ⟨false, true, true, false⟩ = some false ∧
    verlustLoestAuf ⟨2027, 1, 1⟩ ⟨false, false, false, true⟩ = some false ∧
    verlustLoestAuf ⟨2020, 10, 13⟩ ⟨false, true, false, false⟩ = none := by
  decide

/-- § 37 Abs 3: Rechtskraft, nicht Verkündung. -/
theorem stmk_urteil :
    urteilLoestAuf ⟨2027, 3, 1⟩ (some ⟨2027, 3, 1⟩) true = some true ∧
    urteilLoestAuf ⟨2027, 2, 28⟩ (some ⟨2027, 3, 1⟩) true = some false ∧
    urteilLoestAuf ⟨2027, 3, 1⟩ none true = some false ∧
    urteilLoestAuf ⟨2027, 3, 1⟩ (some ⟨2027, 3, 1⟩) false = some false := by
  decide

/-- § 37 Abs 5: Die genannten Gründe tragen; ihr Fehlen schließt andere nicht aus. -/
theorem stmk_austritt :
    austrittsgrund ⟨2027, 1, 1⟩ false false true = some .ja ∧ austrittsgrund ⟨2027, 1, 1⟩ false false false = some .offen ∧
    austrittsgrund ⟨2020, 10, 13⟩ true true true = none := by
  decide

/-- § 30 Abs 2 und 4: bis fünf Arbeitstage je Jahr; stehen zwingende Erfordernisse entgegen, 0; ist das offen, `none`. -/
theorem stmk_sonderurlaub :
    sonderurlaubKind ⟨2027, 1, 1⟩ true true true 0 5 .nein = some 5 ∧
    sonderurlaubKind ⟨2027, 1, 1⟩ true true true 3 5 .nein = some 2 ∧
    sonderurlaubKind ⟨2027, 1, 1⟩ true true true 0 1 .nein = some 1 ∧
    sonderurlaubKind ⟨2027, 1, 1⟩ false true true 0 5 .nein = some 0 ∧
    sonderurlaubKind ⟨2027, 1, 1⟩ true false true 0 5 .nein = some 0 ∧
    sonderurlaubKind ⟨2027, 1, 1⟩ true true false 0 5 .nein = some 0 ∧
    sonderurlaubKind ⟨2027, 1, 1⟩ true true true 0 5 .ja = some 0 ∧
    sonderurlaubKind ⟨2027, 1, 1⟩ true true true 0 5 .offen = none ∧
    sonderurlaubKind ⟨2015, 2, 28⟩ true true true 0 5 .nein = none := by
  decide

/-- § 30 Abs 5: drei Monate ab dem 1. Jänner reichen bis 31. März; der 1. April braucht den Gemeinderat. -/
theorem stmk_gemeinderat_grenze :
    brauchtGemeinderat ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ = some false ∧
    brauchtGemeinderat ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ = some true ∧
    brauchtGemeinderat ⟨2027, 3, 31⟩ ⟨2027, 6, 30⟩ = none ∧ brauchtGemeinderat ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = none ∧ brauchtGemeinderat ⟨2015, 2, 28⟩ ⟨2015, 3, 1⟩ = none := by
  decide

end AustrianLawLean.StmkGVBG.Aufloesung
