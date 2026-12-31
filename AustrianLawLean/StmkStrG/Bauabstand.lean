import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Steiermärkisches Landes-Straßenverwaltungsgesetz 1964 (LStVG): Bauliche Anlagen und Einfriedungen an Straßen (§ 24 Abs 1)

Fassung: RIS, Landesrecht Steiermark, geltende Fassung am 16. Dezember 2026 (CC BY 4.0). Gesetzesnummer 20000068,
Stammfassung LGBl. Nr. 154/1964, zuletzt geändert durch LGBl. Nr. 68/2025. Dokumentnummern der geltenden Fassung:
§ 24 `LST40000930` (gültig ab 5. 7. 2008), § 7 `LST40028092` (gültig ab 17. 7. 2021; Abkürzung „LStVG. 1964“).

Zitate:
* **§ 24 Abs 1 Z 2 (Tabelle):** „Innerhalb der angeführten Grenzen dürfen folgende Maßnahmen nicht vorgenommen werden:“ Für
  „Errichtung von und Zubau an baulichen Anlagen sowie Veränderungen des natürlichen Geländes“: Grenze bei Landesstraßen 15 m,
  bei Gemeindestraßen 5 m; für „Errichtung und Änderung von Einfriedungen, ausgenommen Zäune, welche die Ablagerung von Schnee
  nicht behindern“: bei Landesstraßen 5 m, bei Gemeindestraßen 2 m.
* **§ 24 Abs 1 Z 3:** „Die zuständige Straßenverwaltung hat auf Antrag Ausnahmen von den in Z 1 und 2 enthaltenen Vorschriften zuzustimmen,
  soweit dadurch Rücksichten auf den Bestand der Straßenanlagen, die Verkehrssicherheit und Rücksichten auf die künftige
  Verkehrsentwicklung nicht beeinträchtigt werden.“
* **§ 24 Abs 1 Z 4:** „Wird die Zustimmung nicht binnen sechs Wochen nach Einlagen des Antrages erteilt, so entscheidet auf Antrag die
  Landesregierung bzw. die Gemeinde über die Ausnahmebewilligung.“
* **§ 24 Abs 2:** „Die Entfernung der im Abs. 1 genannten Zonen ist zu messen: 1. vom äußeren Rand des Straßengrabens, 2. bei
  aufgedämmten Straßen vom Böschungsfuß, 3. bei im Gelände eingeschnittenen Straßen von der oberen Einschnittböschungskante,
  4. in Ermangelung von Gräben und Böschungen von der äußeren Begrenzungslinie der Straßenbankette.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Steiermark.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 17. 12. 2026 (VwGH; Lvwg und Vfgh nicht abgefragt). Das RIS-Kürzel des Gesetzes im VwGH-Bestand ist `LStVwG Stmk 1964` (aus den Treffern der Wortsuche
`Landes-Straßenverwaltungsgesetz 1964` abgelesen, 10 Treffer). Die frühere Suche mit ‚LStVG‘ hatte 0 Treffer, weil dieses Kürzel nicht vergeben ist (Wortsuchen `LStVG Straßengrenze` und
`K-StrG 2017 Bauten` am 17. 12. 2026 je 0 Treffer). `python3 tools/ris.py judikatur "LStVwG Stmk 1964 §24" --gericht Vwgh` ergibt zwei Rechtssätze (in `stand/` gesichtet):

* **VwGH 2008/06/0092, Rechtssatz (ECLI:AT:VWGH:2008:2008060092.X01, 18. 12. 2008):** Das in § 24 Abs 1 zweiter und dritter Satz normierte Zustimmungserfordernis der Straßenverwaltung
  »stellt keine baurechtliche Vorschrift dar«; es ist deshalb im baubehördlichen Verfahren nach dem Stmk. BauG nicht anzuwenden. Einordnung: Der Rechtssatz grenzt Straßenrecht von Baurecht ab und sagt weder etwas zu den
  Abständen noch zur Beeinträchtigung der Rücksichten. Seine Gliederung (‚zweiter und dritter Satz‘) weicht von der geltenden (Z 1 bis 4) ab; dass er die Zustimmung nach Z 3 meint, ist eine Zuordnung des Modells. Letzte Instanz.
