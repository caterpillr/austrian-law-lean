import AustrianLawLean.IO.AbschoepfungObliegenheiten
import AustrianLawLean.IO.Aufrechnung
import AustrianLawLean.IO.PrivatinsolvenzEinkommen

/-!
# Gläubiger und Drittschuldner im Abschöpfungsverfahren (§§ 205, 206, 208 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 205 (`NOR40233191`), § 206 (`NOR40236989`), § 208 (`NOR40118528`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Aufrechnung im Insolvenzverfahren (§§ 19, 20) in `IO.Aufrechnung`, Freibetrag im Insolvenzverfahren (§ 189b) in `IO.PrivatinsolvenzEinkommen`, Exekutionssperre im Insolvenzverfahren (§ 10) in `IO.Absonderung`, Existenzminimum bei Unterhalt (§ 291b EO) in `EO.Unterhaltsexekution`.

* **§ 205:** Treuhänder, Insolvenzgläubiger und Schuldner können beim Insolvenzgericht beantragen, Bezüge „zusammenzurechnen“ und den Freibetrag „zu erhöhen“ oder „herabzusetzen“. Frühere Entscheidungen darüber „bleiben wirksam“.
* **§ 206 Abs 1:** Insolvenzgläubiger dürfen „während des Abschöpfungsverfahrens“ keine Exekution führen.
* **§ 206 Abs 2:** Verspricht jemand einem Insolvenzgläubiger „besondere Vorteile“, ist das „ungültig“. Was dafür gezahlt wurde, kann „binnen drei Jahren nach Beendigung oder Einstellung“ zurückgefordert werden.
* **§ 206 Abs 3:** Wer dem Schuldner etwas schuldet, etwa der Arbeitgeber, darf nur aufrechnen, soweit er es auch im Insolvenzverfahren dürfte.
* **§ 208:** Kommt es zu einem zweiten Insolvenzverfahren, gehört das Vermögen für den Treuhänder nicht zur neuen Masse. Eine Exekution darauf wird eingestellt, wenn der Schuldner zustimmt, dass die Sache „dem Treuhänder ausgefolgt wird“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 205 4/2, § 206 2/2, § 208 0/0; VwGH zur KO: § 206 3, sonst je 0; VfGH je 0. Dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 3 Ob 206/12h, 3 Ob 178/13t, 3 Ob 46/16k, 10 Ob 92/26s, LG Feldkirch 2 R 96/13b.

* **OGH RS0123277** (zur KO, 2008): Außer den drei Fällen des § 205 kann das Insolvenzgericht nichts zur Pfändbarkeit feststellen; »eine analoge Anwendung« »kommt nicht in Betracht«. Ebenso **LG Feldkirch 2 R 96/13b, RFE0100018** (2013) zum Pfandrecht an den Bezügen.
* **OGH RS0128694** (2013): Zusammengerechnet wird nur auf Antrag, »nicht von Amts wegen«. **LG für ZRS Graz 4 R 185/12y, RGZ0000083** (2013): In diesem Beschluss steht nicht, für wie viele Personen der Schuldner Unterhalt zahlt.
* **LG Feldkirch 2 R 93/05z, RFE0000137** (zur KO, 2005): Ein beschränkt pfändbarer Bezug darf nicht mit einem unpfändbaren zusammengerechnet werden.
* **OGH RS0120436** (zur KO, 2005; 3 Ob 46/16k): Die Sperre trifft nicht »Neugläubiger, Massegläubiger, Absonderungsberechtigte«, Gläubiger ausgeschlossener Ansprüche nach § 58 Z 2 und 3 und Gläubiger, die auf ihre Teilnahme verzichten.
* **OGH 3 Ob 206/12h, RS0128751** (2013): Wegen alter Unterhaltsschulden darf Exekution auf den Betrag geführt werden, um den das Existenzminimum bei Unterhalt niedriger ist.
* **OGH 3 Ob 178/13t** (2013): Die Sperre beachtet das Gericht von sich aus. Es zählt der Tag, an dem die erste Instanz entscheidet.
* **OGH 3 Ob 46/16k, RS0130819** (2016): Wer Exekution führen will, muss schon im Antrag darlegen und bescheinigen, warum die Sperre für ihn nicht gilt, wenn es nicht zweifelsfrei aus dem Titel hervorgeht. Ein Blankowechsel für einen alten Kredit bleibt eine alte Forderung, auch wenn er später ausgefüllt wird. Dass die Exekution eines neuen Gläubigers zu bewilligen und erst auf Antrag nach § 208 einzustellen ist, steht dort nebenbei.
* **OGH 10 Ob 92/26s** (2026): Die Insolvenzgläubiger bekommen in dieser Zeit in der Regel nur, was beim Treuhänder eingeht. Unterhaltsvorschüsse für die Zeit vor der Insolvenz werden daher höchstens im Umfang der erreichbaren Quote erhöht.

