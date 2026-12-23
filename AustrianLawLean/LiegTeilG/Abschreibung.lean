import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Liegenschaftsteilungsgesetz: lastenfreie Abschreibung geringwertiger Trennstücke (§ 13 Abs 3 bis 5 LiegTeilG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026 (die Bestimmung gilt unverändert seit 1. Juli 2013), CC BY 4.0.
Liegenschaftsteilungsgesetz, BGBl. Nr. 3/1930 (Gesetzesnummer `10001787`): § 13 (`NOR40155669`, ab 1. Juli 2013), § 3
(`NOR40138412`, ab 1. Mai 2012) und § 4 (`NOR40138413`, ab 1. Mai 2012; § 13 Abs 2 nennt die Aufforderung nach § 4, Abs 5 verweist auf § 3 und § 12 GBG). Das Gesetz regelt, wie ein
Grundstück oder ein Stück davon im Grundbuch abgeschrieben und einem anderen Grundbuchskörper zugeschrieben wird (Grundstücksteilung,
Grenzänderung, Abtretung für eine Straße). Dieses Modul rechnet den Fall, den Menschen am häufigsten erleben: ein kleines Stück
Grund (Wegverbreiterung, Grenzbereinigung mit dem Nachbarn) soll **ohne Zustimmung der Pfandgläubiger** und ohne Aufforderungsverfahren
(Modul `LiegTeilG/Aufforderung.lean`) lastenfrei abgeschrieben werden.

Zitate:
* **§ 13 Abs 1 Satz 1 LiegTeilG:** „Wenn ein Trennstück oder mehrere Trennstücke lastenfrei oder unter Mitübertragung von
  Grunddienstbarkeiten abgeschrieben werden sollen und die Voraussetzungen für die Zulässigkeit der Abschreibung nach den Abs. 3 oder 4
  offenbar gegeben sind, kann die Vermessungsbehörde den Antrag auf bücherliche Durchführung, die Zustimmung der Buchberechtigten zur
  lastenfreien Abschreibung und den Titel des Eigentumserwerbs beurkunden.“
* **§ 13 Abs 2 Satz 2 und 3 LiegTeilG:** „Hiezu bedarf es unbeschadet sonstiger Voraussetzungen weder der Vorlage einer Urkunde noch der
  Zustimmung oder Aufforderung (§ 4) der Buchberechtigten. Doch sind diese von der Abschreibung zu verständigen.“
* **§ 13 Abs 3 LiegTeilG:** „Die Abschreibung von einem Grundbuchskörper ist zulässig, wenn sich der Wert der bei dem Grundbuchskörper
  verbleibenden Grundstücke infolge der Abschreibung jedes einzelnen Trennstücks offenbar um nicht mehr als je 2 000 Euro verringert.“
* **§ 13 Abs 4 LiegTeilG:** „Die Abschreibung von einem belasteten Grundbuchskörper ist überdies nur zulässig, 1. wenn sich der Wert der
  bei dem Grundbuchskörper verbleibenden Grundstücke zuzüglich des Werts der gleichzeitig zugeschriebenen Trennstücke infolge der
  Abschreibung insgesamt offenbar um nicht mehr als 2 000 Euro verringert, 2. wenn die Summe der Flächeninhalte der Trennstücke 5 vom
  Hundert des Flächeninhalts des Grundbuchskörpers nicht übersteigt, 3. wenn innerhalb eines Zeitraums von fünf Jahren vor der
  Bewilligung der Abschreibung keine lastenfreie Abschreibung auf Grund dieses Absatzes vorgenommen worden ist und 4. wenn durch die
  begehrte Abschreibung die Ausübung einer Dienstbarkeit nicht unmöglich gemacht oder behindert wird.“
* **§ 13 Abs 5 LiegTeilG:** „Die folgenden bücherlichen Rechte gelten nicht als Belastung im Sinn des Abs. 4: 1. Dienstbarkeiten, die auf
  bestimmte räumliche Grenzen beschränkt sind (§ 12 Abs. 2 GBG) und die sich nicht auf die abzuschreibenden Trennstücke beziehen (§ 3
  Abs. 2), 2. Grunddienstbarkeiten, die mitübertragen werden (§ 3 Abs. 1), und 3. Lasten, bei denen die Buchberechtigten der
  lastenfreien Abschreibung zugestimmt haben.“
* **§ 3 Abs 1 LiegTeilG:** „Zur Abschreibung einzelner Bestandteile eines Grundbuchskörpers ist die Zustimmung der Personen, für die
  dingliche Rechte an dem Grundbuchskörper bücherlich eingetragen sind (Buchberechtigte), nicht erforderlich, wenn für das Trennstück
  eine neue Einlage eröffnet wird und die Rechte der Buchberechtigten in diese, und zwar die Pfandrechte als Simultanhypotheken,
  eingetragen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026 (Gericht Justiz): `ris.py judikatur "LiegTeilG §13"` ergab null Treffer; `"LiegTeilG §4"` neun Rechtssätze, die das
Aufforderungsverfahren betreffen (siehe `LiegTeilG/Aufforderung.lean`), nicht die Wertgrenzen des § 13. Zu den Wertgrenzen, zur Fläche und zur
Frist des Abs 4 Z 3 fand sich **keine** Entscheidung; das Modell rechnet dort den Wortlaut. § 13 ersetzt das Aufforderungsverfahren, wenn
die Voraussetzungen vorliegen.

## Befunde

* **Bei unbelastetem Grundbuchskörper begrenzt das Gesetz nur jedes einzelne Trennstück, nicht die Summe
  (`unbelastet_summe_unbeschraenkt`):** Drei Trennstücke zu je 2 000 Euro Wertverlust dürfen nach Abs 3 gleichzeitig abgeschrieben
  werden (zusammen 6 000 Euro); ist der Grundbuchskörper belastet, scheitert dasselbe an Abs 4 Z 1
  (`belastet_summe_begrenzt`). Das ist eine Lesart des Wortlauts („jedes einzelnen Trennstücks“ in Abs 3, „insgesamt“ in Abs 4 Z 1); eine
  Entscheidung dazu fand sich nicht.
* **Zustimmung aller Buchberechtigten macht Abs 4 entbehrlich (`zustimmung_macht_unbelastet`, `zulaessig_ohne_last`):** Gilt keine Last
  als Belastung im Sinn des Abs 5, ist nur noch Abs 3 zu prüfen.
* **Abs 4 verschärft nur (`zulaessig_ja_abs3_ja`):** Ist eine Abschreibung nach dem Modell zulässig, ist auch Abs 3 erfüllt; der Abs 4
  kann ein „ja“ nur in „nein“ oder „offen“ ändern.
* **Fünf Prozent genau (`flaeche_grenze`, `flaeche_iff`):** Bei 10 000 m² Fläche des Grundbuchskörpers sind 500 m² Trennstücke
  zulässig, 501 nicht; allgemein genau dann, wenn 20 mal die Summe nicht größer ist als die Fläche des Grundbuchskörpers. Eine leere Liste
  von Trennstücken erfüllt den Tatbestand des Abs 1 nicht (`abs3Alle` ist dann `nein`, `ohne_trennstueck_nein`).
* **Fünf Jahre beidseitig (`frist_fuenf_jahre_grenze`):** Eine lastenfreie Abschreibung auf Grund dieses Absatzes am 13. 12. 2021 liegt
  für eine Bewilligung am 13. 12. 2026 noch im Zeitraum (nicht zulässig), am 12. 12. 2021 nicht mehr.

**Annahmen (Lesarten):** (1) Der Zeitraum „von fünf Jahren vor der Bewilligung“ umfasst den Tag, der fünf Jahre vor dem Tag der Bewilligung
liegt (`Grundlagen.Datum.plusJahre`, Klemmregel am 29. Februar); der Wortlaut sagt das nicht ausdrücklich. (2) „offenbar“ wird als
Wertung `offenbar` je Wertangabe mitgeführt: Ist die Offenbarkeit nicht entschieden (`.offen`), bleibt das Ergebnis offen, es sei denn, schon die Zahl
überschreitet die Grenze (dann steht „nein“ fest); wird die Offenbarkeit verneint (`.nein`), ist die Abschreibung nach Abs 3 und Abs 4 Z 1 nicht zulässig (`abs3_nicht_offenbar`). Der Wert selbst (Verkehrswert in Cent) ist eine Eingabe; wie ihn die Vermessungsbehörde
schätzt, regelt das Gesetz nicht. (3) Abs 4 Z 4 („nicht unmöglich gemacht oder behindert“) ist eine Wertung der Eingabe. (4) Der Wertverlust je Trennstück und die Gesamtwerte sind unabhängige Eingaben; die Widerspruchsfreiheit der Wertangaben ist Sache des Aufrufers. (5) Eine frühere lastenfreie Abschreibung nach der Bewilligung (Eingabefehler) gilt als außerhalb des Zeitraums nicht, d. h. `abs4Z3` ist dann `false`. (6) Abs 4 Z 1
verwendet die Verringerung als Differenz aus dem Wert vor der Abschreibung und dem Wert danach (verbleibende Grundstücke plus
zugeschriebene Trennstücke); ob die Werte nach dem Verkehrswert oder anders zu bemessen sind, sagt das Gesetz nicht.

## Nicht modelliert

* Die Beurkundung durch die Vermessungsbehörde, der Plan und der Anmeldungsbogen (Abs 1, 2 Satz 1 und § 1, § 2), der Rang der Eintragung
  (Abs 1 Satz 2), die Verständigung der Buchberechtigten (Abs 2 Satz 3).
* Der Einspruch eines Buchberechtigten gegen die lastenfreie Abschreibung (§ 14) und der Einspruch nach § 20: siehe
  `LiegTeilG/Aufforderung.lean`.
* Die Mitübertragung von Grunddienstbarkeiten in die neue Einlage (§ 3 Abs 1, 2) als Vorgang; `Last.mituebertragen` ist nur die Tatsache.
* Die Wertermittlung selbst und die Umrechnung von Quadratmetern, wenn der Flächeninhalt im Grundbuch anders angegeben ist.
* Das Inkrafttreten und Übergangsrecht (§ 39 Abs 2, 5 und 7: § 13 in der Fassung BGBl. I Nr. 100/2008 ab 1. 1. 2009, auch für vorher
  eingelangte Anmeldungsbogen; § 13 Abs 1 in der Fassung BGBl. I Nr. 190/2013 ab 1. 7. 2013) und Art II BGBl. Nr. 166/1961 (frühere
  lastenfreie Abschreibungen nach der Fassung von 1961 sind gleichzuhalten): Das Modell rechnet nur die geltende Fassung; alle Beispiele
  liegen nach dem 1. 7. 2013, und ob eine frühere Abschreibung eine solche „auf Grund dieses Absatzes“ war, gibt der Aufrufer als Tatsache ein.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 13 Abs 3 bis 5, § 3 LiegTeilG (lastenfreie Abschreibung geringwertiger Trennstücke: 2 000 Euro, 5 % der Fläche, fünf Jahre) | `abs3_grenze`, `flaeche_grenze`, `zulaessig_ja_abs3_ja`, `zustimmung_macht_unbelastet`, `unbelastet_summe_unbeschraenkt`, `belastet_summe_begrenzt`

namespace AustrianLawLean.LiegTeilG.Abschreibung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Die Wertgrenze und die Last -/

/-- § 13 Abs 3 und Abs 4 Z 1: „2 000 Euro“, in Cent. -/
def wertgrenzeCent : Int := 200000

/-- Ein Trennstück (§ 13 Abs 1: „ein Trennstück oder mehrere Trennstücke“). -/
structure Trennstueck where
  /-- Flächeninhalt in Quadratmetern (für Abs 4 Z 2). -/
  flaecheQm : Nat
  /-- Um wie viel Cent sich der Wert der bei dem Grundbuchskörper verbleibenden Grundstücke infolge der Abschreibung gerade dieses
      Trennstücks verringert (Abs 3: „jedes einzelnen Trennstücks“). -/
  wertverlustCent : Int
  /-- Steht dieser Wert „offenbar“ fest (Abs 3: „offenbar um nicht mehr als“)? Wertung; keine Voreinstellung. -/
  offenbar : Wertung

/-- Die Art des bücherlichen Rechts, soweit § 13 Abs 5 danach unterscheidet: Z 1 nennt Dienstbarkeiten, Z 2 Grunddienstbarkeiten. -/
inductive Lastart where
  /-- Grunddienstbarkeit. -/
  | grunddienstbarkeit
  /-- Eine andere Dienstbarkeit. -/
  | andereDienstbarkeit
  /-- Kein Servitutsrecht (etwa ein Pfandrecht). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ein bücherliches Recht am Grundbuchskörper und die drei Tatsachen des § 13 Abs 5, die es zur Nicht-Belastung machen. -/
structure Last where
  /-- Abs 5 Z 1: Dienstbarkeit mit bestimmten räumlichen Grenzen (§ 12 Abs 2 GBG), die sich nicht auf die Trennstücke bezieht
      (§ 3 Abs 2). -/
  raeumlichBegrenztOhneBezug : Bool
  /-- Abs 5 Z 2: Grunddienstbarkeit, die mitübertragen wird (§ 3 Abs 1). -/
  mituebertragen : Bool
  /-- Abs 5 Z 3: Der Buchberechtigte hat der lastenfreien Abschreibung zugestimmt. -/
  zugestimmt : Bool
  /-- Art des Rechts: Z 1 wirkt nur bei Dienstbarkeiten, Z 2 nur bei Grunddienstbarkeiten. -/
  art : Lastart

/-- § 13 Abs 5: Die Last gilt als Belastung im Sinn des Abs 4, wenn **keine** der drei Ausnahmen der Ziffern 1 bis 3 zutrifft.
    @key 10001787/p13/abs5/satz1
    @key 10001787/p13/abs5/z1
    @key 10001787/p13/abs5/z2
    @key 10001787/p13/abs5/z3 -/
def Last.giltAlsBelastung (l : Last) : Bool :=
  !((l.raeumlichBegrenztOhneBezug && l.art != .sonstige) || (l.mituebertragen && l.art == .grunddienstbarkeit) || l.zugestimmt)

/-- **Satz (Abs 5 Z 1 und 2):** Ein Recht, das keine Dienstbarkeit ist (etwa ein Pfandrecht), gilt ohne Zustimmung immer als Belastung,
    welche Angaben zu räumlichen Grenzen oder zur Mitübertragung auch gemacht werden. -/
theorem sonstige_last_ohne_zustimmung_belastet (r m : Bool) :
    (Last.mk r m false .sonstige).giltAlsBelastung = true := by
  cases r <;> cases m <;> rfl

/-- **Satz (Abs 5 Z 1 und 2 bei einer anderen Dienstbarkeit):** Z 1 nimmt sie aus der Belastung aus, die Mitübertragung nach Z 2
    (nur Grunddienstbarkeiten) nicht. -/
theorem andere_dienstbarkeit_nur_z1 :
    (Last.mk true false false .andereDienstbarkeit).giltAlsBelastung = false ∧
    (Last.mk false true false .andereDienstbarkeit).giltAlsBelastung = true := by decide

/-- § 13 Abs 4 Satz 1 („belasteten Grundbuchskörper“) in Verbindung mit Abs 5: Der Grundbuchskörper ist belastet, wenn mindestens eine
    seiner Lasten als Belastung gilt. -/
def belastet (lasten : List Last) : Bool := lasten.any Last.giltAlsBelastung

/-- Die Wertangaben für Abs 4 Z 1 (alle Beträge in Cent). -/
structure Gesamtwert where
  /-- Wert des Grundbuchskörpers vor der Abschreibung. -/
  vorherCent : Int
  /-- Wert der bei dem Grundbuchskörper verbleibenden Grundstücke nach der Abschreibung. -/
  verbleibendCent : Int
  /-- Wert der gleichzeitig zugeschriebenen Trennstücke. -/
  zugeschriebenCent : Int
  /-- Steht der Wert „offenbar“ fest (Abs 4 Z 1: „offenbar um nicht mehr als“)? Wertung; keine Voreinstellung. -/
  offenbar : Wertung

/-- § 13 Abs 4 Z 1: Verringerung des Werts der verbleibenden Grundstücke „zuzüglich des Werts der gleichzeitig zugeschriebenen
    Trennstücke“ (Lesart 4: Wert vorher minus Wert nachher, beide Teile). -/
def Gesamtwert.verringerungCent (g : Gesamtwert) : Int :=
  g.vorherCent - (g.verbleibendCent + g.zugeschriebenCent)

/-! ## Abs 3 und Abs 4: die Voraussetzungen -/

/-- § 13 Abs 3 für ein Trennstück: `ja`, wenn der Wertverlust 2 000 Euro nicht übersteigt und der Wert offenbar feststeht; `nein`, wenn er
    sie übersteigt (das steht aus der Zahl fest, auch wenn der Wert nicht „offenbar“ ist); sonst `offen`.
    @key 10001787/p13/abs3 -/
def abs3 (t : Trennstueck) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (t.wertverlustCent ≤ wertgrenzeCent))) t.offenbar