* **VwGH 84/06/0154, Rechtssatz (ECLI:AT:VWGH:1987:1984060154.X01, 22. 1. 1987):** Der Rechtssatz betrifft das Widmungsverfahren nach der BauO Stmk 1968 und eine ohne Bewilligungsverfahren angelegte Straße; § 24 steht nur im Normenverzeichnis, der Text sagt zu § 24 nichts.

VwGH 2006/06/0230 betrifft die Straßengrenze und nennt § 24 nicht. Zum Gegenstand des Moduls (Abstandszonen, Einfriedungen, Schneezäune, Rücksichten der Ausnahme) wurde keine Entscheidung gefunden („nicht gefunden“, nicht „gibt es nicht“); alles Folgende stützt sich auf den Wortlaut.

## Befunde

* **Bei Landesstraßen ist die Zone tiefer als bei Gemeindestraßen (`zeilen_grenzen`):** Für Bauten und
  Geländeveränderungen 15 m gegenüber 5 m (dreimal so tief); für Einfriedungen 5 m gegenüber 2 m (zweieinhalbmal so tief). Die
  Grenze gehört zur Zone (Lesart: „innerhalb der angeführten Grenzen“ als Abstand ≤ Grenze; der Satz prüft je die Grenze und einen
  Zentimeter darüber). Abstände rechnet das Modell in ganzen Zentimetern.
* **Eine Einfriedung, die nur Zaun ist, fällt unter ihre Zeile (`einfriedung_eigene_zeile`):** Eine Einfriedung, die keine bauliche Anlage ist, beurteilt das Modell nur nach der Zeile für Einfriedungen (5 m bzw. 2 m).
* **Eine Einfriedung, die zugleich bauliche Anlage ist, ist eine offene Lesart (`einfriedung_mit_bauwerk_lesart`):** Bei einer Mauer ist offen, ob die Zeile für Einfriedungen (5 m) oder die für bauliche Anlagen (15 m) gilt; der
  Wortlaut sagt es nicht, und eine besondere Zeile ginge ins Leere, wenn die allgemeine stets vorginge (Lex specialis), die Zeile für bauliche Anlagen nennt Einfriedungen aber nicht ausdrücklich aus. Das Modell gibt deshalb zwischen
  den beiden Grenzen `lesartOffen` (wie beim schneedurchlässigen Zaun), innerhalb der Einfriedungsgrenze gilt unter beiden Lesarten eine Grenze, außerhalb der Baugrenze keine.
* **Zäune, die den Schnee nicht behindern, fallen aus der Einfriedungsregel (`schneedurchlaessiger_zaun_lesart`):** Die Zeile für Einfriedungen nimmt
  sie aus. Ob sie als bauliche Anlagen unter die erste Zeile fallen oder gar keiner Grenze unterliegen, sagt der Wortlaut nicht;
  innerhalb der Grenze für bauliche Anlagen ist das Ergebnis deshalb `lesartOffen`, außerhalb liegen sie unter beiden Lesarten
  außerhalb jeder Grenze.