**Materialien** (Auslegungshilfe): ErläutRV 770 BlgNR XXVII. GP: Frühere Entscheidungen des Exekutionsgerichts und des Insolvenzgerichts über das Existenzminimum sollen ‚weiter gelten‘. ErläutRV 950 BlgNR XXVII. GP: Die Aufrechnung wurde auch für ‚sonstiges Vermögen‘ beschränkt, weil es für die Ungleichbehandlung mit den Bezügen keinen Grund gibt.

## Befunde

* **Alte Gläubiger sind gesperrt, neue kaum besser dran** (`io_abschoepfung_exekution`, `io_abschoepfung_exekution_einstellen`): Neue Gläubiger dürfen Exekution führen, aber was an den Treuhänder geht, können sie nicht behalten, wenn der Schuldner den Antrag stellt.
* **Kein Zeitlimit für die Ungültigkeit** (`io_abschoepfung_rueckforderung`): Die drei Jahre laufen erst ab dem Ende des Verfahrens. Wer mitten im Verfahren gezahlt hat, kann schon vorher zurückfordern.
* **Nur drei Dinge entscheidet das Insolvenzgericht** (`io_abschoepfung_freibetrag`): Im Insolvenzverfahren davor entscheidet es auch, welche Unterhaltspflichten zählen (§ 189b).

## Auslegung

* **Forderungen zwischen Eröffnung und Einleitung** sind keine Insolvenzforderungen (§ 51 Abs 1). Das Modell wendet die Sperre auf sie nicht an.
* **Drei Jahre:** Gerechnet wird wie bei der gleichlautenden Regel für den Sanierungsplan (§ 150a, `IO.SanierungsplanInhalt`): Endet die Frist an einem freien Tag, läuft sie bis zum nächsten Werktag, am Karfreitag ist das `offen`.
* **Vorteil von Dritten:** Auch das Versprechen eines Angehörigen ist ungültig („oder anderer Personen“).

## Zeitlicher Bereich

* § 205 Abs 1 Satz 2 (Entscheidungen bleiben wirksam) gilt für Insolvenzverfahren, die nach dem 30. Juni 2021 eröffnet wurden (§ 282 Abs 2, `NOR40233199`; davor `NOR40118525`).
* § 206 Abs 3 galt bei Anträgen auf Einleitung bis 16. Juli 2021 nur für Bezüge (§ 283 Abs 6, `NOR40237003`; `NOR40118526`). § 208 gilt seit 1. Juli 2010 unverändert.

## Nicht modelliert

* Die Hemmung der Antragsfristen nach § 2 1. COVID-19-JuBG (22. März bis 30. April 2020, `Grundlagen.HemmungFruehjahr2020`) rechnen die Fristen dieses Moduls nicht ein.