/-- § 13 Abs 3 („jedes einzelnen Trennstücks“): Alle Trennstücke erfüllen Abs 3; ein überschrittenes Trennstück entscheidet auf `nein`
    (Feststehend schlägt offen). Ohne Trennstück ist der Tatbestand des § 13 Abs 1 („ein Trennstück oder mehrere Trennstücke“) nicht
    erfüllt: `nein`. -/
def abs3Alle (ts : List Trennstueck) : Wertung :=
  if ts.isEmpty then .nein else ts.foldl (fun acc t => Wertung.und acc (abs3 t)) .ja

/-- Summe der Flächeninhalte der Trennstücke in Quadratmetern (Abs 4 Z 2). -/
def flaecheSumme (ts : List Trennstueck) : Nat := (ts.map Trennstueck.flaecheQm).sum

/-- § 13 Abs 4 Z 2: „die Summe der Flächeninhalte der Trennstücke 5 vom Hundert des Flächeninhalts des Grundbuchskörpers nicht übersteigt“
    (ganzzahlig: 100 mal die Summe höchstens 5 mal die Fläche).
    @key 10001787/p13/abs4/z2 -/
def flaecheOk (ts : List Trennstueck) (grundbuchskoerperQm : Nat) : Bool :=
  decide (100 * flaecheSumme ts ≤ 5 * grundbuchskoerperQm)

