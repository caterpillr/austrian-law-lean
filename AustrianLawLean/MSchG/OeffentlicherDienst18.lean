import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MSchG.Aufloesung
import AustrianLawLean.MSchG.BefristungEntgelt10
import AustrianLawLean.MSchG.Mutterschutz

/-!
# Mutterschutzgesetz 1979: öffentlicher Dienst, Schutz und Beendigung (§§ 18 bis 22a)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Mutterschutzgesetz 1979 (Gesetzesnummer `10008464`):
§ 18 (`NOR40052572`), § 18a (`NOR40052573`), § 19 (`NOR12117153`), § 20 (`NOR40178143`), § 21 (`NOR12099232`),
§ 22 (`NOR12099233`), § 22a (`NOR40146721`).

Die Sonderregeln gelten nur im Dienstverhältnis des § 18; wer dort nicht steht (etwa bei Land oder Gemeinde außerhalb
eines Betriebs), wird nach anderem Recht (Landesrecht) beurteilt. Jede Sonderregel hier prüft das zuerst (`unter18`);
`erfasst18`, `oeffentlichRechtlich`, `gilt10`, `gilt12` und `nach21Zulaessig` sind die Hilfen dafür.

Zitate:
* **§ 18 MSchG 1979:**
  * § 18 Satz 1: „Die Abschnitte 2 bis 7 gelten mit den in den §§ 18a bis 23 enthaltenen Abweichungen für Dienstnehmerinnen, die in einem Dienstverhältnis“
  * § 18 Z 1: „zum Bund,“
  * § 18 Z 2: „zu einem Land, einer Gemeinde oder einem Gemeindeverband, sofern die Dienstnehmerin in einem Betrieb tätig ist,“
  * § 18 Z 3: „gemäß Art. 14 Abs. 2 B-VG,“
  * § 18 Z 4: „gemäß Art. 14a Abs. 3 B-VG“
  * § 18 Schlussteil Satz 1: „stehen, weiters für Dienstnehmerinnen in einem Dienstverhältnis zu einer Stiftung, einer Anstalt oder einem Fonds, auf das nach dem Vertragsbedienstetengesetz 1948, BGBl. Nr. 86, dessen § 1 Abs. 2 sinngemäß anzuwenden ist.“
* **§ 18a MSchG 1979:**
  * § 18a Abs 1 Satz 1: „§§ 2a Abs. 5, 15k Abs. 1 und 15l Abs. 1 ist für Dienststellen, die nicht unter den II.“
  * § 18a Abs 1 Satz 2: „Teil des Arbeitsverfassungsgesetzes, BGBl. Nr. 22/1974, fallen, mit der Maßgabe anzuwenden, daß an die Stelle des Betriebsrates die Personalvertretung tritt.“
  * § 18a Abs 2: „§ 2b Abs. 1 und Abs. 2 Satz 1 ist für öffentlich-rechtliche Dienstnehmerinnen mit der Maßgabe anzuwenden, daß die Dienstnehmerin an einem ihrer bisherigen dienstrechtlichen Stellung zumindest entsprechenden Arbeitsplatz zu verwenden ist.“
* **§ 19 MSchG 1979:**
  * § 19 Abs 1: „§ 3 Abs. 6 ist mit der Maßgabe anzuwenden, daß die Meldung über die Schwangerschaft einer Dienstnehmerin in Dienststellen des Bundes, auf die das Bundes-Bedienstetenschutzgesetz, BGBl. I Nr. 70/1999, anzuwenden ist, dem Arbeitsinspektorat zu übermitteln ist.“
  * § 19 Abs 2 Satz 1: „Das Arbeitsinspektorat hat dem Dienststellenleiter in den Angelegenheiten der §§ 4, 4a, 5 Abs. 4 und 9 Abs. 3 und 4 Empfehlungen zu erteilen.“
  * § 19 Abs 2 Satz 2: „§ 89 des Bundes-Bedienstetenschutzgesetzes ist anzuwenden.“