* Höhe des Freibetrags, Zustellung nach § 205 Abs 2, weitergehende Ersatzansprüche, Unterhaltsvorschuss.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 205, 206, 208 IO (Freibetrag, Exekutionssperre, verbotene Vorteile, Aufrechnung, neue Insolvenz im Abschöpfungsverfahren), OGH 3 Ob 206/12h, 3 Ob 178/13t, 3 Ob 46/16k, 10 Ob 92/26s | `io_abschoepfung_freibetrag`, `io_abschoepfung_alte_entscheidung`, `io_abschoepfung_exekution`, `io_abschoepfung_exekution_antrag`, `io_abschoepfung_exekution_einstellen`, `io_abschoepfung_vorteil`, `io_abschoepfung_rueckforderung`, `io_abschoepfung_aufrechnung`, `io_abschoepfung_neue_masse`

namespace AustrianLawLean.IO.AbschoepfungGlaeubiger

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.PrivatinsolvenzEinkommen (Gegenstand)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn)

/-! ## Freibetrag (§ 205) -/

/-- Wer eine Entscheidung über den Freibetrag will. -/
inductive Antragsteller where
  /-- Der Treuhänder. -/
  | treuhaender
  /-- Ein Insolvenzgläubiger. -/
  | insolvenzglaeubiger
  /-- Der Schuldner. -/
  | schuldner
  /-- Jemand anderer, etwa der Arbeitgeber oder ein neuer Gläubiger. -/
  | anderer
  /-- Niemand; das Gericht will es von sich aus tun. -/
  | niemand
  deriving DecidableEq, Repr

/-- § 205 Abs 1 mit RS0123277 und RS0128694: Kann das Insolvenzgericht darüber entscheiden? `voraussetzungen`: Die Voraussetzungen der §§ 292, 292a oder 292b EO liegen vor.
    * @key p205/abs1/satz1
    * @nicht-modelliert p205/abs2: Bekanntmachung und Zustellung. -/
def aendern (g : Gegenstand) (a : Antragsteller) (voraussetzungen : Wertung) : Ausgang := match g, a with
  | .unterhaltspflicht, _ | .pfaendbarkeit, _ | _, .anderer | _, .niemand => .ausgeschlossen
  | _, _ => befugnis voraussetzungen

/-- Zwei Teilzeitlöhne lässt etwa der Treuhänder zusammenrechnen. Der Arbeitgeber kann das nicht beantragen, und ob ein Bezug überhaupt pfändbar ist, entscheidet das Insolvenzgericht hier nicht. -/
theorem io_abschoepfung_freibetrag :
    ([Antragsteller.treuhaender, .insolvenzglaeubiger, .schuldner].all fun a => aendern .zusammenrechnen a .ja = .besteht && aendern .erhoehen a .ja = .besteht && aendern .herabsetzen a .nein = .ausgeschlossen) = true ∧ aendern .erhoehen .schuldner .offen = .offen ∧ aendern .zusammenrechnen .anderer .ja = .ausgeschlossen ∧ aendern .zusammenrechnen .niemand .ja = .ausgeschlossen ∧ aendern .pfaendbarkeit .treuhaender .ja = .ausgeschlossen ∧ aendern .unterhaltspflicht .schuldner .ja = .ausgeschlossen := by
  decide

/-- § 205 Abs 1 Satz 2 mit § 282 Abs 2: Gilt eine frühere Entscheidung über den Freibetrag weiter? `eroeffnung`: Eröffnung des Insolvenzverfahrens.
    * @key p205/abs1/satz2 -/
def bleibtWirksam (eroeffnung : Datum) : Ausgang := if Datum.lt ⟨2021, 6, 30⟩ eroeffnung then .besteht else .nichtGeregelt

/-- Wer schon im Insolvenzverfahren einen höheren Freibetrag hatte, behält ihn. -/
theorem io_abschoepfung_alte_entscheidung : bleibtWirksam ⟨2027, 1, 1⟩ = .besteht ∧ bleibtWirksam ⟨2021, 7, 1⟩ = .besteht ∧ bleibtWirksam ⟨2021, 6, 30⟩ = .nichtGeregelt := by
  decide

/-! ## Exekution (§ 206 Abs 1, § 208) -/

