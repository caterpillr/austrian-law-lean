import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Unerlaubter Umgang mit Suchtgiften, Grenzmenge (§§ 27, 28, 28a, 28b SMG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Suchtmittelgesetz (Gesetzesnummer
10011040): § 27 (`NOR40180743`), § 28 (`NOR40176833`), § 28a (`NOR40093185`), § 28b (`NOR40176834`).
Suchtgift-Grenzmengenverordnung (Gesetzesnummer 10011056): § 1 (`NOR40122602`), § 2 (`NOR12141499`).

Gerechnet ist nur die heutige Rechtslage; die gerechneten §§ 27 bis 28b gelten so seit dem 1. Juni 2016. Für frühere Tage gibt das Modul keine verlässliche Antwort.

Zitate:
* **§ 27 Abs 1 SMG:** „Wer vorschriftswidrig 1. Suchtgift erwirbt, besitzt, erzeugt, befördert,
  einführt, ausführt oder einem anderen anbietet, überlässt oder verschafft, 2. Opiummohn, den
  Kokastrauch oder die Cannabispflanze zum Zweck der Suchtgiftgewinnung anbaut oder 3. psilocin-,
  psilotin- oder psilocybinhältige Pilze einem anderen anbietet, überlässt, verschafft oder zum Zweck
  des Suchtgiftmissbrauchs anbaut, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis
  zu 360 Tagessätzen zu bestrafen.“
* **§ 27 Abs 2 SMG:** „Wer jedoch die Straftat ausschließlich zum persönlichen Gebrauch begeht, ist mit
  Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 27 Abs 2a SMG:** „Mit Freiheitsstrafe bis zu zwei Jahren ist zu bestrafen, wer vorschriftswidrig
  in einem öffentlichen Verkehrsmittel, in einer dem öffentlichen Verkehr dienenden Anlage, auf einer
  öffentlichen Verkehrsfläche, in einem öffentlichen Gebäude oder sonst an einem allgemein
  zugänglichen Ort öffentlich oder unter Umständen, unter denen sein Verhalten geeignet ist, durch
  unmittelbare Wahrnehmung berechtigtes Ärgernis zu erregen, Suchtgift einem anderen gegen Entgelt
  anbietet, überlässt oder verschafft.“
* **§ 27 Abs 3 SMG:** „Mit Freiheitsstrafe bis zu drei Jahren ist zu bestrafen, wer eine Straftat nach
  Abs. 1 Z 1, Z 2 oder Abs. 2a gewerbsmäßig begeht.“
* **§ 27 Abs 4 SMG:** „Mit Freiheitsstrafe bis zu drei Jahren ist zu bestrafen, wer 1. durch eine
  Straftat nach Abs. 1 Z 1 oder 2 einem Minderjährigen den Gebrauch von Suchtgift ermöglicht und
  selbst volljährig und mehr als zwei Jahre älter als der Minderjährige ist oder 2. eine solche
  Straftat als Mitglied einer kriminellen Vereinigung begeht.“
* **§ 27 Abs 5 SMG:** „Wer jedoch an Suchtmittel gewöhnt ist und eine Straftat nach Abs. 3 oder Abs. 4
  Z 2 vorwiegend deshalb begeht, um sich für seinen persönlichen Gebrauch Suchtmittel oder Mittel zu
  deren Erwerb zu verschaffen, ist nur mit Freiheitsstrafe bis zu einem Jahr zu bestrafen.“
* **§ 28 Abs 1 SMG:** „Wer vorschriftswidrig Suchtgift in einer die Grenzmenge (§ 28b) übersteigenden
  Menge mit dem Vorsatz erwirbt, besitzt oder befördert, dass es in Verkehr gesetzt werde, ist mit
  Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 28 Abs 2 SMG:** „Mit Freiheitsstrafe bis zu fünf Jahren ist zu bestrafen, wer die Straftat nach
  Abs. 1 in Bezug auf Suchtgift in einer das Fünfzehnfache der Grenzmenge (§ 28b) übersteigenden Menge
  (großen Menge) begeht.“
* **§ 28 Abs 3 SMG:** „Mit Freiheitsstrafe von einem Jahr bis zu zehn Jahren ist zu bestrafen, wer die
  Straftat nach Abs. 1 als Mitglied einer kriminellen Vereinigung begeht.“
* **§ 28 Abs 4 SMG:** „Unter den in § 27 Abs. 5 genannten Voraussetzungen ist der Täter jedoch im Fall
  des Abs. 1 nur mit Freiheitsstrafe bis zu einem Jahr, im Fall des Abs. 2 nur mit Freiheitsstrafe bis
  zu drei Jahren und im Fall des Abs. 3 nur mit Freiheitsstrafe bis zu fünf Jahren zu bestrafen.“
* **§ 28a Abs 1 SMG:** „Wer vorschriftswidrig Suchtgift in einer die Grenzmenge (§ 28b) übersteigenden
  Menge erzeugt, einführt, ausführt oder einem anderen anbietet, überlässt oder verschafft, ist mit
  Freiheitsstrafe bis zu fünf Jahren zu bestrafen.“
* **§ 28a Abs 2 SMG:** „Mit Freiheitsstrafe von einem Jahr bis zu zehn Jahren ist zu bestrafen, wer die
  Straftat nach Abs. 1 1. gewerbsmäßig begeht und schon einmal wegen einer Straftat nach Abs. 1
  verurteilt worden ist, 2. als Mitglied einer kriminellen Vereinigung begeht oder 3. in Bezug auf
  Suchtgift in einer das Fünfzehnfache der Grenzmenge übersteigenden Menge (großen Menge) begeht.“
* **§ 28a Abs 3 SMG:** „Unter den in § 27 Abs. 5 genannten Voraussetzungen ist der Täter jedoch im Fall
  des Abs. 1 nur mit Freiheitsstrafe bis zu drei Jahren, im Fall des Abs. 2 nur mit Freiheitsstrafe
  bis zu fünf Jahren zu bestrafen.“
* **§ 28a Abs 4 SMG:** „Mit Freiheitsstrafe von einem bis zu fünfzehn Jahren ist zu bestrafen, wer die
  Straftat nach Abs. 1 1. als Mitglied einer kriminellen Vereinigung begeht und schon einmal wegen
  einer Straftat nach Abs. 1 verurteilt worden ist, 2. als Mitglied einer Verbindung einer größeren
  Zahl von Menschen zur Begehung solcher Straftaten begeht oder 3. in Bezug auf Suchtgift in einer das
  Fünfundzwanzigfache der Grenzmenge übersteigenden Menge begeht.“
* **§ 28a Abs 5 SMG:** „Mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger
  Freiheitsstrafe ist zu bestrafen, wer eine Straftat nach Abs. 1 begeht und in einer Verbindung einer
  größeren Zahl von Menschen zur Begehung solcher Straftaten führend tätig ist.“
* **§ 28b SMG:** „Der Bundesminister oder die Bundesministerin für Gesundheit hat im Einvernehmen mit
  dem Bundesminister oder der Bundesministerin für Justiz mit Verordnung für die einzelnen Suchtgifte,
  bezogen auf die Reinsubstanz des Wirkstoffes, die Untergrenze jener Menge festzusetzen, die geeignet
  ist, in großem Ausmaß eine Gefahr für das Leben oder die Gesundheit von Menschen herbeizuführen
  (Grenzmenge).“
* **§ 1 Suchtgift-Grenzmengenverordnung:** „Als Untergrenze jener Menge, die, bezogen auf die
  Reinsubstanz des Wirkstoffes geeignet ist, in großem Ausmaß eine Gefahr für das Leben oder die
  Gesundheit von Menschen herbeizuführen (Grenzmenge), wird für die einzelnen Suchtgifte, unter
  Bedachtnahme auch auf deren Eignung, Gewöhnung hervorzurufen, sowie auf das Gewöhnungsverhalten von
  Suchtkranken, die im Anhang dieser Verordnung jeweils angeführte Menge festgesetzt.“
* **§ 2 Suchtgift-Grenzmengenverordnung:** „Sofern hinsichtlich der im Anhang angeführten Suchtgifte
  das Bestehen von Salzen möglich ist, beziehen sich die Grenzmengen auf die Base des jeweiligen
  Suchtgiftes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "SMG §27"` und `"SMG §27 Abs2"` beim Justiz (OGH). Im Wortlaut der
Rechtssätze:
* **RS0124624** (ECLI:AT:OGH0002:2008:RS0124624): »Unter dem ‚ausschließlich persönlichen Gebrauch‘
  iSd Bestimmung des § 27 Abs 2 SMG ist nicht nur der Eigenkonsum, sondern auch das uneigennützige
  Handeln für den persönlichen Gebrauch eines anderen […] zu verstehen.« Das Modell kennt nur das
  Merkmal `persoenlicherGebrauch`; der Aufrufer entscheidet, ob es vorliegt.
* **RS0126214** (ECLI:AT:OGH0002:2010:RS0126214): Ob ausschließlich zum persönlichen Gebrauch gehandelt wurde, richtet sich nicht nach einer Gesamtbetrachtung, vielmehr ist »jeder einzelne […]
  Suchtgiftbezug gesondert zu betrachten«. Deshalb beschreibt eine `Tat` genau einen Bezug mit seiner
  eigenen Menge.
* **RS0131857** (ECLI:AT:OGH0002:2017:RS0131857): Die geringeren Strafdrohungen für den persönlichen Gebrauch (§§ 27 Abs 2 und 5, 28 Abs 4, 28a Abs 3 SMG) »beziehen sich auf den Strafsatz« und sind
  Gegenstand des Schuldspruchs. Das Modell rechnet daher den Strafsatz, nicht eine Strafbefugnis.

## Befunde

* **Die Grenzmenge trennt § 27 von §§ 28, 28a (`unter_grenzmenge_nur_27`):** Bis zur Grenzmenge
  (einschließlich) kommt nie § 28 oder § 28a in Frage, egal wie gewerbsmäßig oder organisiert die Tat
  ist; es bleibt bei § 27. Erst Mengen darüber öffnen §§ 28 und 28a.
* **Besitz einer großen Menge ist nicht automatisch Vorbereitung von Handel
  (`besitz_ueber_grenzmenge_ohne_vorsatz_bleibt_27`):** Wer mehr als die Grenzmenge nur besitzt,
  erwirbt oder befördert, fällt ohne den Vorsatz des Inverkehrsetzens weiter unter § 27, im Fall des
  persönlichen Gebrauchs also unter die Sechs-Monats-Drohung des Abs 2. Anders beim Erzeugen, Ein- und
  Ausführen sowie Anbieten, Überlassen und Verschaffen: dort genügt die Menge für § 28a
  (`ueber_grenzmenge_weitergabe_ist_28a`).
* **Persönlicher Gebrauch (`persoenlicher_gebrauch_hoechstens_sechs_monate`):** Ohne Qualifikation
  (gewerbsmäßig, kriminelle Vereinigung, öffentlich gegen Entgelt, Minderjährige) bleibt es bei
  höchstens sechs Monaten Freiheitsstrafe, neben der Geldstrafe.
* **Gewöhnung mildert nur (`gewoehnung_mildert_27`, `gewoehnung_mildert_28a`):** Die
  Privilegierung des § 27 Abs 5 mit den Verweisen in §§ 28 Abs 4 und 28a Abs 3 macht die Drohung nie
  strenger.
* **Fünfzehn- und Fünfundzwanzigfaches (`fuenfundzwanzigfach_ist_auch_fuenfzehnfach`):** Wer das
  Fünfundzwanzigfache der Grenzmenge übersteigt, übersteigt auch das Fünfzehnfache und die
  Grenzmenge selbst.

**Annahmen:** (1) Mengen sind Milligramm Reinsubstanz des Wirkstoffs (§ 28b); die Grenzmenge selbst
ist ein **Parameter**, denn sie steht im Anhang zur Verordnung und wird laufend angepasst (zuletzt
BGBl. II Nr. 320/2026). Die Beispielwerte unten sind **nicht** die Werte der Verordnung. (2)
„Freiheitsstrafe bis zu …“ ist als Höchstmaß mit Mindestmaß 0 modelliert; die Geldstrafe daneben
(§ 27 Abs 1, 2) wie in `StGB.AllgemeinerTeil.Strafdrohung` nicht gesondert. Bei mehreren
anwendbaren Absätzen gilt die höchste Drohung. (3) Aus § 28a Abs 5 (zehn bis zu zwanzig Jahren oder
lebenslang) wird `lebenslang`. (4) „Mehr als zwei Jahre älter“ (§ 27 Abs 4 Z 1) ist in ganzen
Lebensjahren gerechnet (Alter des Täters größer als Alter des Minderjährigen plus 2), tagesgenau ist
das nicht.

## Nicht modelliert

* „Vorschriftswidrig“ ist ein Parameter; die Verbotsnormen (§ 6 ff, Suchtgiftverordnung, Arzneimittel
  nach § 30 Abs 3) fehlen. Es gibt keine Aussage, was erlaubt ist, nur `nichtVorschriftswidrig`.
* Der Ausschluss vom Gastgewerbe nach § 13 Abs 1 Satz 2 GewO bei Verurteilungen nach §§ 28 bis 31a SMG
  (siehe `GewO/Gewerbe.lean`) und die Gewerbsmäßigkeit bei Handlungen außerhalb von § 27 Abs 1 Z 1, 2
  und Abs 2a (Abs 3 nennt nur diese).
* Der Anbau (§ 27 Abs 1 Z 2 und 3, § 28 Abs 1 Satz 2), psychotrope Stoffe (§§ 30, 31, 31a SMG mit
  der Grenzmenge nach § 31b), Vorläuferstoffe und Neue psychoaktive Substanzen (NPSG).
* Die Grenzmengenwerte im Anhang, die Berechnung der Reinsubstanz aus Rohgewicht und Reinheit,
  Gewerbsmäßigkeit (§ 70 StGB), kriminelle Vereinigung (§ 278 StGB) als eigene Tatbestände, Versuch,
  Konkurrenzen, Strafbemessung, Einziehung (§ 34 SMG), Zuständigkeit (Schöffengericht) und die
  Rücktritts- und Einstellungsregeln (siehe `SMG.Ruecktritt`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27, 28, 28a, 28b SMG, § 1 SGV, OGH RS0124624, RS0126214, RS0131857 | `unter_grenzmenge_nur_27`, `besitz_ueber_grenzmenge_ohne_vorsatz_bleibt_27`, `gewoehnung_mildert_27`

namespace AustrianLawLean.SMG.Suchtgift

open StGB.AllgemeinerTeil

/-- Was der Täter mit dem Suchtgift tut (§ 27 Abs 1 Z 1 SMG). -/
inductive Handlung where
  | erwerben
  | besitzen
  | erzeugen
  | befoerdern
  | einfuehren
  | ausfuehren
  | anbieten
  | ueberlassen
  | verschaffen
  deriving DecidableEq, Repr

/-- § 28a Abs 1 SMG nennt: erzeugen, einführen, ausführen, anbieten, überlassen, verschaffen. -/
def Handlung.nachAbs28a : Handlung → Bool
  | .erzeugen | .einfuehren | .ausfuehren | .anbieten | .ueberlassen | .verschaffen => true
  | _ => false

/-- § 28 Abs 1 SMG nennt: erwerben, besitzen, befördern (mit Vorsatz des Inverkehrsetzens). -/
def Handlung.nachAbs28 : Handlung → Bool
  | .erwerben | .besitzen | .befoerdern => true
  | _ => false

/-- § 27 Abs 2a SMG nennt nur: anbieten, überlassen, verschaffen („einem anderen gegen Entgelt“). -/
def Handlung.nachAbs2a : Handlung → Bool
  | .anbieten | .ueberlassen | .verschaffen => true
  | _ => false

/-- Jede Handlung des § 27 Abs 1 Z 1 steht in genau einer der Listen der §§ 28 und 28a. -/
theorem handlung_genau_28_oder_28a (h : Handlung) : h.nachAbs28a ≠ h.nachAbs28 := by
  cases h <;> decide

/-- Eine Menge Suchtgift mit der Grenzmenge, beides in Milligramm Reinsubstanz des Wirkstoffs
    (§ 28b SMG, § 1 Grenzmengenverordnung). Die Grenzmenge ist ein Parameter (steht im Anhang). -/
structure Menge where
  /-- Reinsubstanz des Wirkstoffs in Milligramm. -/
  reinsubstanzMg : Nat
  /-- Grenzmenge dieses Suchtgifts in Milligramm Reinsubstanz (§ 28b). -/
  grenzmengeMg : Nat
  deriving DecidableEq, Repr

/-- „in einer die Grenzmenge (§ 28b) übersteigenden Menge“ (§§ 28 Abs 1, 28a Abs 1). -/
def Menge.uebersteigt (m : Menge) : Bool := decide (m.grenzmengeMg < m.reinsubstanzMg)

/-- Das `k`-Fache der Grenzmenge übersteigende Menge: `k = 15` (große Menge, §§ 28 Abs 2,
    28a Abs 2 Z 3) und `k = 25` (§ 28a Abs 4 Z 3). -/
def Menge.uebersteigtVielfaches (m : Menge) (k : Nat) : Bool :=
  decide (k * m.grenzmengeMg < m.reinsubstanzMg)

/-- Sachverhalt eines einzelnen Suchtgiftbezugs (RS0126214). Alle Wertungen sind Parameter. -/
structure Tat where
  handlung : Handlung
  menge : Menge
  /-- „Vorschriftswidrig“ (§ 27 Abs 1 Eingang). Parameter. -/
  vorschriftswidrig : Bool := true
  /-- § 27 Abs 2: Die Tat geschieht ausschließlich zum persönlichen Gebrauch (RS0124624). -/
  persoenlicherGebrauch : Bool := false
  /-- § 28 Abs 1: Vorsatz, dass das Suchtgift in Verkehr gesetzt werde. -/
  vorsatzInverkehrsetzen : Bool := false
  /-- § 27 Abs 3, § 28a Abs 2 Z 1: gewerbsmäßig. -/
  gewerbsmaessig : Bool := false
  /-- § 27 Abs 4 Z 2, § 28 Abs 3, § 28a Abs 2 Z 2: als Mitglied einer kriminellen Vereinigung. -/
  kriminelleVereinigung : Bool := false
  /-- § 28a Abs 2 Z 1 und Abs 4 Z 1: schon einmal wegen einer Straftat nach § 28a Abs 1 verurteilt. -/
  vorverurteilt : Bool := false
  /-- § 28a Abs 4 Z 2: als Mitglied einer Verbindung einer größeren Zahl von Menschen. -/
  mitgliedVerbindung : Bool := false
  /-- § 28a Abs 5: in einer solchen Verbindung führend tätig. -/
  fuehrendInVerbindung : Bool := false
  /-- § 27 Abs 2a: öffentlich (oder Ärgernis erregend) und gegen Entgelt; wirkt nur bei den
      Handlungen anbieten, überlassen, verschaffen (`Tat.abs2a`). -/
  oeffentlichGegenEntgelt : Bool := false
  /-- § 27 Abs 5: an Suchtmittel gewöhnt und vorwiegend zur Beschaffung für den eigenen Gebrauch. -/
  gewoehntBeschaffung : Bool := false
  /-- § 27 Abs 4 Z 1: Alter des Minderjährigen, dem der Gebrauch ermöglicht wird (`none`: niemand). -/
  ermoeglichtMinderjaehrigem : Option Nat := none
  /-- Alter des Täters in Jahren (für § 27 Abs 4 Z 1). -/
  alterTaeter : Nat := 30
  deriving DecidableEq, Repr

/-- § 27 Abs 2a: öffentlich und gegen Entgelt, und zwar anbieten, überlassen oder verschaffen. Beim
    Besitzen, Erwerben usw. ändert die Öffentlichkeit die Drohung nicht. -/
def Tat.abs2a (t : Tat) : Bool := t.oeffentlichGegenEntgelt && t.handlung.nachAbs2a

/-- § 27 Abs 4 Z 1: Gebrauch einem Minderjährigen ermöglicht, Täter volljährig und mehr als zwei
    Jahre älter (in ganzen Lebensjahren gerechnet). -/
def Tat.abs4Z1 (t : Tat) : Bool :=
  match t.ermoeglichtMinderjaehrigem with
  | none => false
  | some a => decide (a < 18) && decide (18 ≤ t.alterTaeter) && decide (a + 2 < t.alterTaeter)

/-- Strafdrohung nach § 27 Abs 1 bis 5 SMG (Höchstmaß der Freiheitsstrafe in Monaten). -/
def drohung27 (t : Tat) : Strafdrohung :=
  if t.abs4Z1 then .freiheitsstrafeMonate 0 36                       -- Abs 4 Z 1: drei Jahre
  else if t.gewerbsmaessig || t.kriminelleVereinigung then            -- Abs 3, Abs 4 Z 2
    (if t.gewoehntBeschaffung then .freiheitsstrafeMonate 0 12        -- Abs 5: ein Jahr
     else .freiheitsstrafeMonate 0 36)                                -- drei Jahre
  else if t.abs2a then .freiheitsstrafeMonate 0 24              -- Abs 2a: zwei Jahre
  else if t.persoenlicherGebrauch then .freiheitsstrafeMonate 0 6     -- Abs 2: sechs Monate
  else .freiheitsstrafeMonate 0 12                                    -- Abs 1: ein Jahr

/-- Strafdrohung nach § 28 Abs 1 bis 4 SMG (Vorbereitung von Suchtgifthandel). -/
def drohung28 (t : Tat) : Strafdrohung :=
  if t.kriminelleVereinigung then                                      -- Abs 3
    (if t.gewoehntBeschaffung then .freiheitsstrafeMonate 0 60         -- Abs 4: fünf Jahre
     else .freiheitsstrafeMonate 12 120)                               -- ein bis zehn Jahre
  else if t.menge.uebersteigtVielfaches 15 then                        -- Abs 2: große Menge
    (if t.gewoehntBeschaffung then .freiheitsstrafeMonate 0 36         -- Abs 4: drei Jahre
     else .freiheitsstrafeMonate 0 60)                                 -- fünf Jahre
  else if t.gewoehntBeschaffung then .freiheitsstrafeMonate 0 12       -- Abs 4: ein Jahr
  else .freiheitsstrafeMonate 0 36                                     -- Abs 1: drei Jahre

/-- Strafdrohung nach § 28a Abs 1 bis 5 SMG (Suchtgifthandel). -/
def drohung28a (t : Tat) : Strafdrohung :=
  if t.fuehrendInVerbindung then .lebenslang                           -- Abs 5: 10 bis 20 J. oder lebenslang
  else if (t.kriminelleVereinigung && t.vorverurteilt) || t.mitgliedVerbindung
      || t.menge.uebersteigtVielfaches 25 then
    .freiheitsstrafeMonate 12 180                                      -- Abs 4: ein bis fünfzehn Jahre
  else if (t.gewerbsmaessig && t.vorverurteilt) || t.kriminelleVereinigung
      || t.menge.uebersteigtVielfaches 15 then                         -- Abs 2
    (if t.gewoehntBeschaffung then .freiheitsstrafeMonate 0 60         -- Abs 3: fünf Jahre
     else .freiheitsstrafeMonate 12 120)                               -- ein bis zehn Jahre
  else if t.gewoehntBeschaffung then .freiheitsstrafeMonate 0 36       -- Abs 3: drei Jahre
  else .freiheitsstrafeMonate 0 60                                     -- Abs 1: fünf Jahre

/-- Welche Strafnorm trägt die Tat? -/
inductive Norm where
  /-- § 27 SMG: unerlaubter Umgang mit Suchtgiften. -/
  | s27
  /-- § 28 SMG: Vorbereitung von Suchtgifthandel. -/
  | s28
  /-- § 28a SMG: Suchtgifthandel. -/
  | s28a
  deriving DecidableEq, Repr

/-- Ehrlicher Ergebnistyp: Wer nicht „vorschriftswidrig“ handelt, ist damit nicht straflos nach
    allen Gesetzen, sondern fällt nur aus diesen Normen heraus. -/
inductive Ergebnis where
  /-- Die Tat ist nicht vorschriftswidrig; §§ 27, 28, 28a SMG sind nicht erfüllt. -/
  | nichtVorschriftswidrig
  /-- Strafbar nach der Norm mit dieser Strafdrohung. -/
  | strafbar (norm : Norm) (drohung : Strafdrohung)
  deriving DecidableEq, Repr

/-- Einordnung einer Tat in §§ 27, 28, 28a SMG. Über der Grenzmenge gehen §§ 28a (bei den dort
    genannten Handlungen) und 28 (bei Erwerb, Besitz, Beförderung mit Inverkehrsetzungsvorsatz)
    dem § 27 vor; sonst gilt § 27. -/
def ergebnis (t : Tat) : Ergebnis :=
  if !t.vorschriftswidrig then .nichtVorschriftswidrig
  else if t.menge.uebersteigt && t.handlung.nachAbs28a then .strafbar .s28a (drohung28a t)
  else if t.menge.uebersteigt && t.handlung.nachAbs28 && t.vorsatzInverkehrsetzen then
    .strafbar .s28 (drohung28 t)
  else .strafbar .s27 (drohung27 t)

/-- Höchstmaß der Freiheitsstrafe in Monaten (`lebenslang` zählt als größer als jede Dauer). -/
def hoechstMonate : Strafdrohung → Nat
  | .freiheitsstrafeMonate _ mx => mx
  | .lebenslang => 100000
  | _ => 0

/-! ## Sätze -/

/-- Wer das Fünfundzwanzigfache übersteigt, übersteigt auch das Fünfzehnfache und die Grenzmenge. -/
theorem fuenfundzwanzigfach_ist_auch_fuenfzehnfach (m : Menge)
    (h : m.uebersteigtVielfaches 25 = true) :
    m.uebersteigtVielfaches 15 = true ∧ m.uebersteigt = true := by
  unfold Menge.uebersteigtVielfaches at h
  unfold Menge.uebersteigtVielfaches Menge.uebersteigt
  have := of_decide_eq_true h
  simp only [decide_eq_true_eq]
  omega

/-- Bis zur Grenzmenge (einschließlich) greift nie § 28 oder § 28a, sondern immer § 27. -/
theorem unter_grenzmenge_nur_27 (t : Tat) (hv : t.vorschriftswidrig = true)
    (h : t.menge.uebersteigt = false) : ∃ d, ergebnis t = .strafbar .s27 d := by
  unfold ergebnis
  simp [hv, h]

/-- Erwerb, Besitz oder Beförderung einer die Grenzmenge übersteigenden Menge ohne den Vorsatz des
    Inverkehrsetzens bleibt bei § 27. -/
theorem besitz_ueber_grenzmenge_ohne_vorsatz_bleibt_27 (t : Tat) (hv : t.vorschriftswidrig = true)
    (hh : t.handlung.nachAbs28 = true) (hv2 : t.vorsatzInverkehrsetzen = false) :
    ∃ d, ergebnis t = .strafbar .s27 d := by
  have h28a : t.handlung.nachAbs28a = false := by
    have := handlung_genau_28_oder_28a t.handlung
    revert this hh
    cases h : t.handlung.nachAbs28a <;> simp
  unfold ergebnis
  simp [hv, h28a, hh, hv2]

/-- Erzeugen, Ein- und Ausführen, Anbieten, Überlassen und Verschaffen einer die Grenzmenge
    übersteigenden Menge ist § 28a, auch ohne Vorsatzmerkmal. -/
theorem ueber_grenzmenge_weitergabe_ist_28a (t : Tat) (hv : t.vorschriftswidrig = true)
    (hh : t.handlung.nachAbs28a = true) (hm : t.menge.uebersteigt = true) :
    ergebnis t = .strafbar .s28a (drohung28a t) := by
  unfold ergebnis
  simp [hv, hh, hm]

/-- Ohne Qualifikation bleibt der persönliche Gebrauch bei höchstens sechs Monaten
    (§ 27 Abs 2), bei einer Menge bis zur Grenzmenge. -/
theorem persoenlicher_gebrauch_hoechstens_sechs_monate (t : Tat)
    (hv : t.vorschriftswidrig = true) (hm : t.menge.uebersteigt = false)
    (hp : t.persoenlicherGebrauch = true) (hg : t.gewerbsmaessig = false)
    (hk : t.kriminelleVereinigung = false) (he : t.abs2a = false)
    (hn : t.ermoeglichtMinderjaehrigem = none) :
    ergebnis t = .strafbar .s27 (.freiheitsstrafeMonate 0 6) := by
  unfold ergebnis drohung27 Tat.abs4Z1
  simp [hv, hm, hp, hg, hk, he, hn]

/-- Die Privilegierung des § 27 Abs 5 macht die Drohung nach § 27 nie strenger. -/
theorem gewoehnung_mildert_27 (t : Tat) :
    hoechstMonate (drohung27 { t with gewoehntBeschaffung := true }) ≤
      hoechstMonate (drohung27 { t with gewoehntBeschaffung := false }) := by
  have e : ∀ b, ({ t with gewoehntBeschaffung := b } : Tat).abs4Z1 = t.abs4Z1 := fun _ => rfl
  have e2 : ∀ b, ({ t with gewoehntBeschaffung := b } : Tat).abs2a = t.abs2a := fun _ => rfl
  unfold drohung27
  simp only [e, e2]
  cases t.abs4Z1 <;> cases t.gewerbsmaessig <;> cases t.kriminelleVereinigung <;>
    cases t.abs2a <;> cases t.persoenlicherGebrauch <;>
    simp [hoechstMonate]

/-- Ebenso nach § 28a Abs 3 (Verweis auf § 27 Abs 5). -/
theorem gewoehnung_mildert_28a (t : Tat) :
    hoechstMonate (drohung28a { t with gewoehntBeschaffung := true }) ≤
      hoechstMonate (drohung28a { t with gewoehntBeschaffung := false }) := by
  unfold drohung28a
  dsimp only
  cases t.fuehrendInVerbindung <;> cases t.kriminelleVereinigung <;> cases t.vorverurteilt <;>
    cases t.mitgliedVerbindung <;> cases t.gewerbsmaessig <;>
    cases t.menge.uebersteigtVielfaches 25 <;> cases t.menge.uebersteigtVielfaches 15 <;>
    simp [hoechstMonate]

/-! ## Beispiele (Grenzmenge als Beispielwert, nicht der Wert der Verordnung) -/

/-- Beispielmenge: 3 000 mg Reinsubstanz bei einer Beispiel-Grenzmenge von 20 000 mg. -/
def kleineMenge : Menge := { reinsubstanzMg := 3000, grenzmengeMg := 20000 }

/-- Genau die Grenzmenge: noch nicht darüber. -/
def genauGrenzmenge : Menge := { reinsubstanzMg := 20000, grenzmengeMg := 20000 }

/-- Knapp über der Grenzmenge. -/
def knappDrueber : Menge := { reinsubstanzMg := 20001, grenzmengeMg := 20000 }

/-- Über dem Fünfzehnfachen (300 000 mg) und unter dem Fünfundzwanzigfachen (500 000 mg). -/
def grosseMenge : Menge := { reinsubstanzMg := 400000, grenzmengeMg := 20000 }

/-- Über dem Fünfundzwanzigfachen. -/
def riesenMenge : Menge := { reinsubstanzMg := 600000, grenzmengeMg := 20000 }

/-- Alle vier Ausgänge von `ergebnis` und die Grenzfälle der Menge werden erreicht:
    nicht vorschriftswidrig; § 27 Abs 2 (persönlicher Gebrauch, kleine Menge); § 27 Abs 1 (kein
    persönlicher Gebrauch); die Grenzmenge selbst ist noch § 27, knapp darüber mit Vorsatz § 28, ohne
    Vorsatz § 27, bei Handel § 28a; große Menge und Vielfache. -/
theorem beispiele_ergebnis :
    ergebnis { handlung := .besitzen, menge := kleineMenge, vorschriftswidrig := false }
      = .nichtVorschriftswidrig ∧
    ergebnis { handlung := .besitzen, menge := kleineMenge, persoenlicherGebrauch := true }
      = .strafbar .s27 (.freiheitsstrafeMonate 0 6) ∧
    ergebnis { handlung := .besitzen, menge := kleineMenge }
      = .strafbar .s27 (.freiheitsstrafeMonate 0 12) ∧
    ergebnis { handlung := .ueberlassen, menge := genauGrenzmenge }
      = .strafbar .s27 (.freiheitsstrafeMonate 0 12) ∧
    ergebnis { handlung := .besitzen, menge := knappDrueber, vorsatzInverkehrsetzen := true }
      = .strafbar .s28 (.freiheitsstrafeMonate 0 36) ∧
    ergebnis { handlung := .besitzen, menge := knappDrueber, persoenlicherGebrauch := true }
      = .strafbar .s27 (.freiheitsstrafeMonate 0 6) ∧
    ergebnis { handlung := .ueberlassen, menge := knappDrueber }
      = .strafbar .s28a (.freiheitsstrafeMonate 0 60) ∧
    ergebnis { handlung := .ueberlassen, menge := grosseMenge }
      = .strafbar .s28a (.freiheitsstrafeMonate 12 120) ∧
    ergebnis { handlung := .ueberlassen, menge := riesenMenge }
      = .strafbar .s28a (.freiheitsstrafeMonate 12 180) ∧
    ergebnis { handlung := .ueberlassen, menge := riesenMenge, fuehrendInVerbindung := true }
      = .strafbar .s28a .lebenslang := by
  decide

/-- Weitere Absätze: Gewöhnung (§ 27 Abs 5, § 28a Abs 3), Minderjährige (§ 27 Abs 4 Z 1),
    öffentlicher Verkauf (§ 27 Abs 2a), Gewerbsmäßigkeit (§ 27 Abs 3). -/
theorem beispiele_absaetze :
    ergebnis { handlung := .verschaffen, menge := kleineMenge, gewerbsmaessig := true }
      = .strafbar .s27 (.freiheitsstrafeMonate 0 36) ∧
    ergebnis { handlung := .verschaffen, menge := kleineMenge, gewerbsmaessig := true,
               gewoehntBeschaffung := true }
      = .strafbar .s27 (.freiheitsstrafeMonate 0 12) ∧
    ergebnis { handlung := .anbieten, menge := kleineMenge, oeffentlichGegenEntgelt := true }
      = .strafbar .s27 (.freiheitsstrafeMonate 0 24) ∧
    ergebnis { handlung := .besitzen, menge := kleineMenge, oeffentlichGegenEntgelt := true }
      = .strafbar .s27 (.freiheitsstrafeMonate 0 12) ∧
    ergebnis { handlung := .ueberlassen, menge := kleineMenge, alterTaeter := 21,
               ermoeglichtMinderjaehrigem := some 16 }
      = .strafbar .s27 (.freiheitsstrafeMonate 0 36) ∧
    ergebnis { handlung := .ueberlassen, menge := kleineMenge, alterTaeter := 17,
               ermoeglichtMinderjaehrigem := some 16 }
      = .strafbar .s27 (.freiheitsstrafeMonate 0 12) ∧
    ergebnis { handlung := .ueberlassen, menge := knappDrueber, gewoehntBeschaffung := true }
      = .strafbar .s28a (.freiheitsstrafeMonate 0 36) := by
  decide

end AustrianLawLean.SMG.Suchtgift