* **§ 20 MSchG 1979:**
  * § 20 Abs 1: „§ 10 Abs. 3 bis 7 ist nicht anzuwenden.“
  * § 20 Abs 2: „Während der Dauer des in den §§ 10, 15, 15a, 15c und 15d geregelten Kündigungsschutzes und bis zum Ablauf von vier Monaten nach dem Aufhören dieses Schutzes kann ein Rechtsanspruch auf die Umwandlung eines kündbaren Dienstverhältnisses in ein unkündbares (definitives) Dienstverhältnis nicht erworben werden.“
  * § 20 Abs 2a: „Abweichend von Abs. 2 kann die Beamtin während der Inanspruchnahme einer Karenz gemäß § 15a durch den anderen Elternteil einen Rechtsanspruch auf Umwandlung eines kündbaren in ein unkündbares (definitives) Dienstverhältnis erwerben.“
  * § 20 Abs 2b: „Während der Dauer einer aufgeschobenen Karenz kann ein Rechtsanspruch auf Umwandlung eines kündbaren in ein unkündbares (definitives) Dienstverhältnis nicht erworben werden.“
  * § 20 Abs 3: „Die Definitivstellung nach Ablauf der im Abs. 2 genannten Frist wirkt auf den Zeitpunkt zurück, in dem sie ohne die Aufschiebung im Sinne des Abs. 2 erfolgt wäre.“
  * § 20 Abs 4: „§ 10 Abs. 8 ist mit der Maßgabe anzuwenden, dass Ansprüche auf Grund des Bundes-Gleichbehandlungsgesetzes (B-GlBG), BGBl. Nr. 100/1993, unberührt bleiben.“
* **§ 21 MSchG 1979:**
  * § 21 Satz 1: „Eine einvernehmliche Auflösung des Dienstverhältnisses während der Dauer des Kündigungsschutzes ist nur dann rechtswirksam, wenn sie schriftlich vereinbart wurde.“
  * § 21 Satz 2: „Bei Minderjährigen muß dieser Vereinbarung eine Bescheinigung eines Gerichtes (§ 92 ASGG), der Personalvertretung oder des Betriebsrates beigeschlossen sein, aus der hervorgeht, daß die Dienstnehmerin über den Kündigungsschutz nach diesem Bundesgesetz belehrt wurde.“
* **§ 22 MSchG 1979:**
  * § 22 Abs 1: „§ 12 ist nicht anzuwenden, wenn die Entlassung der Bediensteten durch das rechtskräftige Erkenntnis einer auf Grund gesetzlicher oder anderer dienstrechtlicher Vorschriften gebildeten Disziplinarkommission (Disziplinargericht) verfügt wird oder das Dienstverhältnis kraft Gesetzes erlischt.“
  * § 22 Abs 2: „Unbeschadet der im § 12 Abs. 2 angeführten Entlassungsgründe kann das Gericht die Zustimmung zur Entlassung erteilen, wenn sich nachträglich herausstellt, daß die Vertragsbedienstete die Aufnahme in das Dienstverhältnis durch unwahre Angaben, ungültige Urkunden oder durch Verschweigen von Umständen erschlichen hat, die ihre Aufnahme nach den Bestimmungen des Vertragsbedienstetengesetzes oder anderer österreichischer Rechtsvorschriften ausgeschlossen hätten.“
* **§ 22a MSchG 1979:**
  * § 22a: „Beamtinnen und Vertragsbedienstete, die gemäß § 3 Abs. 3 nicht beschäftigt werden dürfen, haben keinen Anspruch nach § 14 Abs. 2 für Zeiten, während derer ein Anspruch nach § 13d Gehaltsgesetz 1956 (GehG), BGBl Nr. 54 oder § 24b VBG besteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Der Vermerk zu § 18 (‚Diese Anordnung konnte nicht durchgeführt werden‘, Dienstrechts-Novelle 2025) ist ein Hinweis des
RIS und wird nicht gerechnet. Übergang: § 40 Abs 35 Z 2 (Fassung 2025 des § 18, nur das Zitat des VBG).

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `Justiz` `MuttSchG §20` (1 Treffer), `§21` (0), `MSchG 1979 §18`, `§18a`, `§19`, `§20`,
`§21`, `§22`, `§22a` (je 0); `VwGH` `MSchG 1979 §20` (4), `§21` und `§22` (je 0).
* **VwGH 2010/12/0171** (ECLI:AT:VWGH:2011:2010120171.X02): »Da nach dem Vorgesagten Schwangere, deren Schwangerschaft dem Dienstgeber nicht bekannt ist, zwar keinen Kündigungsschutz nach § 10 Abs. 1 MSchG 1979, wohl aber nach Abs. 2 leg. cit. genießen, stand § 20 Abs. 2 MSchG 1979 im Hinblick auf die nunmehr getroffene Feststellung, die Bfin sei im Antragszeitpunkt bereits schwanger gewesen, dem Eintritt einer Definitivstellung im Antragszeitpunkt entgegen.«
* **VwGH 2009/12/0137** (ECLI:AT:VWGH:2010:2009120137.X02, Landeslehrer): »Ist während des gesamten Beurteilungszeitraumes § 20 Abs. 2 MSchG 1979 dem Eintritt der Definitivstellung entgegen gestanden, so kann eine auf diese Begründung gestützte Feststellung des Nichteintritts der Definitivstellung nicht als rechtswidrig erkannt werden.« Nach Wegfall des Hindernisses kann neu beantragt werden, rückwirkend nach Abs 3.
* **VwGH 2009/12/0137** (ECLI:AT:VWGH:2010:2009120137.X01): »Dass ein solcher Antrag eine rückwirkende Definitivstellung bewirkte, ist dem Gesetz (sieht man von § 20 Abs. 3 MSchG ab) nicht zu entnehmen.«
* **OGH RS0071209** (4Ob47/65, ECLI:AT:OGH0002:1965:RS0071209), zum Verfahren der Klage gegen eine Entlassung nach der früheren Fassung: nicht modelliert.