* **Die Ausnahme hängt an drei Wertungen, eine je Rücksicht (`ein_gesichtspunkt_entscheidet`):** Die Straßenverwaltung „hat … zuzustimmen“, soweit die Rücksichten auf den Bestand der Straßenanlagen, die
  Verkehrssicherheit und die künftige Verkehrsentwicklung nicht beeinträchtigt werden; ob das so ist, rechnet das Modell nicht aus (`ja`: beeinträchtigt, je Rücksicht). Sind alle nicht beeinträchtigt, ist der Ausnahme
  zuzustimmen (‚Ausnahme zuzustimmen‘, `ausnahmeZuzustimmen`). Ist eine Beeinträchtigung festgestellt, sagt das Modell nur, dass das Verbot der
  Z 2 gilt und keine Pflicht zur Zustimmung besteht (`keineAusnahmepflicht`), auch wenn die übrigen offen sind, nicht, dass eine Ausnahme unzulässig wäre (der Entscheidungstext von VwGH 28. 9.
  1999, 99/05/0137 hielt bei der gleich gebauten oberösterreichischen Regel die Zustimmung dann für nicht zu erteilen; hier nur als
  Analogie). Offen ist das Ergebnis in den Wertungen nur innerhalb einer sicheren Grenze der Tabelle bei offenen Wertungen (`pruefe_monoton_exakt`); `lesartOffen` zählt für diese Schnittstelle als entschieden, die Exaktheit
  betrifft nur die Wertungen, nicht die offene Lesart.
* **Gemessen wird vom äußeren Rand der Straßenanlage (Hinweis, nicht modelliert):** § 24 Abs 2 misst vom Grabenrand, Böschungsfuß,
  der Einschnittkante oder dem Bankettrand; das Modell nimmt die Zahl als Abstand von diesem Punkt. Die anderen drei Länder messen
  im Kern ebenso (Oö. StrG 1991 § 2 Z 11, K-StrG 2017 § 7 Abs 3, Tiroler Straßengesetz § 49 Abs 3); sie weichen nur in der letzten
  Stufe ab (Oberösterreich: notfalls der äußere Rand der tatsächlich für den Verkehr benützten Fläche, Kärnten: auch Gehsteig oder
  Gehweg).

## Nicht modelliert

* @nicht-modelliert 20000068/p24@LST40000930/abs1/z1: Baufluchtlinie an Durchzugsstrecken nur, soweit festgesetzt; das Modell kennt keine Festsetzung
* **Baufluchtlinie (§ 24 Abs 1 Z 1):** Sie gilt nur an Durchzugsstrecken und nur, soweit sie festgesetzt ist; das Modell kennt keine
  Festsetzung.
* **Straßenbegriffe (§ 7 Abs 1):** welche Straße Landesstraße oder Gemeindestraße ist, ist eine Tatsachenfrage; das Modell nimmt die
  Art der Straße als Eingabe.
* **Ob die Rücksichten beeinträchtigt werden:** Die drei Wertungen sind Eingaben, das Modell prüft sie nicht.
* **Ob eine Einfriedung zugleich bauliche Anlage ist und ob ein Zaun die Ablagerung von Schnee behindert:** Tatsachen- und Rechtsfragen des Aufrufers; das Modell nimmt die Art der Anlage als Eingabe.
* **§ 24 Abs 1 Z 4 (Ersatzentscheidung der Landesregierung bzw. Gemeinde nach sechs Wochen):** steht in `StmkStrG.Pflichten`.
* **Straßengattungen (§ 7):** Eisenbahn-Zufahrtstraßen, Konkurrenzstraßen, Interessentenwege u. Ä. kennt das Modell nicht; es unterscheidet nur Landes- und Gemeindestraßen.
* **§ 24 Abs 3 (Beseitigung auf Kosten des Verursachers):** steht in `StmkStrG.Pflichten`; § 24 Abs 1 Z 5 (straßenpolizeiliche Vorschriften bleiben unberührt) ist nicht modelliert.
* **§§ 25 und 26 (Äcker, Hecken und lebende Zäune neben der Straße):** Pflügen, Hecken, Waldräumung und Anschlüsse (§ 25a) stehen in `StmkStrG.Anrainer`.
* **Die Bauordnung der Steiermark:** nicht berührt; das Modell sagt nichts über die Baubewilligung.
-/

-- Modultabelle: § 24 LStVG 1964, VwGH 2008/06/0092 | `zeilen_grenzen`, `einfriedung_eigene_zeile`, `einfriedung_mit_bauwerk_lesart`, `schneedurchlaessiger_zaun_lesart`, `ein_gesichtspunkt_entscheidet`, `zone_nach_innen`, `pruefe_monoton_exakt`