/-- Wer Exekution führen will. -/
inductive Glaeubiger where
  /-- Ein Insolvenzgläubiger, auch wenn er nicht angemeldet oder erst jetzt ein Urteil hat. `unterhalt`: Er fordert gesetzlichen Unterhalt. -/
  | insolvenz (unterhalt : Bool)
  /-- Seine Forderung ist erst nach der Eröffnung entstanden. -/
  | neu
  /-- Er hat eine Masseforderung. -/
  | masse
  /-- Er hat ein Pfandrecht oder eine andere Sicherheit an der Sache. -/
  | absonderung
  /-- Sein Anspruch ist nach § 58 Z 2 oder 3 vom Verfahren ausgeschlossen, etwa eine Geldstrafe. -/
  | ausgeschlossen
  /-- Er verzichtet darauf, am Verfahren teilzunehmen. -/
  | verzicht
  deriving DecidableEq, Repr

/-- Worauf er greifen will. -/
inductive Zugriff where
  /-- Was der Treuhänder bekommt: abgetretene Bezüge und Vermögen, das der Schuldner herausgeben muss. -/
  | fuerTreuhaender
  /-- Der Teil des Lohns, der nur wegen Unterhalts gepfändet werden kann (§ 291b EO). -/
  | unterhaltsteil
  /-- Anderes Vermögen des Schuldners. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 206 Abs 1 mit RS0120436 und RS0128751: Ist die Exekution zulässig, soweit es auf die Sperre ankommt?
    * @key p206/abs1 -/
def Glaeubiger.darf : Glaeubiger → Zugriff → Bool
  | .insolvenz unterhalt, z => unterhalt && z = .unterhaltsteil
  | _, _ => true

/-- Die alte Bank ist gesperrt, egal worauf sie greift. Ein Kind mit alten Unterhaltsforderungen kommt noch an den Unterhaltsteil des Lohns. -/
theorem io_abschoepfung_exekution :
    ([Zugriff.fuerTreuhaender, .unterhaltsteil, .sonstiges].all fun z => !(Glaeubiger.insolvenz false).darf z) = true ∧ (Glaeubiger.insolvenz true).darf .unterhaltsteil = true ∧ (Glaeubiger.insolvenz true).darf .sonstiges = false ∧ (Glaeubiger.insolvenz true).darf .fuerTreuhaender = false ∧ ([Glaeubiger.neu, .masse, .absonderung, .ausgeschlossen, .verzicht].all fun g => g.darf .sonstiges && g.darf .fuerTreuhaender) = true := by
  decide

/-- 3 Ob 46/16k: Bewilligt das Gericht den Exekutionsantrag? `ausDemTitel`: Aus dem Titel ergibt sich zweifelsfrei, dass die Sperre nicht gilt. `bescheinigt`: Der Gläubiger hat im Antrag dargelegt und bescheinigt, warum sie nicht gilt. -/
def bewilligen (g : Glaeubiger) (z : Zugriff) (ausDemTitel bescheinigt : Bool) : Ausgang :=
  if g.darf z && (ausDemTitel || bescheinigt) then .besteht else .ausgeschlossen

/-- Wer als neuer Gläubiger nichts dazu sagt, bekommt die Exekution nicht. Einem alten hilft auch ein neuer Titel nicht. -/
theorem io_abschoepfung_exekution_antrag : bewilligen .neu .sonstiges false true = .besteht ∧ bewilligen .neu .sonstiges true false = .besteht ∧ bewilligen .neu .sonstiges false false = .ausgeschlossen ∧ bewilligen (.insolvenz false) .sonstiges true true = .ausgeschlossen ∧ bewilligen .neu .fuerTreuhaender true false = .besteht := by
  decide

/-- § 208 Satz 2 und 3: Wird die bewilligte Exekution eingestellt? `antragSchuldner`: Der Schuldner beantragt es. `zustimmung`: Er stimmt zu, dass der Treuhänder die Sache bekommt.
    * @key p208/t1/satz3
    * @nicht-modelliert p208/t1/satz2: Das Vermögen ist der Exekution so weit entzogen, wie es der Schuldner dem Treuhänder herausgibt. -/