## Befunde

* **Kein Weg über das Gericht (`mschg_keine_gerichtszustimmung`):** § 10 Abs 3 bis 7 gilt nicht. Die Zustimmung des
  Gerichts macht eine Kündigung in der Schutzzeit daher nicht wirksam; wirksam bleibt sie nach § 10 Abs 1 bei
  Unkenntnis, wenn die Bekanntgabe nach Abs 2 unterbleibt.
* **Minderjährige (`mschg_einvernehmlich21_av`):** § 21 nennt Gericht, Personalvertretung oder Betriebsrat. Die
  gesetzliche Interessenvertretung (§ 10 Abs 7, etwa die Arbeiterkammer) steht nicht in der Liste.

## Nicht modelliert

* Die Folgen der Definitivstellung selbst und die Voraussetzungen des Antrags (Dienstrecht).
* § 19 Abs 2 Satz 2 (§ 89 B-BSG): Verweis auf ein anderes Gesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 bis 22a MSchG 1979 | `mschg_keine_gerichtszustimmung`, `mschg_definitivstellung_grenze`, `mschg_einvernehmlich21_av`

set_option autoImplicit false

/-! @nicht-modelliert 10008464/p18/s1/satz2: Vermerk des RIS zur Dienstrechts-Novelle 2025, kein Normtext.
    @nicht-modelliert 10008464/p18/s1/satz3: Vermerk des RIS (Anordnung nicht durchführbar), kein Normtext.
    @nicht-modelliert 10008464/p19/abs2/satz2: Verweis auf § 89 B-BSG. -/

namespace AustrianLawLean.MSchG.OeffentlicherDienst18

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.MSchG.Mutterschutz

/-! ## Geltungsbereich (§ 18) und Dienststellung -/

/-- Zu wem das Dienstverhältnis besteht (§ 18 Z 1 bis 4 und Schlussteil). -/
inductive Traeger where
  | bund
  /-- Land, Gemeinde oder Gemeindeverband; `inBetrieb`: die Dienstnehmerin ist in einem Betrieb tätig. -/
  | landGemeinde (inBetrieb : Wertung)
  /-- Art 14 Abs 2 B-VG (Lehrerinnen an öffentlichen Pflichtschulen). -/
  | art14Abs2
  /-- Art 14a Abs 3 B-VG (land- und forstwirtschaftliche Berufs- und Fachschulen). -/
  | art14aAbs3
  /-- Stiftung, Anstalt oder Fonds; `vbgSinngemaess`: § 1 Abs 2 VBG ist sinngemäß anzuwenden. -/
  | stiftungAnstaltFonds (vbgSinngemaess : Wertung)
  /-- Privates Arbeitsverhältnis. -/
  | privat
  | unbekannt
  deriving DecidableEq, Repr

/-- § 18: Steht die Dienstnehmerin in einem der genannten Dienstverhältnisse?
    @key 10008464/p18/t1/satz1, 10008464/p18/z1, 10008464/p18/z2, 10008464/p18/z3, 10008464/p18/z4, 10008464/p18/s1/satz1 -/
def erfasst18 : Traeger → Wertung
  | .bund => .ja
  | .landGemeinde b => b
  | .art14Abs2 => .ja
  | .art14aAbs3 => .ja
  | .stiftungAnstaltFonds v => v
  | .privat => .nein
  | .unbekannt => .offen

/-- Welche Stellung die Dienstnehmerin hat (die Kreise der §§ 18a bis 23). -/
inductive Stellung where
  | bundesbeamtin
  | bundesbeamtinLehrerin
  /-- Landeslehrerin (§ 1 Abs 1 LDG 1984). -/
  | landeslehrerin
  /-- Land- und forstwirtschaftliche Landeslehrerin (§ 1 Abs 1 LLDG 1985). -/
  | luFLandeslehrerin
  | klassenlehrerin
  | richterin
  | richteramtsanwaerterin
  /-- Öffentlich-rechtliche Dienstnehmerin, die keinem der anderen Fälle zugeordnet ist, also keine der in § 23 Abs 8
      aufgezählten (etwa Gemeindebeamtin). -/
  | sonstigeBeamtin
  /-- Vertragsbedienstete ohne Lehrverpflichtung. -/
  | vertragsbedienstete
  /-- Vertragslehrperson nach dem VBG. -/
  | vertragslehrperson
  /-- Landesvertragslehrperson nach LVG oder LLVG. -/
  | landesvertragslehrperson
  /-- Beamtin des Schulaufsichtsdienstes. -/
  | schulaufsichtBeamtin
  /-- Bedienstete des Schulqualitätsmanagements oder der Schulevaluation (Rechtsform nicht genannt). -/
  | sqmOderEvaluation
  | unbekannt
  deriving DecidableEq, Repr