namespace AustrianLawLean.StmkStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Art der Straße nach § 24 Abs 1 Z 2: Landesstraße oder Gemeindestraße. -/
inductive Strasse where
  | landesstrasse
  | gemeindestrasse
  deriving DecidableEq, Repr

/-- Art der Anlage nach § 24 Abs 1 Z 2. Ob eine Einfriedung zugleich bauliche Anlage ist und ob ein Zaun die Ablagerung von Schnee behindert, entscheidet der Aufrufer. -/
inductive Anlage where
  /-- Errichtung von und Zubau an baulichen Anlagen sowie Veränderung des natürlichen Geländes. -/
  | bauwerk
  /-- Einfriedung, die keine bauliche Anlage ist und nicht zu den ausgenommenen Zäunen gehört: nur die Zeile für Einfriedungen. -/
  | einfriedung
  /-- Einfriedung, die zugleich bauliche Anlage ist (etwa eine Mauer): Welche der beiden Zeilen gilt, ist eine offene Lesart; bis zur Grenze der Zeile für Einfriedungen gelten beide. -/
  | einfriedungUndBauwerk
  /-- Zaun, der die Ablagerung von Schnee nicht behindert (von der Zeile für Einfriedungen ausgenommen; ob die Zeile für bauliche
      Anlagen ihn erfasst, ist offen). -/
  | schneedurchlaessigerZaun
  deriving DecidableEq, Repr

/-- § 24 Abs 1 Z 2: Grenze der Zeile für bauliche Anlagen in Zentimetern (alle Abstände des Moduls sind ganze Zentimeter, gemessen
    nach § 24 Abs 2). -/
def baugrenze : Strasse → Nat
  | .landesstrasse => 1500
  | .gemeindestrasse => 500

/-- § 24 Abs 1 Z 2: Grenze der Zeile für Einfriedungen in Zentimetern. -/
def einfriedungsgrenze : Strasse → Nat
  | .landesstrasse => 500
  | .gemeindestrasse => 200

/-- § 24 Abs 1 Z 2: Grenze, bis zu der unter jeder Lesart eine Zeile die Anlage erfasst, in Zentimetern. `none`: keine Zeile erfasst die Anlage sicher (schneedurchlässiger Zaun). -/
def sichereGrenze : Strasse → Anlage → Option Nat
  | s, .bauwerk => some (baugrenze s)
  | s, .einfriedung => some (einfriedungsgrenze s)
  | s, .einfriedungUndBauwerk => some (einfriedungsgrenze s)
  | _, .schneedurchlaessigerZaun => none

/-- § 24 Abs 1 Z 2: äußerste Grenze, bis zu der eine Zeile die Anlage nach irgendeiner Lesart erfasst, in Zentimetern. -/
def aeusserstGrenze : Strasse → Anlage → Nat
  | s, .bauwerk => baugrenze s
  | s, .einfriedung => einfriedungsgrenze s
  | s, .einfriedungUndBauwerk => baugrenze s
  | s, .schneedurchlaessigerZaun => baugrenze s

/-- Ergebnis für eine Anlage nach § 24 Abs 1 Z 1 bis 3. -/
inductive Ergebnis where
  /-- Außerhalb der Grenze: die Tabelle verbietet die Maßnahme nicht. -/
  | ausserhalbGrenze
  /-- Innerhalb der Grenze; der Ausnahme ist zuzustimmen, weil die Rücksichten nicht beeinträchtigt werden (Z 3 „hat …
      zuzustimmen“, kein Ermessen). -/
  | ausnahmeZuzustimmen
  /-- Innerhalb der Grenze, Beeinträchtigung festgestellt: Das Verbot der Z 2 gilt, eine Pflicht zur Zustimmung besteht nicht. Ob eine
      Ausnahme dennoch erteilt werden dürfte, sagt der Wortlaut nicht (kein Umkehrschluss). -/
  | keineAusnahmepflicht
  /-- Innerhalb der Grenze, Wertung offen. -/
  | offen
  /-- Mauer oder schneedurchlässiger Zaun, wo es von der Lesart abhängt, ob eine Grenze gilt: eine offene Lesart, keine Entscheidung des Modells. -/
  | lesartOffen
  deriving DecidableEq, Repr