def einstellen (z : Zugriff) (antragSchuldner zustimmung : Bool) : Ausgang :=
  if z = .fuerTreuhaender && antragSchuldner && zustimmung then .besteht else .nichtGeregelt

/-- Pfändet ein neuer Gläubiger ein geerbtes Bild, kann der Schuldner die Einstellung erreichen, wenn das Bild an den Treuhänder geht. Sein Erspartes schützt § 208 nicht. -/
theorem io_abschoepfung_exekution_einstellen : einstellen .fuerTreuhaender true true = .besteht ∧ einstellen .fuerTreuhaender true false = .nichtGeregelt ∧ einstellen .fuerTreuhaender false true = .nichtGeregelt ∧ einstellen .sonstiges true true = .nichtGeregelt := by
  decide

/-! ## Besondere Vorteile (§ 206 Abs 2) -/

/-- Eine Vereinbarung mit einem Gläubiger neben dem Verfahren. Es ist egal, ob der Schuldner oder jemand anderer sie schließt. -/
structure Vereinbarung where
  /-- Der Partner ist Insolvenzgläubiger. -/
  mitInsolvenzglaeubiger : Bool
  /-- Er bekommt dadurch einen besonderen Vorteil gegenüber den anderen. -/
  vorteil : Wertung
  deriving DecidableEq, Repr

/-- § 206 Abs 2 Satz 1: Ist die Vereinbarung gültig, soweit es auf § 206 ankommt? Ein neuer Gläubiger ist nicht betroffen.
    * @key p206/abs2/satz1 -/
def Vereinbarung.gilt (v : Vereinbarung) : Ausgang := if v.mitInsolvenzglaeubiger then ausschlussWenn v.vorteil else .nichtGeregelt

/-- Die Mutter des Schuldners verspricht der Bank 2.000 Euro extra: ungültig. -/
theorem io_abschoepfung_vorteil : (⟨true, .ja⟩ : Vereinbarung).gilt = .ausgeschlossen ∧ (⟨true, .nein⟩ : Vereinbarung).gilt = .nichtGeregelt ∧ (⟨true, .offen⟩ : Vereinbarung).gilt = .offen ∧ (⟨false, .ja⟩ : Vereinbarung).gilt = .nichtGeregelt := by
  decide

/-- § 206 Abs 2 Satz 2: Kann an diesem Tag zurückgefordert werden, was für die ungültige Vereinbarung gezahlt wurde? `ende`: Tag, an dem das Abschöpfungsverfahren beendet oder eingestellt war. Ohne ungültige Vereinbarung sagt § 206 nichts dazu.
    * @key p206/abs2/satz2 -/
def Vereinbarung.rueckforderbar (v : Vereinbarung) (ende : Option Datum) (tag : Datum) : Ausgang :=
  match v.gilt, ende with
  | .ausgeschlossen, none => .besteht
  | .ausgeschlossen, some e => befugnis (inFrist (argKalender .offen) (e.plusJahre 3) tag)
  | a, _ => a

/-- Ende am 1. März 2032: Zurückgefordert werden kann bis 1. März 2035. Fällt der letzte Tag auf einen Samstag, wie der 1. März 2036, geht es noch am Montag. Fällt er auf den Karfreitag, wie der 23. März 2035, ist es danach nicht geklärt. Bei einem neuen Gläubiger sagt § 206 nichts dazu. -/
theorem io_abschoepfung_rueckforderung :
    let v : Vereinbarung := ⟨true, .ja⟩
    v.rueckforderbar none ⟨2028, 1, 1⟩ = .besteht ∧ v.rueckforderbar (some ⟨2032, 3, 1⟩) ⟨2035, 3, 1⟩ = .besteht ∧ v.rueckforderbar (some ⟨2032, 3, 1⟩) ⟨2035, 3, 2⟩ = .ausgeschlossen ∧ v.rueckforderbar (some ⟨2033, 3, 1⟩) ⟨2036, 3, 3⟩ = .besteht ∧ v.rueckforderbar (some ⟨2033, 3, 1⟩) ⟨2036, 3, 4⟩ = .ausgeschlossen ∧ v.rueckforderbar (some ⟨2032, 3, 23⟩) ⟨2035, 3, 24⟩ = .offen ∧ (⟨true, .nein⟩ : Vereinbarung).rueckforderbar none ⟨2028, 1, 1⟩ = .nichtGeregelt ∧ (⟨true, .offen⟩ : Vereinbarung).rueckforderbar none ⟨2028, 1, 1⟩ = .offen ∧ (⟨false, .ja⟩ : Vereinbarung).rueckforderbar none ⟨2028, 1, 1⟩ = .nichtGeregelt := by
  decide +kernel