/-- Ist die Dienstnehmerin öffentlich-rechtlich (Beamtin, Richterin, Landeslehrerin)? § 23 Abs 8 nennt
    Klassenlehrerinnen unter „diese Beamtinnen“; das trägt Abs 8 bis 10. ‚Klassenlehrerin‘ ist aber eine Funktion, die
    Rechtsform für die übrigen Absätze sagt § 23 nicht. Bei Bediensteten der Schulevaluation ebenso: offen. -/
def oeffentlichRechtlich : Stellung → Wertung
  | .bundesbeamtin | .bundesbeamtinLehrerin | .landeslehrerin | .luFLandeslehrerin | .richterin
  | .richteramtsanwaerterin | .sonstigeBeamtin | .schulaufsichtBeamtin => .ja
  | .vertragsbedienstete | .vertragslehrperson | .landesvertragslehrperson => .nein
  | .klassenlehrerin | .sqmOderEvaluation | .unbekannt => .offen

/-- Ergebnis einer Sonderregel: `nichtNach18`, wenn das Dienstverhältnis nicht unter § 18 fällt. -/
inductive Nach18 (α : Type) where
  | nichtNach18
  | offen18
  | nach (x : α)
  deriving DecidableEq, Repr

/-- § 18 als Voraussetzung jeder Sonderregel. -/
def unter18 {α : Type} (t : Traeger) (x : α) : Nach18 α :=
  match erfasst18 t with
  | .ja => .nach x
  | .nein => .nichtNach18
  | .offen => .offen18

/-- Landes- und Gemeindebedienstete außerhalb eines Betriebs sind nicht erfasst, im Betrieb schon; unbekannt bleibt
    offen. -/
theorem mschg_geltung18 :
    erfasst18 (.landGemeinde .nein) = .nein ∧ erfasst18 (.landGemeinde .ja) = .ja ∧
    erfasst18 (.landGemeinde .offen) = .offen ∧ erfasst18 .art14Abs2 = .ja ∧ erfasst18 .art14aAbs3 = .ja ∧
    erfasst18 .bund = .ja ∧ erfasst18 (.stiftungAnstaltFonds .ja) = .ja ∧ erfasst18 .privat = .nein ∧
    erfasst18 .unbekannt = .offen ∧ unter18 (.landGemeinde .nein) true = .nichtNach18 ∧
    unter18 .unbekannt true = .offen18 := by decide

/-! ## Personalvertretung und gleichwertiger Arbeitsplatz (§ 18a) -/

/-- Wer an die Stelle des Betriebsrates tritt. -/
inductive Vertretung where
  | betriebsrat
  | personalvertretung
  | offen
  deriving DecidableEq, Repr

/-- § 18a Abs 1: In Dienststellen, die nicht unter den II. Teil des ArbVG fallen, tritt die Personalvertretung an die
    Stelle des Betriebsrates (§§ 2a Abs 5, 15k Abs 1, 15l Abs 1).
    @key 10008464/p18a/abs1/satz1, 10008464/p18a/abs1/satz2 -/
def vertretung18a (t : Traeger) (unterArbVGTeil2 : Wertung) : Nach18 Vertretung :=
  unter18 t (match unterArbVGTeil2 with
    | .ja => .betriebsrat
    | .nein => .personalvertretung
    | .offen => .offen)

/-- Was § 18a Abs 2 zum neuen Arbeitsplatz verlangt. -/
inductive Arbeitsplatz where
  | entspricht
  /-- Der Platz entspricht nicht mindestens der bisherigen dienstrechtlichen Stellung. -/
  | nichtAusreichend
  /-- Die Maßgabe gilt nur für öffentlich-rechtliche Dienstnehmerinnen. -/
  | ohneMassgabe
  | offen
  deriving DecidableEq, Repr

/-- § 18a Abs 2 (zu § 2b Abs 1 und 2 Satz 1): Öffentlich-rechtliche Dienstnehmerinnen sind an einem ihrer bisherigen
    dienstrechtlichen Stellung zumindest entsprechenden Arbeitsplatz zu verwenden.
    @key 10008464/p18a/abs2 -/