/-- § 13 Abs 4 Z 1: Die Verringerung insgesamt beträgt nicht mehr als 2 000 Euro und steht offenbar fest (`nein`, wenn die Zahl die Grenze
    übersteigt).
    @key 10001787/p13/abs4/z1 -/
def abs4Z1 (g : Gesamtwert) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (g.verringerungCent ≤ wertgrenzeCent))) g.offenbar

/-- § 13 Abs 4 Z 3: Innerhalb von fünf Jahren vor der Bewilligung ist keine lastenfreie Abschreibung auf Grund des Abs 4 vorgenommen worden
    (`none`: keine frühere; Lesart 1: ein Vorgang am Tag, der fünf Jahre vor der Bewilligung liegt, liegt noch im Zeitraum).
    @key 10001787/p13/abs4/z3 -/
def abs4Z3 (fruehere : Option Datum) (bewilligung : Datum) : Bool :=
  match fruehere with
  | none => true
  | some d => Datum.lt (Datum.plusJahre d 5) bewilligung

/-- Die Eingabe einer Abschreibung nach § 13; alle Felder sind Pflichtfelder (keine Voreinstellung). -/
structure Fall where
  /-- Die Trennstücke (Abs 1). -/
  trennstuecke : List Trennstueck
  /-- Die bücherlichen Rechte am Grundbuchskörper (Abs 5). -/
  lasten : List Last
  /-- Die Wertangaben für Abs 4 Z 1. -/
  gesamt : Gesamtwert
  /-- Flächeninhalt des Grundbuchskörpers in Quadratmetern (Abs 4 Z 2). -/
  grundbuchskoerperQm : Nat
  /-- Die letzte lastenfreie Abschreibung auf Grund des Abs 4 (Z 3), falls es eine gab. -/
  fruehere : Option Datum
  /-- Der Tag der Bewilligung der Abschreibung (Z 3). -/
  bewilligung : Datum
  /-- Abs 4 Z 4: Wird die Ausübung einer Dienstbarkeit nicht unmöglich gemacht oder behindert? (Wertung; keine Voreinstellung.) -/
  dienstbarkeitUnbehindert : Wertung