/-- Flacher Ergebnistyp: nur `offen` ist offen (`Grundlagen.WertungSchnittstelle`). `lesartOffen` hängt nicht an der Wertung und
    zählt hier als entschieden. -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- Die drei Rücksichten der Ausnahme nach § 24 Abs 1 Z 3, eine Wertung je Rücksicht. Je `ja`: die Rücksicht wird beeinträchtigt, `nein`: nicht, `offen`: nicht entschieden. -/
structure Ruecksichten where
  /-- Rücksichten auf den Bestand der Straßenanlagen. -/
  bestand : Wertung := .offen
  /-- Rücksichten auf die Verkehrssicherheit. -/
  verkehrssicherheit : Wertung := .offen
  /-- Rücksichten auf die künftige Verkehrsentwicklung. -/
  verkehrsentwicklung : Wertung := .offen
  deriving DecidableEq, Repr

/-- Muster: keine der drei Rücksichten wird beeinträchtigt (alle `nein`); keine Voreinstellung, nur für Sätze und Beispiele. -/
def Ruecksichten.alleNein : Ruecksichten :=
  { bestand := .nein, verkehrssicherheit := .nein, verkehrsentwicklung := .nein }

/-- Die drei Wertungen als Belegung (Nummern 0 bis 2 in der Reihenfolge der Felder), für `Grundlagen.WertungSchnittstelle`. -/
def Ruecksichten.belegung (r : Ruecksichten) : Nat → Wertung
  | 0 => r.bestand
  | 1 => r.verkehrssicherheit
  | 2 => r.verkehrsentwicklung
  | _ => .offen

/-- Kleene-„oder“ über die drei Rücksichten (jede kommt genau einmal vor). -/
def beeintraechtigtAusdruck : Ausdruck := .oder (.var 0) (.oder (.var 1) (.var 2))

/-- Werden Rücksichten beeinträchtigt? `ja`, sobald eine beeinträchtigt wird (auch wenn die übrigen offen sind), `nein`, wenn keine beeinträchtigt wird, sonst `offen`. -/
def Ruecksichten.beeintraechtigt (r : Ruecksichten) : Wertung := beeintraechtigtAusdruck.wert r.belegung

/-- Der Ausdruck ist read-once: jede der drei Wertungen kommt genau einmal vor. -/
theorem beeintraechtigt_einmalig : Einmalig beeintraechtigtAusdruck := by
  refine ⟨trivial, ⟨trivial, trivial, ?_⟩, ?_⟩ <;>
    (intro i hi; simp only [variablen, List.mem_singleton, List.mem_append] at hi ⊢; omega)

/-- § 24 Abs 1 Z 2 und Z 3 mit der gebildeten Wertung ‚beeintraechtigt‘ (`ja`: Rücksichten werden beeinträchtigt). Innerhalb der sicheren Grenze entscheidet die Wertung;
    zwischen sicherer und äußerster Grenze hängt es von der Lesart ab (`lesartOffen`); außerhalb der äußersten Grenze gilt keine Zeile.
    @key 20000068/p24@LST40000930/abs1/satz1
    @key 20000068/p24@LST40000930/abs1/z2
    @key 20000068/p24@LST40000930/abs1/z3 -/
def pruefeW (strasse : Strasse) (anlage : Anlage) (abstand : Nat) (beeintraechtigt : Wertung) : Ergebnis :=
  match sichereGrenze strasse anlage with
  | some g =>
    if decide (abstand ≤ g) then
      match beeintraechtigt with
      | nein => .ausnahmeZuzustimmen
      | ja => .keineAusnahmepflicht
      | offen => .offen
    else if decide (abstand ≤ aeusserstGrenze strasse anlage) then .lesartOffen
    else .ausserhalbGrenze
  | none => if decide (abstand ≤ aeusserstGrenze strasse anlage) then .lesartOffen else .ausserhalbGrenze