def arbeitsplatz18a (t : Traeger) (s : Stellung) (mindestensEntsprechend : Wertung) : Nach18 Arbeitsplatz :=
  unter18 t (match oeffentlichRechtlich s with
    | .nein => .ohneMassgabe
    | .offen => .offen
    | .ja => match mindestensEntsprechend with
      | .ja => .entspricht
      | .nein => .nichtAusreichend
      | .offen => .offen)

/-! ## Meldung und Empfehlungen (§ 19) -/

/-- § 19 Abs 1: Geht die Meldung der Schwangerschaft (§ 3 Abs 6) nach der Maßgabe an das Arbeitsinspektorat? Die Maßgabe
    betrifft Dienststellen des Bundes, auf die das Bundes-Bedienstetenschutzgesetz anzuwenden ist; sonst regelt § 19
    nichts (`none`).
    @key 10008464/p19/abs1 -/
def meldungAnArbeitsinspektorat19 (t : Traeger) (bundesdienststelleMitBbsg : Wertung) : Nach18 (Option Wertung) :=
  unter18 t (match t, bundesdienststelleMitBbsg with
    | .bund, .ja => some .ja
    | .bund, .offen => some .offen
    | _, _ => none)

/-- Angelegenheiten, für die § 19 Abs 2 die Empfehlungen nennt. -/
inductive Angelegenheit19 where
  | p4 | p4a | p5Abs4 | p9Abs3 | p9Abs4 | andere
  deriving DecidableEq, Repr

/-- § 19 Abs 2 Satz 1: Empfehlungen des Arbeitsinspektorats an den Dienststellenleiter in den aufgezählten
    Angelegenheiten.
    @key 10008464/p19/abs2/satz1 -/
def empfehlung19 (t : Traeger) (a : Angelegenheit19) : Nach18 Bool :=
  unter18 t (match a with
    | .andere => false
    | _ => true)

theorem mschg_dienststellen :
    vertretung18a .bund .nein = .nach .personalvertretung ∧ vertretung18a .bund .ja = .nach .betriebsrat ∧
    vertretung18a .bund .offen = .nach .offen ∧ vertretung18a (.landGemeinde .nein) .nein = .nichtNach18 ∧
    arbeitsplatz18a .bund .bundesbeamtin .ja = .nach .entspricht ∧
    arbeitsplatz18a .bund .bundesbeamtin .nein = .nach .nichtAusreichend ∧
    arbeitsplatz18a .bund .vertragsbedienstete .nein = .nach .ohneMassgabe ∧
    arbeitsplatz18a .bund .unbekannt .ja = .nach .offen ∧
    meldungAnArbeitsinspektorat19 .bund .ja = .nach (some .ja) ∧
    meldungAnArbeitsinspektorat19 .bund .nein = .nach none ∧
    meldungAnArbeitsinspektorat19 .bund .offen = .nach (some .offen) ∧
    meldungAnArbeitsinspektorat19 .art14Abs2 .ja = .nach none ∧
    empfehlung19 .bund .p4 = .nach true ∧ empfehlung19 .bund .andere = .nach false ∧
    empfehlung19 .bund .p9Abs4 = .nach true ∧ empfehlung19 .privat .p4 = .nichtNach18 := by decide

/-! ## Kündigung und Definitivstellung (§ 20) -/

/-- Die Absätze des § 10, die § 20 Abs 1 nicht ausschließt. -/
def gilt10 (absatz : Nat) : Bool := !(decide (3 ≤ absatz) && decide (absatz ≤ 7))

/-- § 20 Abs 1: Gilt ein Absatz des § 10? Die Abs 3 bis 7 gelten nicht.
    @key 10008464/p20/abs1 -/
def paragraph10Anwendbar (t : Traeger) (absatz : Nat) : Nach18 Bool :=
  unter18 t (gilt10 absatz)

/-- Kündigung in der Schutzzeit im Dienst nach § 18: Die Abs 1, 1a und 2 des § 10 gelten, der Weg über die
    gerichtliche Zustimmung (Abs 3, 4) nicht (§ 20 Abs 1). Eine eingeholte Zustimmung ändert daher nichts. -/
def kuendigung20 (t : Traeger) (lage : Lage) (kenntnis nachgemeldet : Bool) : Nach18 Kuendigung :=
  unter18 t (kuendigung lage kenntnis nachgemeldet false)

/-- In der Schwangerschaft mit Kenntnis ist die Kündigung rechtsunwirksam, und zwar auch dort, wo sonst das Gericht
    zustimmen könnte; im privaten Verhältnis wäre sie mit Zustimmung wirksam. -/