/-- § 13 Abs 4 Z 1 bis 4 zusammen (Kleene-„und“: eine feststehend fehlende Voraussetzung ergibt `nein`, auch wenn eine andere offen ist).
    @key 10001787/p13/abs4/satz1
    @key 10001787/p13/abs4/z4 -/
def abs4 (f : Fall) : Wertung :=
  Wertung.und (Wertung.und (abs4Z1 f.gesamt) (Wertung.ofBool (flaecheOk f.trennstuecke f.grundbuchskoerperQm)))
    (Wertung.und (Wertung.ofBool (abs4Z3 f.fruehere f.bewilligung)) f.dienstbarkeitUnbehindert)

/-- **Zulässigkeit der lastenfreien Abschreibung im vereinfachten Verfahren nach § 13 Abs 3 und 4** (ohne Zustimmung der Buchberechtigten): Abs 3 für jedes Trennstück; ist der Grundbuchskörper belastet
    (Abs 5), überdies Abs 4. `ja`: nach § 13 zulässig; `nein`: nach § 13 nicht zulässig; `offen`: hängt von einer offenen Wertung ab (Offenbarkeit des Werts,
    Z 4). Das ist nicht die Zulässigkeit der Abschreibung überhaupt: Eine **lastenpflichtige** Abschreibung (neue Einlage, Pfandrechte als Simultanhypotheken, § 3 Abs 1) braucht keine Zustimmung der
    Buchberechtigten und ist hier nicht gerechnet; `nein` heißt nur, dass der Weg des § 13 verschlossen ist (bleibt: Zustimmung, Aufforderungsverfahren nach § 4, lastenpflichtige Abschreibung). -/