/-- § 24 Abs 1 Z 2 und Z 3: eine Wertung je Rücksicht (Bestand der Straßenanlagen, Verkehrssicherheit, künftige Verkehrsentwicklung); der Ausnahme ist zuzustimmen, wenn keine beeinträchtigt wird. -/
def pruefe (strasse : Strasse) (anlage : Anlage) (abstand : Nat) (r : Ruecksichten) : Ergebnis :=
  pruefeW strasse anlage abstand r.beeintraechtigt

/-! ## Sätze -/

/-- **Satz (Grenzen der Zeilen, § 24 Abs 1 Z 2):** Für Bauten gilt bei Landesstraßen 15 m, bei Gemeindestraßen 5 m; für
    Einfriedungen 5 m bei Landesstraßen und 2 m bei Gemeindestraßen. Die Grenze gehört zur Zone. -/
theorem zeilen_grenzen :
    pruefeW .landesstrasse .bauwerk 1500 nein = .ausnahmeZuzustimmen ∧ pruefeW .landesstrasse .bauwerk 1501 nein = .ausserhalbGrenze ∧
      pruefeW .gemeindestrasse .bauwerk 500 nein = .ausnahmeZuzustimmen ∧ pruefeW .gemeindestrasse .bauwerk 501 nein = .ausserhalbGrenze ∧
      pruefeW .landesstrasse .einfriedung 500 nein = .ausnahmeZuzustimmen ∧ pruefeW .landesstrasse .einfriedung 501 nein = .ausserhalbGrenze ∧
      pruefeW .gemeindestrasse .einfriedung 200 nein = .ausnahmeZuzustimmen ∧ pruefeW .gemeindestrasse .einfriedung 201 nein = .ausserhalbGrenze := by
  decide

/-- **Satz (Einfriedung, die nur Zaun ist, nach ihrer Zeile):** Eine solche Einfriedung in 10 m Abstand von einer Landesstraße liegt außerhalb ihrer Grenze, eine bauliche Anlage in demselben
    Abstand innerhalb. -/
theorem einfriedung_eigene_zeile :
    pruefeW .landesstrasse .einfriedung 1000 nein = .ausserhalbGrenze ∧
      pruefeW .landesstrasse .bauwerk 1000 nein = .ausnahmeZuzustimmen := by
  decide

/-- **Satz (Einfriedung, die zugleich bauliche Anlage ist, offene Lesart):** Eine Mauer in 10 m Abstand von einer Landesstraße liegt zwischen den beiden Grenzen: Ob eine Grenze gilt, ist offen
    (`lesartOffen`, nie ‚außerhalb‘ und nie eine Zustimmung), während eine Einfriedung, die nur Zaun ist, außerhalb liegt und ein Bauwerk innerhalb. Bis zur Einfriedungsgrenze gilt unter jeder
    Lesart eine Zeile (die Wertung entscheidet), jenseits der Baugrenze keine. -/
theorem einfriedung_mit_bauwerk_lesart :
    pruefeW .landesstrasse .einfriedungUndBauwerk 1000 nein = .lesartOffen ∧
      pruefeW .landesstrasse .einfriedungUndBauwerk 1000 ja = .lesartOffen ∧
      pruefeW .landesstrasse .einfriedungUndBauwerk 501 nein = .lesartOffen ∧
      pruefeW .landesstrasse .einfriedungUndBauwerk 500 nein = .ausnahmeZuzustimmen ∧
      pruefeW .landesstrasse .einfriedungUndBauwerk 1501 nein = .ausserhalbGrenze ∧
      pruefeW .gemeindestrasse .einfriedungUndBauwerk 300 nein = .lesartOffen ∧
      pruefeW .landesstrasse .einfriedung 1000 nein ≠ pruefeW .landesstrasse .einfriedungUndBauwerk 1000 nein ∧
      pruefeW .landesstrasse .bauwerk 1000 nein ≠ pruefeW .landesstrasse .einfriedungUndBauwerk 1000 nein := by
  decide