/-! ## Aufrechnung und neue Insolvenz (§ 206 Abs 3, § 208) -/

/-- § 206 Abs 3 mit § 283 Abs 6: Darf jemand, der dem Schuldner etwas schuldet, mit einer eigenen Forderung aufrechnen? `antrag`: Antrag auf das Abschöpfungsverfahren. `bezuege`: Er schuldet abgetretene Bezüge, etwa Lohn. `bekanntmachung`: Bekanntmachung der Eröffnung des Insolvenzverfahrens.
    * @key p206/abs3 -/
def aufrechnen (antrag : Datum) (bezuege : Bool) (bekanntmachung : Datum) (f : Aufrechnung.Fall) : Ausgang :=
  if bezuege || Datum.lt ⟨2021, 7, 16⟩ antrag then befugnis (Aufrechnung.zulaessig bekanntmachung f) else .nichtGeregelt

/-- Der Arbeitgeber schuldet seit 2020 aus dem Dienstvertrag Lohn und gab 2025 ein Darlehen: Er darf aufrechnen wie im Insolvenzverfahren. Mit einer Forderung, die er erst nach der Eröffnung von jemandem gekauft hat, nicht. -/
theorem io_abschoepfung_aufrechnung :
    let f : Aufrechnung.Fall := ⟨⟨2020, 3, 2⟩, ⟨2025, 9, 1⟩, .nein, none, false, .nein⟩
    let spaet := { f with erworben := ⟨2027, 2, 1⟩ }
    aufrechnen ⟨2027, 1, 10⟩ true ⟨2026, 11, 12⟩ f = .besteht ∧ aufrechnen ⟨2027, 1, 10⟩ true ⟨2026, 11, 12⟩ spaet = .ausgeschlossen ∧ aufrechnen ⟨2027, 1, 10⟩ false ⟨2026, 11, 12⟩ spaet = .ausgeschlossen ∧ aufrechnen ⟨2021, 7, 17⟩ false ⟨2020, 11, 12⟩ spaet = .ausgeschlossen ∧ aufrechnen ⟨2021, 7, 16⟩ false ⟨2020, 11, 12⟩ spaet = .nichtGeregelt ∧ aufrechnen ⟨2021, 7, 16⟩ true ⟨2020, 11, 12⟩ spaet = .ausgeschlossen := by
  decide +kernel

/-- § 208 Satz 1: Fällt das Vermögen in die Masse eines zweiten Insolvenzverfahrens, das während des Abschöpfungsverfahrens eröffnet wird? Für alles andere gelten die allgemeinen Regeln.
    * @key p208/t1/satz1 -/
def inNeueMasse (z : Zugriff) : Ausgang := if z = .fuerTreuhaender then .ausgeschlossen else .nichtGeregelt

/-- Der pfändbare Lohn bleibt beim Treuhänder, auch wenn der Schuldner wieder insolvent wird. -/
theorem io_abschoepfung_neue_masse : inNeueMasse .fuerTreuhaender = .ausgeschlossen ∧ inNeueMasse .sonstiges = .nichtGeregelt := by
  decide

end AustrianLawLean.IO.AbschoepfungGlaeubiger