def zulaessig (f : Fall) : Wertung :=
  Wertung.und (abs3Alle f.trennstuecke) (if belastet f.lasten then abs4 f else .ja)

/-! ## Sätze -/

/-- Hilfssatz: `und` ist genau dann `ja`, wenn beide Seiten `ja` sind. -/
theorem und_eq_ja {a b : Wertung} : Wertung.und a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> simp [Wertung.und]

/-- **Satz (ausgewiesen: folgt aus der Definition):** Fünf Prozent, ganzzahlig: Die Fläche ist genau dann in Ordnung, wenn 20 mal die
    Summe der Trennstückflächen nicht größer ist als die Fläche des Grundbuchskörpers (§ 13 Abs 4 Z 2). -/
theorem flaeche_iff (ts : List Trennstueck) (g : Nat) : flaecheOk ts g = true ↔ 20 * flaecheSumme ts ≤ g := by
  simp only [flaecheOk, decide_eq_true_eq]
  omega

/-- **Grenze beidseitig (Abs 4 Z 2):** Bei 10 000 m² Fläche des Grundbuchskörpers sind 500 m² Trennstücke in Ordnung (genau fünf Prozent),
    501 m² nicht mehr. -/
theorem flaeche_grenze :
    flaecheOk [⟨500, 0, .ja⟩] 10000 = true ∧ flaecheOk [⟨501, 0, .ja⟩] 10000 = false := by decide