/-- **Satz (schneedurchlässiger Zaun, § 24 Abs 1 Z 2):** Ein Zaun, der die Ablagerung von Schnee nicht behindert, fällt aus der Einfriedungsregel (keine sichere Grenze).
    Innerhalb der Grenze für bauliche Anlagen ist das Ergebnis eine offene Lesart, nie ‚zulässig‘, auch nicht bei Wertung `nein`;
    jenseits dieser Grenze liegt er unter beiden Lesarten außerhalb. -/
theorem schneedurchlaessiger_zaun_lesart :
    sichereGrenze .landesstrasse .schneedurchlaessigerZaun = none ∧ sichereGrenze .gemeindestrasse .schneedurchlaessigerZaun = none ∧
      pruefeW .landesstrasse .schneedurchlaessigerZaun 0 nein = .lesartOffen ∧
      pruefeW .landesstrasse .schneedurchlaessigerZaun 1500 ja = .lesartOffen ∧
      pruefeW .landesstrasse .schneedurchlaessigerZaun 400 nein = .lesartOffen ∧
      pruefeW .landesstrasse .einfriedung 400 nein = .ausnahmeZuzustimmen ∧
      pruefeW .landesstrasse .schneedurchlaessigerZaun 1501 nein = .ausserhalbGrenze ∧
      pruefeW .gemeindestrasse .schneedurchlaessigerZaun 500 ja = .lesartOffen ∧
      pruefeW .gemeindestrasse .schneedurchlaessigerZaun 501 ja = .ausserhalbGrenze := by
  decide