theorem mschg_keine_gerichtszustimmung :
    kuendigung20 .bund .schwanger true false = .nach .rechtsunwirksam ∧
    kuendigung .schwanger true false true ≠ .rechtsunwirksam ∧
    paragraph10Anwendbar .bund 3 = .nach false ∧ paragraph10Anwendbar .bund 7 = .nach false ∧
    paragraph10Anwendbar .bund 2 = .nach true ∧ paragraph10Anwendbar .bund 8 = .nach true ∧
    paragraph10Anwendbar .privat 3 = .nichtNach18 ∧
    kuendigung20 .bund .schwanger false false = .nach .wirksamOhneKenntnis ∧
    kuendigung20 .bund .schwanger false true = .nach .rechtsunwirksam := by decide

/-- § 10 Abs 8 mit der Maßgabe des § 20 Abs 4: Ansprüche nach dem Bundes-Gleichbehandlungsgesetz bleiben neben der
    Anfechtung einer Kündigung bestehen (bei Kündigung einer freien Dienstnehmerin).
    @key 10008464/p20/abs4 -/
def bGlBGAnspruchUnberuehrt (t : Traeger) (anfechtung : Bool) : Nach18 (Option Bool) :=
  unter18 t (if anfechtung then some true else none)

/-- § 20 Abs 2, 2a, 2b: Kann am `tag` kein Rechtsanspruch auf Umwandlung in ein unkündbares Dienstverhältnis erworben
    werden? `beginn` und `ende` sind der Kündigungsschutz nach §§ 10, 15, 15a, 15c, 15d; gesperrt ist bis zum Ablauf von
    vier Monaten nach seinem Ende. Die Ausnahme des Abs 2a nennt nur die Beamtin und nur die Karenz des anderen
    Elternteils (§ 15a); Abs 2b sperrt während einer aufgeschobenen Karenz.
    @key 10008464/p20/abs2, 10008464/p20/abs2a, 10008464/p20/abs2b -/
def definitivGesperrt (t : Traeger) (s : Stellung) (beginn ende tag : Datum) (andererElternteilInKarenz15a
    aufgeschobeneKarenz : Bool) : Nach18 Wertung :=
  let imZeitraum := Datum.le beginn tag && Datum.le tag (Datum.plusMonate ende 4)
  unter18 t
    (if aufgeschobeneKarenz then .ja
    else if !imZeitraum then .nein
    else if andererElternteilInKarenz15a then
      match oeffentlichRechtlich s with
      | .ja => .nein
      | .nein => .ja
      | .offen => .offen
    else .ja)

/-- Der Schutz endet am 1. 3. 2026: Bis 1. 7. 2026 ist gesperrt, ab 2. 7. nicht mehr. Während der Karenz des anderen
    Elternteils ist die Beamtin nicht gesperrt, die Vertragsbedienstete schon. -/
theorem mschg_definitivstellung_grenze :
    definitivGesperrt .bund .bundesbeamtin ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ false false = .nach .ja ∧
    definitivGesperrt .bund .bundesbeamtin ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 7, 2⟩ false false = .nach .nein ∧
    definitivGesperrt .bund .bundesbeamtin ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2025, 1, 1⟩ false false = .nach .ja ∧
    definitivGesperrt .bund .bundesbeamtin ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2024, 12, 31⟩ false false = .nach .nein ∧
    definitivGesperrt .bund .bundesbeamtin ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 1, 15⟩ true false = .nach .nein ∧
    definitivGesperrt .bund .vertragsbedienstete ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 1, 15⟩ true false = .nach .ja ∧
    definitivGesperrt .bund .unbekannt ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 1, 15⟩ true false = .nach .offen ∧
    definitivGesperrt .bund .bundesbeamtin ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2030, 1, 15⟩ false true = .nach .ja := by
  decide +kernel

/-- Stand der Definitivstellung nach § 20 Abs 3. -/
inductive Definitiv where
  /-- Die Sperre läuft noch. -/
  | nochGesperrt
  /-- Sie wirkt auf den Tag zurück, an dem sie ohne die Aufschiebung eingetreten wäre. -/
  | rueckwirkendAb (tag : Datum)
  /-- Vor dem ohne Sperre maßgeblichen Tag. -/
  | nochNichtEingetreten
  deriving DecidableEq, Repr

/-- § 20 Abs 3: `ohneAufschiebung` ist der Tag, an dem sie ohne Sperre eingetreten wäre, `sperreBeginn` und
    `sperreEnde` sind der erste und letzte Tag der Sperre; die Voraussetzungen und der Antrag (VwGH 2009/12/0137) werden nicht geprüft.
    @key 10008464/p20/abs3 -/
def definitivstellung (t : Traeger) (sperreBeginn sperreEnde ohneAufschiebung heute : Datum) : Nach18 Definitiv :=
  unter18 t
    (if Datum.lt heute ohneAufschiebung then .nochNichtEingetreten
    else if Datum.le sperreBeginn ohneAufschiebung && Datum.le ohneAufschiebung sperreEnde &&
        Datum.le heute sperreEnde then .nochGesperrt
    else .rueckwirkendAb ohneAufschiebung)