/-- **Grenze beidseitig (Abs 3):** 2 000 Euro (200 000 Cent) Wertverlust bei offenbarem Wert sind zulässig, 2 000,01 Euro nicht (das
    steht auch bei nicht offenbarem Wert fest: `nein`); bei 2 000 Euro und nicht offenbarem Wert ist das Ergebnis offen. -/
theorem abs3_grenze :
    abs3 ⟨0, 200000, .ja⟩ = .ja ∧ abs3 ⟨0, 200001, .ja⟩ = .nein ∧ abs3 ⟨0, 200001, .offen⟩ = .nein ∧
    abs3 ⟨0, 200000, .offen⟩ = .offen := by decide

/-- **Nicht offenbarer Wert (`.nein`):** Wird die Offenbarkeit verneint, ist Abs 3 nicht erfüllt (`nein`), auch bei kleinem Wertverlust; bei `.offen` bleibt es offen. -/
theorem abs3_nicht_offenbar : abs3 ⟨0, 100, .nein⟩ = .nein ∧ abs3 ⟨0, 100, .offen⟩ = .offen := by decide

/-- **Grenze beidseitig (Abs 4 Z 1):** Verringerung insgesamt genau 2 000 Euro (Wert vorher 50 000 Euro, danach 40 000 Euro verbleibend
    plus 8 000 Euro zugeschrieben) ist zulässig, ein Cent mehr nicht. -/
theorem abs4Z1_grenze :
    abs4Z1 ⟨5000000, 4000000, 800000, .ja⟩ = .ja ∧ abs4Z1 ⟨5000000, 4000000, 799999, .ja⟩ = .nein := by decide

/-- **Satz:** Alle Trennstücke erfüllen Abs 3 genau dann, wenn jedes einzelne es tut (ein `foldl` über die Liste ist das „jedes einzelnen
    Trennstücks“ des Wortlauts). -/