/-- Hilfssatz: Eine bauliche Anlage liegt genau dann außerhalb der Grenze, wenn ihr Abstand größer als die Baugrenze ist (gleich, wie die Wertung ausgeht). -/
theorem bauwerk_ausserhalb_gdw (s : Strasse) (d : Nat) (w : Wertung) :
    pruefeW s .bauwerk d w = .ausserhalbGrenze ↔ baugrenze s < d := by
  cases s <;> cases w <;> by_cases h : d ≤ 1500 <;> by_cases h' : d ≤ 500 <;>
    simp [pruefeW, sichereGrenze, aeusserstGrenze, baugrenze, h, h'] <;> omega

/-- **Satz (Zone nach innen):** Liegt eine Baute in der Zone, liegt jede nähere ebenfalls in der Zone (bei gleicher Wertung). -/
theorem zone_nach_innen (s : Strasse) (a b : Nat) (h : a ≤ b) (w : Wertung)
    (hz : pruefeW s .bauwerk b w ≠ .ausserhalbGrenze) :
    pruefeW s .bauwerk a w ≠ .ausserhalbGrenze := by
  simp only [ne_eq, bauwerk_ausserhalb_gdw, Nat.not_lt] at hz ⊢
  omega

/-- **Satz (ein Gesichtspunkt entscheidet, § 24 Abs 1 Z 3):** Wird eine der drei Rücksichten beeinträchtigt, besteht keine Pflicht zur Zustimmung, auch wenn die übrigen offen sind; sind alle nicht
    beeinträchtigt, ist zuzustimmen; ist eine offen und keine beeinträchtigt, bleibt es offen. -/
theorem ein_gesichtspunkt_entscheidet :
    pruefe .landesstrasse .bauwerk 1000 { verkehrssicherheit := .ja } = .keineAusnahmepflicht ∧
      pruefe .landesstrasse .bauwerk 1000 Ruecksichten.alleNein = .ausnahmeZuzustimmen ∧
      pruefe .landesstrasse .bauwerk 1000 { Ruecksichten.alleNein with bestand := .offen } = .offen ∧
      pruefe .landesstrasse .bauwerk 1000 { Ruecksichten.alleNein with verkehrsentwicklung := .ja, bestand := .offen } = .keineAusnahmepflicht := by
  decide

/-- **Satz (Offen-Ausgang, § 24 Abs 1 Z 2 und 3):** Bei fester Straße, Anlage und festem Abstand ist `pruefe` in den drei Wertungen (Belegung nach `Ruecksichten.belegung`) monoton
    und exakt: offen nur innerhalb einer sicheren Grenze der Tabelle bei offenen Wertungen. -/
theorem pruefe_monoton_exakt (s : Strasse) (a : Anlage) (abstand : Nat) :
    letI := Verfeinerbar.flach Ergebnis.offen
    Monoton (fun b : Nat → Wertung => pruefeW s a abstand (beeintraechtigtAusdruck.wert b)) ∧
      Exakt (fun b : Nat → Wertung => pruefeW s a abstand (beeintraechtigtAusdruck.wert b)) := by
  cases hg : sichereGrenze s a with
  | none =>
    have hc : ∀ w, pruefeW s a abstand w = if decide (abstand ≤ aeusserstGrenze s a) then Ergebnis.lesartOffen else .ausserhalbGrenze :=
      fun w => by simp [pruefeW, hg]
    letI := Verfeinerbar.flach Ergebnis.offen
    refine ⟨fun b b' _ => Or.inr (by simp only [hc]), fun b ho => (ho ?_).elim⟩
    show pruefeW s a abstand (beeintraechtigtAusdruck.wert b) ≠ Ergebnis.offen
    rw [hc]; split <;> decide
  | some g =>
    by_cases h : abstand ≤ g
    · exact flach_monoton_exakt Ergebnis.offen (fun b : Nat → Wertung => beeintraechtigtAusdruck.wert b)
        (fun _ => .keineAusnahmepflicht) (fun _ => .ausnahmeZuzustimmen)
        (fun b => by cases hb : beeintraechtigtAusdruck.wert b <;> simp [pruefeW, hg, h])
        (ausdruck_monoton _) (einmalig_exakt _ beeintraechtigt_einmalig) (fun _ _ _ => rfl) (fun _ _ _ => rfl)
        (fun _ => by decide) (fun _ => by decide) (fun _ _ => by decide)
    · have hc : ∀ w, pruefeW s a abstand w = if decide (abstand ≤ aeusserstGrenze s a) then Ergebnis.lesartOffen else .ausserhalbGrenze :=
        fun w => by simp [pruefeW, hg, h]
      letI := Verfeinerbar.flach Ergebnis.offen
      refine ⟨fun b b' _ => Or.inr (by simp only [hc]), fun b ho => (ho ?_).elim⟩
      show pruefeW s a abstand (beeintraechtigtAusdruck.wert b) ≠ Ergebnis.offen
      rw [hc]; split <;> decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: Eine Garage an einer Landesstraße in 12 m Abstand, die Rücksichten beeinträchtigt (hier die Verkehrssicherheit): Das Verbot gilt, keine Pflicht zur
    Ausnahme. -/
example : pruefe .landesstrasse .bauwerk 1200 { verkehrssicherheit := .ja } = .keineAusnahmepflicht := by decide

/-- Beispiel: Ein Carport an einer Gemeindestraße in 6 m Abstand liegt außerhalb der Grenze. -/
example : pruefe .gemeindestrasse .bauwerk 600 { verkehrssicherheit := .ja } = .ausserhalbGrenze := by decide

/-- Beispiel: Eine Einfriedung an einer Gemeindestraße in 2 m Abstand liegt innerhalb der Grenze; die Wertungen sind offen. -/
example : pruefe .gemeindestrasse .einfriedung 200 {} = .offen := by decide

/-- Beispiel: Der Ausnahme ist zuzustimmen, wenn die Rücksichten nicht beeinträchtigt werden. -/
example : pruefe .landesstrasse .bauwerk 1000 Ruecksichten.alleNein = .ausnahmeZuzustimmen := by decide

end AustrianLawLean.StmkStrG.Bauabstand