theorem mschg_definitivstellung_rueckwirkung :
    definitivstellung .bund ⟨2025, 1, 1⟩ ⟨2026, 7, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 7, 1⟩ = .nach .nochGesperrt ∧
    definitivstellung .bund ⟨2025, 1, 1⟩ ⟨2026, 7, 1⟩ ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ = .nach .nochGesperrt ∧
    definitivstellung .bund ⟨2025, 1, 1⟩ ⟨2026, 7, 1⟩ ⟨2026, 7, 1⟩ ⟨2026, 7, 1⟩ = .nach .nochGesperrt ∧
    definitivstellung .bund ⟨2025, 1, 1⟩ ⟨2026, 7, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 7, 2⟩ = .nach (.rueckwirkendAb ⟨2026, 1, 1⟩) ∧
    definitivstellung .bund ⟨2025, 1, 1⟩ ⟨2026, 7, 1⟩ ⟨2024, 1, 1⟩ ⟨2026, 1, 1⟩ = .nach (.rueckwirkendAb ⟨2024, 1, 1⟩) ∧
    definitivstellung .bund ⟨2025, 1, 1⟩ ⟨2026, 7, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 8, 31⟩ = .nach .nochNichtEingetreten ∧
    definitivstellung .bund ⟨2025, 1, 1⟩ ⟨2026, 7, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = .nach (.rueckwirkendAb ⟨2026, 9, 1⟩) ∧
    definitivstellung .privat ⟨2025, 1, 1⟩ ⟨2026, 7, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = .nichtNach18 := by
  decide +kernel

/-! ## Einvernehmliche Lösung (§ 21) -/

/-- Wer die Belehrung bescheinigt. -/
inductive Bescheinigung where
  | gericht
  | personalvertretung
  | betriebsrat
  | interessenvertretung
  | keine
  deriving DecidableEq, Repr

/-- Die in § 21 genannten Aussteller. -/
def nach21Zulaessig : Bescheinigung → Bool
  | .gericht | .personalvertretung | .betriebsrat => true
  | .interessenvertretung | .keine => false

/-- § 21: Während des Kündigungsschutzes nur schriftlich, bei Minderjährigen mit Bescheinigung eines Gerichts, der
    Personalvertretung oder des Betriebsrates (§ 10 Abs 7 ist ausgeschlossen, § 20 Abs 1). `some false`: unwirksam;
    `none`: über weitere Voraussetzungen sagt § 21 nichts; außerhalb des Schutzes regelt § 21 nichts.
    @key 10008464/p21/t1/satz1, 10008464/p21/t1/satz2 -/
def einvernehmlich21 (t : Traeger) (imSchutz schriftlich minderjaehrig : Bool) (b : Bescheinigung) :
    Nach18 (Option Bool) :=
  unter18 t (if imSchutz then Aufloesung.einvernehmlich schriftlich minderjaehrig (nach21Zulaessig b) else none)

theorem mschg_einvernehmlich21_av :
    einvernehmlich21 .bund true true true .interessenvertretung = .nach (some false) ∧
    einvernehmlich21 .bund true true true .personalvertretung = .nach none ∧
    einvernehmlich21 .bund true true true .gericht = .nach none ∧
    einvernehmlich21 .bund true true true .betriebsrat = .nach none ∧
    einvernehmlich21 .bund true true true .keine = .nach (some false) ∧
    einvernehmlich21 .bund true false false .keine = .nach (some false) ∧
    einvernehmlich21 .bund true true false .keine = .nach none ∧
    einvernehmlich21 .bund false false false .keine = .nach none ∧
    einvernehmlich21 .privat true false false .keine = .nichtNach18 := by decide

/-! ## Entlassung (§§ 22, 22a) -/

/-- Wie das Dienstverhältnis beendet wird. -/
inductive Beendigungsart where
  /-- Rechtskräftiges Erkenntnis einer Disziplinarkommission (Disziplinargericht). -/
  | disziplinarRechtskraeftig
  /-- Erlöschen kraft Gesetzes. -/
  | erloeschenKraftGesetzes
  | entlassung
  deriving DecidableEq, Repr

/-- § 22 Abs 1: Nur die Entlassung bleibt unter § 12. -/
def gilt12 (a : Beendigungsart) : Bool := a == .entlassung

/-- § 22 Abs 1: Gilt § 12 (Entlassungsschutz)? Nicht beim rechtskräftigen Disziplinarerkenntnis und beim Erlöschen
    kraft Gesetzes.
    @key 10008464/p22/abs1 -/
def paragraph12Anwendbar (t : Traeger) (a : Beendigungsart) : Nach18 Bool :=
  unter18 t (gilt12 a)