theorem abs3Alle_ja_iff (ts : List Trennstueck) : abs3Alle ts = .ja ↔ ts ≠ [] ∧ ∀ t ∈ ts, abs3 t = .ja := by
  have key : ∀ (acc : Wertung) (ts : List Trennstueck),
      ts.foldl (fun a t => Wertung.und a (abs3 t)) acc = .ja ↔ acc = .ja ∧ ∀ t ∈ ts, abs3 t = .ja := by
    intro acc ts
    induction ts generalizing acc with
    | nil => simp
    | cons x xs ih =>
      simp only [List.foldl_cons, ih, und_eq_ja, List.mem_cons, forall_eq_or_imp]
      constructor
      · rintro ⟨⟨h1, h2⟩, h3⟩; exact ⟨h1, h2, h3⟩
      · rintro ⟨h1, h2, h3⟩; exact ⟨⟨h1, h2⟩, h3⟩
  unfold abs3Alle
  cases ts with
  | nil => simp
  | cons x xs =>
    simp only [List.isEmpty_cons, Bool.false_eq_true, ite_false, key]
    simp

/-- Ohne Trennstück gibt es den Weg des § 13 nicht. -/
theorem ohne_trennstueck_nein : abs3Alle [] = .nein := by decide

/-- **Satz (Monotonie in der Zahl):** Verringert sich der Wertverlust eines Trennstücks (bei gleicher Offenbarkeit), bleibt Abs 3 erfüllt.
    Eine Grenze, die nur nach oben begrenzt, wird mit weniger Wertverlust nicht schlechter. -/