/-- Was § 22 Abs 2 dem Gericht gibt. -/
inductive Erschleichung where
  /-- Das Gericht kann die Zustimmung zur Entlassung erteilen. -/
  | gerichtKann
  /-- Dieser Grund liegt nicht vor; die Gründe des § 12 Abs 2 bleiben. -/
  | nichtDieserGrund
  | offen
  deriving DecidableEq, Repr

/-- § 22 Abs 2: Zustimmungsgrund nur gegenüber der Vertragsbediensteten, wenn sich nachträglich herausstellt, dass die
    Aufnahme durch unwahre Angaben, ungültige Urkunden oder Verschweigen erschlichen wurde, die die Aufnahme
    ausgeschlossen hätten. Ermessen des Gerichts.
    @key 10008464/p22/abs2 -/
def erschleichung22 (t : Traeger) (s : Stellung) (nachtraeglich erschlichen haetteAusgeschlossen : Wertung) :
    Nach18 Erschleichung :=
  unter18 t (match s with
    | .vertragsbedienstete | .vertragslehrperson =>
      match Wertung.und (Wertung.und nachtraeglich erschlichen) haetteAusgeschlossen with
      | .ja => .gerichtKann
      | .nein => .nichtDieserGrund
      | .offen => .offen
    | .landesvertragslehrperson | .klassenlehrerin | .sqmOderEvaluation | .unbekannt => .offen
    | _ => .nichtDieserGrund)

/-- Ist die Stellung eine der in § 22a genannten (Beamtin oder Vertragsbedienstete)? Landeslehrerinnen sind
    Beamtinnen. Bei Richterinnen, Klassenlehrerinnen und Landesvertragslehrpersonen ist offen, ob sie gemeint sind. -/
def beamtinOderVb22a : Stellung → Wertung
  | .bundesbeamtin | .bundesbeamtinLehrerin | .landeslehrerin | .luFLandeslehrerin | .sonstigeBeamtin
  | .schulaufsichtBeamtin | .vertragsbedienstete | .vertragslehrperson => .ja
  | _ => .offen

/-- § 22a: Ruht der Anspruch nach § 14 Abs 2 für die Zeit eines Anspruchs nach § 13d GehG oder § 24b VBG? Gilt für
    Beamtinnen und Vertragsbedienstete, die nach § 3 Abs 3 nicht beschäftigt werden dürfen. Rechnet wie
    `BefristungEntgelt10.entgeltAnspruch` mit `BefristungEntgelt10.ruhtNach22a`.
    @key 10008464/p22a/t1 -/
def ruht22a (t : Traeger) (s : Stellung) (freistellung3Abs3 anspruch13dOder24b : Bool) : Nach18 Wertung :=
  unter18 t (BefristungEntgelt10.ruhtNach22a (beamtinOderVb22a s) freistellung3Abs3 anspruch13dOder24b)

theorem mschg_entlassung_oeffentlich :
    paragraph12Anwendbar .bund .disziplinarRechtskraeftig = .nach false ∧
    paragraph12Anwendbar .bund .erloeschenKraftGesetzes = .nach false ∧
    paragraph12Anwendbar .bund .entlassung = .nach true ∧
    erschleichung22 .bund .vertragsbedienstete .ja .ja .ja = .nach .gerichtKann ∧
    erschleichung22 .bund .vertragslehrperson .ja .ja .ja = .nach .gerichtKann ∧
    erschleichung22 .bund .vertragsbedienstete .ja .ja .nein = .nach .nichtDieserGrund ∧
    erschleichung22 .bund .vertragsbedienstete .nein .ja .ja = .nach .nichtDieserGrund ∧
    erschleichung22 .bund .vertragsbedienstete .ja .nein .ja = .nach .nichtDieserGrund ∧
    erschleichung22 .bund .vertragsbedienstete .ja .offen .ja = .nach .offen ∧
    erschleichung22 .bund .bundesbeamtin .ja .ja .ja = .nach .nichtDieserGrund ∧
    ruht22a .bund .vertragsbedienstete true true = .nach .ja ∧
    ruht22a .bund .vertragsbedienstete true false = .nach .nein ∧
    ruht22a .bund .vertragsbedienstete false true = .nach .nein ∧
    ruht22a .bund .richterin true true = .nach .offen ∧
    ruht22a .bund .landeslehrerin true true = .nach .ja ∧
    ruht22a .bund .luFLandeslehrerin true true = .nach .ja ∧
    ruht22a .bund .klassenlehrerin true true = .nach .offen ∧
    bGlBGAnspruchUnberuehrt .bund true = .nach (some true) ∧
    bGlBGAnspruchUnberuehrt .bund false = .nach none := by decide

end AustrianLawLean.MSchG.OeffentlicherDienst18