theorem abs3_mono (t t' : Trennstueck) (hw : t'.wertverlustCent ≤ t.wertverlustCent) (ho : t'.offenbar = t.offenbar)
    (h : abs3 t = .ja) : abs3 t' = .ja := by
  unfold abs3 at *
  rw [ho]
  have h1 := (und_eq_ja.mp h).1
  have h2 := (und_eq_ja.mp h).2
  rw [h2]
  have : decide (t.wertverlustCent ≤ wertgrenzeCent) = true := by
    cases hb : decide (t.wertverlustCent ≤ wertgrenzeCent)
    · simp [Wertung.ofBool, hb] at h1
    · rfl
  have hle : t.wertverlustCent ≤ wertgrenzeCent := of_decide_eq_true this
  have hle' : t'.wertverlustCent ≤ wertgrenzeCent := Int.le_trans hw hle
  simp [Wertung.ofBool, hle', Wertung.und]

/-- **Satz:** Ist die Abschreibung nach dem Modell zulässig (`ja`), so ist Abs 3 für alle Trennstücke erfüllt. Abs 4 kann ein „ja“
    nur zu „nein“ oder „offen“ machen, nie ersetzt es Abs 3. -/
theorem zulaessig_ja_abs3_ja (f : Fall) (h : zulaessig f = .ja) : abs3Alle f.trennstuecke = .ja :=
  (und_eq_ja.mp h).1

/-- **Satz:** Gilt keine Last als Belastung (Abs 5), ist die Zulässigkeit allein durch Abs 3 bestimmt (Abs 4 entfällt). -/
theorem zulaessig_ohne_last (f : Fall) (h : belastet f.lasten = false) : zulaessig f = abs3Alle f.trennstuecke := by
  unfold zulaessig
  rw [h]
  cases abs3Alle f.trennstuecke <;> rfl

/-- **Satz (Abs 5 Z 3):** Hat jeder Buchberechtigte der lastenfreien Abschreibung zugestimmt, ist der Grundbuchskörper im Sinn des Abs 4
    nicht belastet; Abs 4 ist dann nicht zu prüfen. -/
theorem zustimmung_macht_unbelastet (ls : List Last) (h : ∀ l ∈ ls, l.zugestimmt = true) : belastet ls = false := by
  unfold belastet
  rw [List.any_eq_false]
  intro l hl
  have := h l hl
  simp [Last.giltAlsBelastung, this]

/-! ## Nicht-Leerheit: Beispiele mit allen Ausgängen -/

/-- Ein Beispiel: 10 000 m² Grundbuchskörper, ein Trennstück von 200 m² mit 1 500 Euro Wertverlust, eine Hypothek ohne Zustimmung, keine
    frühere lastenfreie Abschreibung, Bewilligung am 13. Dezember 2026, Dienstbarkeit unbehindert. -/
def beispielBelastet : Fall where
  trennstuecke := [⟨200, 150000, .ja⟩]
  lasten := [⟨false, false, false, .sonstige⟩]
  gesamt := ⟨5000000, 4850000, 0, .ja⟩
  grundbuchskoerperQm := 10000
  fruehere := none
  bewilligung := ⟨2026, 12, 13⟩
  dienstbarkeitUnbehindert := .ja

/-- **Ausgang `ja`:** Das Beispiel ist zulässig. -/
theorem beispiel_ja : zulaessig beispielBelastet = .ja := by decide

/-- **Ausgang `nein` (belastet, Fläche):** Wird dasselbe Trennstück 600 m² groß (6 Prozent), ist die Abschreibung nicht zulässig;
    Abs 3 allein wäre erfüllt (1 500 Euro). -/
theorem beispiel_nein_flaeche :
    zulaessig { beispielBelastet with trennstuecke := [⟨600, 150000, .ja⟩] } = .nein ∧
    abs3Alle [⟨600, 150000, .ja⟩] = .ja := by decide

/-- **Ausgang `offen`:** Ist nicht entschieden, ob die Dienstbarkeit behindert wird, bleibt es offen. Zugleich: Fehlt eine Voraussetzung
    feststehend (Fläche 6 Prozent), ist das Ergebnis `nein`, nicht `offen` (Feststehend schlägt offen). -/
theorem beispiel_offen_und_nein :
    zulaessig { beispielBelastet with dienstbarkeitUnbehindert := .offen } = .offen ∧
    zulaessig { beispielBelastet with dienstbarkeitUnbehindert := .offen, trennstuecke := [⟨600, 150000, .ja⟩] } = .nein := by decide

/-- **Beispiel zu `zustimmung_macht_unbelastet`:** Hat der Hypothekargläubiger zugestimmt, ist der Grundbuchskörper unbelastet, und die
    Abs-4-Voraussetzungen (hier: 600 m², 6 Prozent) sind nicht zu prüfen; die Abschreibung ist zulässig. -/
theorem beispiel_zustimmung :
    zulaessig { beispielBelastet with lasten := [⟨false, false, true, .sonstige⟩], trennstuecke := [⟨600, 150000, .ja⟩] } = .ja := by decide

/-- **Befund (Lesart, siehe Kopf):** Bei unbelastetem Grundbuchskörper dürfen drei Trennstücke zu je 2 000 Euro Wertverlust (zusammen
    6 000 Euro) gleichzeitig abgeschrieben werden: Abs 3 begrenzt nur jedes einzelne. -/
theorem unbelastet_summe_unbeschraenkt :
    zulaessig { beispielBelastet with
      lasten := [],
      trennstuecke := [⟨100, 200000, .ja⟩, ⟨100, 200000, .ja⟩, ⟨100, 200000, .ja⟩],
      gesamt := ⟨5000000, 4400000, 0, .ja⟩ } = .ja := by decide

/-- **Befund (Lesart):** Derselbe Sachverhalt bei belastetem Grundbuchskörper (Hypothek ohne Zustimmung) scheitert an Abs 4 Z 1: die
    Verringerung insgesamt beträgt 6 000 Euro. -/
theorem belastet_summe_begrenzt :
    zulaessig { beispielBelastet with
      trennstuecke := [⟨100, 200000, .ja⟩, ⟨100, 200000, .ja⟩, ⟨100, 200000, .ja⟩],
      gesamt := ⟨5000000, 4400000, 0, .ja⟩ } = .nein := by decide

/-- **Grenze beidseitig (Abs 4 Z 3, Lesart 1):** Eine lastenfreie Abschreibung auf Grund des Abs 4 am 13. 12. 2021 liegt für eine Bewilligung
    am 13. 12. 2026 noch im Zeitraum (Z 3 nicht erfüllt), am 12. 12. 2021 nicht mehr (Z 3 erfüllt). -/
theorem frist_fuenf_jahre_grenze :
    abs4Z3 (some ⟨2021, 12, 13⟩) ⟨2026, 12, 13⟩ = false ∧ abs4Z3 (some ⟨2021, 12, 12⟩) ⟨2026, 12, 13⟩ = true ∧
    abs4Z3 none ⟨2026, 12, 13⟩ = true := by decide

/-- **Beispiel:** Die Frist des Abs 4 Z 3 wirkt im Ganzen: eine frühere lastenfreie Abschreibung am 13. 12. 2021 macht die Abschreibung am
    13. 12. 2026 bei belastetem Grundbuchskörper unzulässig, bei unbelastetem nicht. -/
theorem frist_wirkt_nur_bei_belastung :
    zulaessig { beispielBelastet with fruehere := some ⟨2021, 12, 13⟩ } = .nein ∧
    zulaessig { beispielBelastet with fruehere := some ⟨2021, 12, 13⟩, lasten := [] } = .ja := by decide

end AustrianLawLean.LiegTeilG.Abschreibung
