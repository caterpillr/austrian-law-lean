import AustrianLawLean.MarkSchG.Schutz
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Marke: Schutzdauer, Erneuerung und Gebühren (§§ 19, 19a, 77d MSchG 1970; §§ 22, 24, 28 PAG)

Fassung: RIS, MSchG (Gesetzesnummer `10002180`): § 19 (`NOR40194825`), § 19a (`NOR40194829`), § 77d (`NOR40194875`).

Dazu aus dem Patentamtsgebührengesetz (PAG, Gesetzesnummer 20003819): § 22 (`NOR40252875`), § 24 (`NOR40194913`) und § 28
(`NOR40209614`).

Fassung: RIS, Gebührengesetz 1957 (Gesetzesnummer 10003882): § 14 (`NOR40282517`), nur Tarifpost 10 zitiert.

`Schutz.lean` rechnet die Schutzdauer in Monaten; hier steht sie nach Kalendertagen, und `schutzende_in_monaten` zeigt, dass beide
denselben Monat treffen. Beide beschreiben § 19 neuer Fassung; für vorher registrierte Marken gilt bis zur nächsten Fälligkeit § 77d
(`laufendesSchutzende`).

Zitate:
* **§ 19 MSchG:** „Das Markenrecht entsteht mit dem Tag der Eintragung in das Markenregister (Registrierung). Die Schutzdauer beträgt
  zehn Jahre ab dem Tag der Anmeldung. Sie kann durch rechtzeitige Zahlung einer Erneuerungsgebühr immer wieder um zehn Jahre
  verlängert werden. Die neue Schutzdauer ist ohne Rücksicht auf den Tag der Erneuerung vom Ende der unmittelbar vorangegangenen
  Schutzdauer an zu berechnen.“
* **§ 19a MSchG:** „Das Patentamt informiert den Markeninhaber spätestens sechs Monate im Voraus über das Ende der Schutzdauer. Dieses
  Informationsschreiben bedarf weder einer Unterschrift noch einer Beglaubigung der Behörde.“ „Die Information gemäß Abs. 1 oder ihr
  Unterbleiben ist für die Schutzdauer oder Erneuerung ohne Belang und begründet keine Ansprüche.“
* **§ 24 PAG:** „Die Erneuerungsgebühr beträgt 1. für eine Marke 700 Euro, 2. für eine Verbandsmarke 1 300 Euro, 3. für eine
  Gewährleistungsmarke 1 300 Euro.“ „Die Erneuerungsgebühr kann frühestens ein Jahr vor dem Ende der Schutzdauer und spätestens sechs
  Monate nach deren Ende eingezahlt werden. Bei jeder Zahlung nach dem Ende der Schutzdauer ist außer der Erneuerungsgebühr ein
  Zuschlag von 20 vH dieser Gebühr zu zahlen.“
* **§ 22 PAG:** Abs 1 (sinngemäß, der Text ist als Liste gesetzt): Anmeldegebühr 270 Euro für eine Marke, 450 Euro für eine Verbands-
  oder Gewährleistungsmarke, 75 Euro je Klasse ab der vierten.
  „Bei elektronischer
  Anmeldung reduziert sich die Anmeldegebühr (Abs. 1 Z 1) um 20 Euro.“ „Wenn die Anmeldung nicht zur Registrierung führt, ist folgender
  Betrag zurückzuzahlen: 1. für eine Marke 70 Euro, 2. für eine Verbands- oder Gewährleistungsmarke 100 Euro.“ „Wird die Anmeldung vor
  Zustellung einer nicht die Einzahlung von Gebühren betreffenden schriftlichen Aufforderung zur Mängelbehebung zurückgezogen, ist das
  Eineinhalbfache des unter Abs. 3 genannten Betrages zurückzuzahlen.“ „Die Teilungsgebühr beträgt 200 Euro.“
* **§ 28 Abs 1 Z 4 und 6 PAG (Auszug):** „den Antrag auf Änderung des Anmelders oder Rechtsinhabers, auf Eintragung oder Löschung einer
  Lizenz oder Lizenzübertragung, eines Pfandrechtes oder eines sonstigen, insbesondere dinglichen Rechtes 85 Euro,“ „den Antrag auf
  Eintragung einer Streitanmerkung 40 Euro,“
* **§ 77d MSchG:** „Auf vor dem Inkrafttreten des § 19 in der Fassung des BGBl. I Nr. 124/2017 registrierte Marken ist § 19 in der davor
  geltenden Fassung für die Berechnung der nächstfolgenden Fälligkeit der Erneuerungsgebühr vorbehaltlich des Abs. 2 weiter
  anzuwenden.“ „Die Höhe der gemäß Abs. 1 zu entrichtenden Erneuerungsgebühr reduziert sich um den im Folgenden angegebenen
  Prozentsatz, wenn die darauf folgende Zeitdauer bis zur nächsten Fälligkeit gemäß § 19 in der Fassung des BGBl. I Nr. 124/2017
  weniger als folgendes Ausmaß beträgt: 1. bei weniger als 9 Jahren reduziert sich die Erneuerungsgebühr um 10 vH,“ … „9. bei weniger
  als 1 Jahr reduziert sich die Erneuerungsgebühr um 90 vH.“

Ergänzend gelesen, § 19 in der Fassung vor dem 1. September 2018 (`NOR40059552`): „Das Markenrecht entsteht mit dem Tag der Eintragung
in das Markenregister (Registrierung). Die Schutzdauer endet zehn Jahre nach dem Ende des Monates, in dem die Marke registriert worden
ist. Sie kann durch rechtzeitige Zahlung einer Erneuerungsgebühr immer wieder um zehn Jahre verlängert werden. Die neue Schutzdauer ist
ohne Rücksicht auf den Tag der Erneuerung vom Ende der unmittelbar vorangegangenen Schutzdauer an zu berechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung und Beträge

§ 19 gilt seit dem 1. September 2018, § 19a seit dem 1. März 2018, § 24 PAG seit dem 1. September 2018, § 22 PAG seit dem 1. Juni
2023.

**Erhöhte Beträge.** Nach § 31 Abs 3 PAG kann der Präsident des Patentamts die festen Gebühren durch Verordnung im Patentblatt
anheben. Die Patentamtsgebühren-Valorisierungsverordnung 2014 (PBl. Nr. 4/2014, gelesen auf patentamt.at am 31. Dezember 2026) erhöht
ab 1. Juli 2014 unter anderem 40 auf 41, 85 auf 88, 150 auf 156 und 220 auf 229 Euro. § 28 Abs 1 PAG steht im RIS noch mit den alten
Beträgen; das Patentamt verlangt die erhöhten (dort: „PAG mit valorisierten Beträgen“, Stand 1. Juni 2023, und Gebührenseite). Die
§§ 22 und 24 sind 2017 neu festgesetzt und im Bestand unverändert. **Lesart:** Die erhöhten Beträge gelten weiter, auch nach der
Neufassung des § 28 mit den alten Zahlen; das Modul rechnet sie.

**Schriftengebühren** kommen nach § 14 Tarifpost 10 Gebührengesetz 1957 (`NOR40282517`) je Antrag dazu: Markenanmeldung 44 Euro,
Änderung von Name, Anmelder oder Inhaber, Lizenz, Pfandrecht oder sonstigem Recht und Wiedereinsetzung je 59 Euro, Streitanmerkung
22 Euro; für die Erneuerung (Zahlung, kein Antrag) und die Weiterbehandlung nennt die Tarifpost keine. Ein Ministerialentwurf (83/ME
XXVIII. GP) schlägt höhere Gebühren vor; ob und wann er Gesetz wird, ist hier offen.

## Annahmen

* Zahlungstag ist der Tag der Gutschrift auf dem Konto des Patentamts (§ 8 Abs 1 Patentamtsverordnung, PBl. 2018, Nr. 12, Fassung ab
  1. April 2026, gelesen auf patentamt.at); nach § 8 Abs 5 gibt es für Erneuerungsgebühren keine Nachholfrist.
* Die Schutzdauer endet mit Ablauf des Tages, der dem Anmeldetag nach Tag und Monat entspricht, fehlt er, mit dem Monatsletzten
  (§ 902 Abs 2 ABGB). Ob ein Ende an einem Samstag, Sonntag oder Feiertag verschoben wird, ist offen (`Fristfunktion`).
* Die erste Fälligkeit seit dem 1. September 2018 einer vorher registrierten Marke (§ 77d Abs 1) ist der erste Zehnjahrestag nach dem
  letzten Tag des Registrierungsmonats, der nicht vor dem 1. September 2018 liegt (`altesEnde`), auch bei Registrierungen, die schon
  mehrmals verlängert waren. So beschreibt es die Seite des Patentamts; den alten Wortlaut des § 19 nennt die Zitatliste. Danach läuft
  jede Schutzdauer bis zum nächsten Zehnjahrestag des Anmeldetags (§ 19 Abs 1).
* `laufendesSchutzende` setzt voraus, dass alle früheren Gebühren rechtzeitig bezahlt wurden, und antwortet nur für Stichtage ab dem
  1. September 2018. Das Ende im Markenregister geht vor: Dort nachsehen.
* **Lesart zum Zuschlag bei ermäßigter Gebühr:** § 24 Abs 2 PAG verlangt „außer der Erneuerungsgebühr ein Zuschlag von 20 vH dieser
  Gebühr“. Hier ist „diese Gebühr“ die nach § 77d Abs 2 ermäßigte; eine Quelle, die das ausdrücklich sagt, ist nicht gefunden.
* Fristenden zwischen dem 16. März und dem 31. Oktober 2020 ergeben nach dem Ende offen statt nein.

## Befunde

* **Alte Marken enden am Monatsende der Registrierung (`zuschlag_erst_nach_dem_ende`):** Eine 2017 angemeldete und registrierte
  Marke endet nicht zehn Jahre nach dem Anmeldetag, sondern am letzten Tag des Registrierungsmonats. Bis zum Ende kostet die
  Erneuerung die Gebühr ohne Zuschlag, danach sechs Monate lang mit 20 %, dann gar nicht mehr möglich.

## Nicht modelliert

* @nicht-modelliert 10002180/p19/abs2: Eintragung eines Hinweises über die Verlängerung, ohne eigene Folge
* @nicht-modelliert 10002180/p19a/abs1/satz2: Form des Informationsschreibens
* @nicht-modelliert 10002180/p19a/abs2: die Funktionen zu Schutzdauer und Erneuerung haben die Information nicht als Eingabe, genau das
  ordnet Abs 2 an
* @nicht-modelliert 20003819/p28/abs1/z1: Antrag auf mündliche Verhandlung in Verfahren vor der Rechts- und Nichtigkeitsabteilung, die
  dieses Paket nicht modelliert
* @nicht-modelliert 20003819/p28/abs3: Jahresgebühren nach Wiedereinsetzung; Marken haben keine Jahresgebühren
* @nicht-modelliert 20003819/p28/abs4: Nachzahlung nach rechtskräftiger Wiederaufnahme eines Verfahrens; Wiederaufnahme modelliert dieses
  Paket nicht

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 19a, 77d MSchG 1970, §§ 22, 24, 28 PAG | `schutzende_in_monaten`, `zuschlag_erst_nach_dem_ende`, `altes_ende_nicht_vor_der_neufassung`, `naechstes_neues_ende_liegt_danach`, `verlaengerung_schliesst_tagesgenau_an`, `ruecktritt_vor_maengelauftrag_bringt_mehr`

namespace AustrianLawLean.MarkSchG.Schutzdauer

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion Ende Fristkalender argKalender)

/-- Seit diesem Tag gelten § 19 (`NOR40194825`) und § 24 PAG (`NOR40194913`). -/
def neueSchutzdauerAb : Datum := ⟨2018, 9, 1⟩

/-- § 19 Abs 1 Satz 2 bis 4 in der seit 1. September 2018 geltenden Fassung: das Ende der Schutzdauer nach `n` Verlängerungen: zehn
    Jahre ab dem Anmeldetag, jede Verlängerung zehn weitere Jahre vom Ende der vorangegangenen Schutzdauer. Der Tag der Zahlung kommt
    nicht vor. Für vorher registrierte Marken gilt bis zur nächsten Fälligkeit § 77d (`laufendesSchutzende`).
    @key 10002180/p19/abs1/satz2
    @key 10002180/p19/abs1/satz3
    @key 10002180/p19/abs1/satz4 -/
def schutzendeDatum (anmeldetag : Datum) (n : Nat) : Datum := anmeldetag.plusJahre (10 * (n + 1))

/-- Monate seit dem Jahr 0 (Januar = 0). -/
def monatsIndex (d : Datum) : Nat := 12 * d.jahr + (d.monat - 1)

/-- Die Monatsrechnung in `Schutz.schutzende` trifft denselben Monat wie die Rechnung nach Tagen. -/
theorem schutzende_in_monaten (a : Datum) (n : Nat) (h1 : 1 ≤ a.monat) (h2 : a.monat ≤ 12) :
    monatsIndex (schutzendeDatum a n) = Schutz.schutzende (monatsIndex a) n := by
  unfold schutzendeDatum monatsIndex Schutz.schutzende Datum.plusJahre Datum.plusMonate
  dsimp only
  omega

/-- Jede Verlängerung schiebt das Jahr um genau zehn weiter und lässt Monat und Tag wie beim ersten Ende. -/
theorem verlaengerung_schliesst_tagesgenau_an (a : Datum) (n : Nat) (h1 : 1 ≤ a.monat) (h2 : a.monat ≤ 12) :
    (schutzendeDatum a (n + 1)).jahr = (schutzendeDatum a n).jahr + 10 ∧ (schutzendeDatum a (n + 1)).monat = a.monat := by
  unfold schutzendeDatum Datum.plusJahre Datum.plusMonate
  dsimp only
  omega

/-- § 19a Abs 1 Satz 1: spätester Tag, an dem das Patentamt über das Ende der Schutzdauer informiert (sechs Monate davor). Für Enden vor
    dem 1. März 2018 nicht gerechnet (`none`).
    @key 10002180/p19a/abs1/satz1 -/
def informationSpaetestens (ende : Datum) : Option Datum :=
  if Datum.lt ende ⟨2018, 3, 1⟩ then none
  else
    let m := monatsIndex ende - 6
    some ⟨m / 12, m % 12 + 1, min ende.tag (Datum.tageImMonat (m / 12) (m % 12 + 1))⟩

/-! ## Zahlung der Erneuerungsgebühr (§ 24 Abs 2 PAG) -/

/-- Was eine Zahlung an einem Tag bewirkt. -/
inductive Zahlung where
  /-- Früher als ein Jahr vor dem Ende: noch nicht möglich. -/
  | zuFrueh
  /-- Rechtzeitig ohne Zuschlag. -/
  | rechtzeitig
  /-- Rechtzeitig nur mit 20 % Zuschlag. -/
  | mitZuschlag
  /-- Rechtzeitig; ob der Zuschlag anfällt, ist offen (verschobenes Ende, Frühjahr 2020). -/
  | zuschlagOffen
  /-- Nach den sechs Monaten. -/
  | zuSpaet
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Der früheste Zahlungstag, ein Jahr vor dem Ende (fehlt der Tag, der Monatsletzte). -/
def fruehesteZahlung (ende : Datum) : Datum :=
  ⟨ende.jahr - 1, ende.monat, min ende.tag (Datum.tageImMonat (ende.jahr - 1) ende.monat)⟩

/-- Fällt der Tag in die Zeit der Fristenunterbrechungen 2020 samt Verlängerung bis Ende Oktober? -/
def fruehjahr2020 (d : Datum) : Bool := Datum.le ⟨2020, 3, 16⟩ d && Datum.le d ⟨2020, 10, 31⟩

/-- § 24 Abs 2 PAG: Zahlung mit Gutschrift am Tag `am` bei einem Ende der Schutzdauer am `ende`. Für Enden vor dem 1. September 2018 offen.
    @key 20003819/p24/abs2/satz1
    @key 20003819/p24/abs2/satz2 -/
def zahlung (f : Fristfunktion) (k : Fristkalender) (ende am : Datum) : Zahlung :=
  if Datum.lt ende neueSchutzdauerAb then .offen
  else
    let nach := ende.plusMonate 6
    let nachEnde := f.ende k nach.toTag
    if am.lt (fruehesteZahlung ende) then .zuFrueh
    else if am.le ende then .rechtzeitig
    else if nachEnde.rechtzeitig am.toTag = .ja then
      if (f.ende k ende.toTag).rechtzeitig am.toTag = .nein && !fruehjahr2020 ende then .mitZuschlag else .zuschlagOffen
    else if nachEnde.rechtzeitig am.toTag = .offen || fruehjahr2020 nach then .offen
    else .zuSpaet

/-- Die Art der Marke für die Gebühr. -/
inductive Markenart where
  | einzelmarke
  | verbandsOderGewaehrleistungsmarke
  deriving DecidableEq, Repr

/-- § 24 Abs 1 PAG in Cent.
    @key 20003819/p24/abs1 -/
def erneuerungsgebuehrCent : Markenart → Nat
  | .einzelmarke => 70000
  | .verbandsOderGewaehrleistungsmarke => 130000

/-- Die Erneuerungsgebühr samt Ermäßigung nach § 77d Abs 2 (in Prozent; 0 außer bei alten Marken) und Zuschlag nach § 24 Abs 2 PAG für
    diese Zahlung; `none`, wo die Zahlung nicht möglich, verspätet oder offen ist. Der Zuschlag rechnet von der ermäßigten Gebühr
    (Lesart, Kopf). -/
def faelligerBetragCent (a : Markenart) (ermaessigung : Nat) : Zahlung → Option Nat
  | .rechtzeitig => some (erneuerungsgebuehrCent a * (100 - ermaessigung) / 100)
  | .mitZuschlag => some (erneuerungsgebuehrCent a * (100 - ermaessigung) / 100 * 120 / 100)
  | .zuFrueh | .zuSpaet | .zuschlagOffen | .offen => none

/-! ## Vor dem 1. September 2018 registrierte Marken (§ 77d) -/

/-- Der letzte Tag des Monats. -/
def letzterTagMonat (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- § 77d Abs 1 mit § 19 alt (Kopf): die erste Fälligkeit ab dem 1. September 2018 einer vor diesem Tag registrierten Marke: der
    letzte Tag des Registrierungsmonats zehn Jahre oder ein Vielfaches davon später, der nicht vor dem 1. September 2018 liegt. Für
    spätere Registrierungen gilt § 77d nicht (`laufendesSchutzende` fragt dann den Anmeldetag).
    @key 10002180/p77d/abs1 -/
def altesEnde (registrierung : Datum) : Datum :=
  let zieljahr := if 9 ≤ registrierung.monat then 2018 else 2019
  let k := max 1 ((zieljahr + 9 - registrierung.jahr) / 10)
  letzterTagMonat ⟨registrierung.jahr + 10 * k, registrierung.monat, 1⟩

/-- Die erste alte Fälligkeit liegt nie vor dem 1. September 2018. -/
theorem altes_ende_nicht_vor_der_neufassung (r : Datum) (h1 : 1 ≤ r.monat) (h2 : r.monat ≤ 12) :
    Datum.lt (altesEnde r) neueSchutzdauerAb = false := by
  have key : ∀ j : Nat, 2018 ≤ j → (9 ≤ r.monat ∨ 2019 ≤ j) →
      Datum.lt ⟨j, r.monat, Datum.tageImMonat j r.monat⟩ neueSchutzdauerAb = false := by
    intro j hj hm
    have ht : 1 ≤ Datum.tageImMonat j r.monat := Datum.tageImMonat_pos j r.monat h1 h2
    unfold Datum.lt neueSchutzdauerAb
    simp only [Bool.or_eq_false_iff, decide_eq_false_iff_not, Bool.and_eq_false_imp, beq_iff_eq]
    refine ⟨by omega, fun hy => ?_⟩
    refine ⟨by omega, fun hmm => by omega⟩
  unfold altesEnde letzterTagMonat
  dsimp only
  apply key
  · split <;> omega
  · split <;> omega

/-- Die alte Fälligkeit ist immer der letzte Tag eines Monats. -/
theorem altes_ende_ist_monatsletzter (r : Datum) :
    (altesEnde r).tag = Datum.tageImMonat (altesEnde r).jahr (altesEnde r).monat := rfl

/-- Sie fällt in denselben Monat wie die Registrierung und liegt mindestens zehn Jahre nach ihr. -/
theorem altes_ende_im_registrierungsmonat (r : Datum) :
    (altesEnde r).monat = r.monat ∧ r.jahr + 10 ≤ (altesEnde r).jahr := by
  unfold altesEnde letzterTagMonat
  dsimp only
  exact ⟨rfl, by omega⟩

/-- Nach dem Anmeldetag gerechnet (§ 19 neu): die erste Fälligkeit, die nach der Fälligkeit `alt` liegt. -/
def naechstesNeuesEnde (anmeldetag alt : Datum) : Datum :=
  let n := (alt.jahr - anmeldetag.jahr) / 10
  if n ≠ 0 && Datum.lt alt (schutzendeDatum anmeldetag (n - 1)) then schutzendeDatum anmeldetag (n - 1)
  else schutzendeDatum anmeldetag n

theorem schutzendeDatum_jahr (a : Datum) (n : Nat) (h1 : 1 ≤ a.monat) (h2 : a.monat ≤ 12) :
    (schutzendeDatum a n).jahr = a.jahr + 10 * (n + 1) := by
  unfold schutzendeDatum Datum.plusJahre Datum.plusMonate
  dsimp only
  omega

/-- Die nächste neue Fälligkeit liegt immer nach der alten. -/
theorem naechstes_neues_ende_liegt_danach (a alt : Datum) (h1 : 1 ≤ a.monat) (h2 : a.monat ≤ 12) :
    Datum.lt alt (naechstesNeuesEnde a alt) = true := by
  unfold naechstesNeuesEnde
  dsimp only
  split
  · rename_i h
    simp only [Bool.and_eq_true] at h
    exact h.2
  · have hj := schutzendeDatum_jahr a ((alt.jahr - a.jahr) / 10) h1 h2
    unfold Datum.lt
    simp only [Bool.or_eq_true, decide_eq_true_eq]
    left
    omega

/-- Sie liegt höchstens zehn Kalenderjahre nach der alten, wenn der Anmeldetag nicht in einem späteren Jahr liegt. -/
theorem naechstes_neues_ende_hoechstens_zehn_jahre (a alt : Datum) (h1 : 1 ≤ a.monat) (h2 : a.monat ≤ 12)
    (h : a.jahr ≤ alt.jahr) : (naechstesNeuesEnde a alt).jahr ≤ alt.jahr + 10 := by
  unfold naechstesNeuesEnde
  dsimp only
  split
  · rename_i hn
    simp only [Bool.and_eq_true, ne_eq, decide_eq_true_eq] at hn
    rw [schutzendeDatum_jahr a _ h1 h2]
    omega
  · rw [schutzendeDatum_jahr a _ h1 h2]
    omega

/-- Nach dem Anmeldetag gerechnet (§ 19 neu): das erste Ende einer Schutzdauer, das nicht vor dem `stichtag` liegt. -/
def erstesEndeAb (anmeldetag stichtag : Datum) : Datum :=
  let n := (stichtag.jahr - anmeldetag.jahr) / 10
  if n ≠ 0 && Datum.le stichtag (schutzendeDatum anmeldetag (n - 1)) then schutzendeDatum anmeldetag (n - 1)
  else schutzendeDatum anmeldetag n

/-- Dieses Ende liegt nie vor dem Stichtag. -/
theorem erstes_ende_nicht_vor_dem_stichtag (a s : Datum) (h1 : 1 ≤ a.monat) (h2 : a.monat ≤ 12) :
    Datum.le s (erstesEndeAb a s) = true := by
  unfold erstesEndeAb
  dsimp only
  split
  · rename_i h
    simp only [Bool.and_eq_true] at h
    exact h.2
  · have hj := schutzendeDatum_jahr a ((s.jahr - a.jahr) / 10) h1 h2
    unfold Datum.le
    simp only [Bool.or_eq_true, decide_eq_true_eq]
    left
    omega

/-- § 19 Abs 1 mit § 77d Abs 1: das Ende der Schutzdauer, die am `stichtag` läuft, bei bisher rechtzeitigen Zahlungen. Vor dem
    1. September 2018 registrierte Marken enden zunächst an der alten Fälligkeit (`altesEnde`), danach am nächsten Zehnjahrestag des
    Anmeldetags; später registrierte zählen immer ab dem Anmeldetag. `none`: Stichtag vor dem 1. September 2018 (altes Recht nicht
    gerechnet) oder vor der Registrierung, oder Registrierung vor dem Anmeldetag.
    @key 10002180/p19/abs1/satz2 -/
def laufendesSchutzende (anmeldetag registriert stichtag : Datum) : Option Datum :=
  if Datum.lt stichtag neueSchutzdauerAb || Datum.lt stichtag registriert || Datum.lt registriert anmeldetag then none
  else if Datum.lt registriert neueSchutzdauerAb then
    let alt := altesEnde registriert
    if Datum.le stichtag alt then some alt else some (erstesEndeAb anmeldetag stichtag)
  else some (erstesEndeAb anmeldetag stichtag)

/-- Beispiele zur alten Fälligkeit und zur ersten neuen: Registrierungen 1930, 1975, 1987, Februar 1978 (29. Februar), Mai 1988,
    Juli und August 2008, September 2008 und August 2018. -/
example :
    altesEnde ⟨1930, 4, 15⟩ = ⟨2020, 4, 30⟩ ∧
    naechstesNeuesEnde ⟨1930, 1, 10⟩ ⟨2020, 4, 30⟩ = ⟨2030, 1, 10⟩ ∧
    altesEnde ⟨1975, 6, 3⟩ = ⟨2025, 6, 30⟩ ∧
    altesEnde ⟨1978, 2, 14⟩ = ⟨2028, 2, 29⟩ := by decide

example :
    altesEnde ⟨1987, 3, 10⟩ = ⟨2027, 3, 31⟩ ∧
    altesEnde ⟨1988, 5, 2⟩ = ⟨2028, 5, 31⟩ ∧
    altesEnde ⟨2008, 7, 31⟩ = ⟨2028, 7, 31⟩ ∧
    altesEnde ⟨2008, 8, 1⟩ = ⟨2028, 8, 31⟩ := by decide

example :
    altesEnde ⟨2008, 9, 1⟩ = ⟨2018, 9, 30⟩ ∧
    altesEnde ⟨2018, 8, 31⟩ = ⟨2028, 8, 31⟩ ∧
    altesEnde ⟨2009, 9, 1⟩ = ⟨2019, 9, 30⟩ ∧
    altesEnde ⟨2008, 2, 29⟩ = ⟨2028, 2, 29⟩ := by decide

/-- Beispiele zur laufenden Schutzdauer: eine Altmarke (angemeldet im Februar, registriert im Juli 2017) bis 31. Juli 2027, danach bis
    10. Februar 2037; eine neue (2019) ab dem Anmeldetag; die Grenzen der Stichtage und der 29. Februar. -/
example :
    laufendesSchutzende ⟨2017, 2, 10⟩ ⟨2017, 7, 20⟩ ⟨2027, 1, 4⟩ = some ⟨2027, 7, 31⟩ ∧
    laufendesSchutzende ⟨2017, 2, 10⟩ ⟨2017, 7, 20⟩ ⟨2027, 7, 31⟩ = some ⟨2027, 7, 31⟩ ∧
    laufendesSchutzende ⟨2017, 2, 10⟩ ⟨2017, 7, 20⟩ ⟨2027, 8, 1⟩ = some ⟨2037, 2, 10⟩ ∧
    laufendesSchutzende ⟨2017, 2, 10⟩ ⟨2017, 7, 20⟩ ⟨2037, 2, 10⟩ = some ⟨2037, 2, 10⟩ := by decide +kernel

example :
    laufendesSchutzende ⟨2017, 2, 10⟩ ⟨2017, 7, 20⟩ ⟨2037, 2, 11⟩ = some ⟨2047, 2, 10⟩ ∧
    laufendesSchutzende ⟨2019, 3, 5⟩ ⟨2019, 7, 1⟩ ⟨2027, 1, 4⟩ = some ⟨2029, 3, 5⟩ ∧
    laufendesSchutzende ⟨2019, 3, 5⟩ ⟨2019, 7, 1⟩ ⟨2029, 3, 5⟩ = some ⟨2029, 3, 5⟩ ∧
    laufendesSchutzende ⟨2019, 3, 5⟩ ⟨2019, 7, 1⟩ ⟨2029, 3, 6⟩ = some ⟨2039, 3, 5⟩ := by decide +kernel

example :
    laufendesSchutzende ⟨2018, 3, 1⟩ ⟨2018, 9, 1⟩ ⟨2018, 9, 1⟩ = some ⟨2028, 3, 1⟩ ∧
    laufendesSchutzende ⟨2018, 3, 1⟩ ⟨2018, 8, 31⟩ ⟨2018, 9, 1⟩ = some ⟨2028, 8, 31⟩ ∧
    laufendesSchutzende ⟨2017, 2, 10⟩ ⟨2017, 7, 20⟩ ⟨2018, 8, 31⟩ = none ∧
    laufendesSchutzende ⟨2019, 3, 5⟩ ⟨2019, 7, 1⟩ ⟨2019, 6, 30⟩ = none := by decide +kernel

example :
    laufendesSchutzende ⟨2019, 3, 5⟩ ⟨2019, 3, 4⟩ ⟨2027, 1, 4⟩ = none ∧
    laufendesSchutzende ⟨2019, 3, 5⟩ ⟨2019, 3, 5⟩ ⟨2027, 1, 4⟩ = some ⟨2029, 3, 5⟩ ∧
    erstesEndeAb ⟨2020, 2, 29⟩ ⟨2030, 2, 28⟩ = ⟨2030, 2, 28⟩ ∧
    erstesEndeAb ⟨2020, 2, 29⟩ ⟨2030, 3, 1⟩ = ⟨2040, 2, 29⟩ ∧
    naechstesNeuesEnde ⟨2017, 2, 10⟩ ⟨2027, 2, 10⟩ = ⟨2037, 2, 10⟩ := by decide

example :
    naechstesNeuesEnde ⟨2017, 2, 10⟩ ⟨2027, 2, 9⟩ = ⟨2027, 2, 10⟩ ∧
    naechstesNeuesEnde ⟨2030, 1, 1⟩ ⟨2020, 1, 1⟩ = ⟨2040, 1, 1⟩ := by decide

/-- § 77d Abs 2: die Ermäßigung der Erneuerungsgebühr in Prozent, wenn die Zeit von der alten Fälligkeit bis zur nächsten neuen kürzer
    als 9, 8, … 1 Jahr ist (je 10 Prozentpunkte, höchstens 90).
    @key 10002180/p77d/abs1
    @key 10002180/p77d/abs2/satz1
    @key 10002180/p77d/abs2/z1
    @key 10002180/p77d/abs2/z2
    @key 10002180/p77d/abs2/z3
    @key 10002180/p77d/abs2/z4
    @key 10002180/p77d/abs2/z5
    @key 10002180/p77d/abs2/z6
    @key 10002180/p77d/abs2/z7
    @key 10002180/p77d/abs2/z8
    @key 10002180/p77d/abs2/z9 -/
def ermaessigungProzent (alt neu : Datum) : Nat :=
  10 * ((List.range 9).filter (fun j => Datum.lt neu (alt.plusJahre (j + 1)))).length

/-- Die ermäßigte Gebühr in Cent (§ 77d Abs 2 mit § 24 Abs 1 PAG). -/
def uebergangsgebuehrCent (a : Markenart) (alt neu : Datum) : Nat :=
  erneuerungsgebuehrCent a * (100 - ermaessigungProzent alt neu) / 100

/-- Beispiel zur Umstellung: angemeldet am 4. März 2011, registriert am 20. Juli 2011: nächste Fälligkeit am 31. Juli 2021, danach
    am 4. März 2031; die Zeit dazwischen ist länger als neun Jahre und daher voll zu zahlen. Angemeldet im Jänner 2012 und im Jänner
    2013 registriert: nur 9 Jahre, 10 % weniger. -/
example :
    altesEnde ⟨2011, 7, 20⟩ = ⟨2021, 7, 31⟩ ∧ naechstesNeuesEnde ⟨2011, 3, 4⟩ (altesEnde ⟨2011, 7, 20⟩) = ⟨2031, 3, 4⟩ ∧
    ermaessigungProzent ⟨2021, 7, 31⟩ ⟨2031, 3, 4⟩ = 0 ∧ ermaessigungProzent ⟨2023, 1, 31⟩ ⟨2032, 1, 9⟩ = 10 ∧
    ermaessigungProzent ⟨2023, 1, 31⟩ ⟨2023, 7, 31⟩ = 90 ∧ ermaessigungProzent ⟨2023, 1, 31⟩ ⟨2032, 1, 31⟩ = 0 ∧
    ermaessigungProzent ⟨2023, 1, 31⟩ ⟨2032, 1, 30⟩ = 10 ∧
    uebergangsgebuehrCent .einzelmarke ⟨2023, 1, 31⟩ ⟨2023, 7, 31⟩ = 7000 ∧
    altesEnde ⟨2007, 5, 2⟩ = ⟨2027, 5, 31⟩ ∧ altesEnde ⟨1996, 9, 1⟩ = ⟨2026, 9, 30⟩ ∧
    altesEnde ⟨2008, 8, 10⟩ = ⟨2028, 8, 31⟩ ∧ altesEnde ⟨2008, 9, 10⟩ = ⟨2018, 9, 30⟩ := by decide +kernel

/-- Die Grenzen der Stufen: Die Zeit läuft von der alten Fälligkeit (Monatsletzter, nicht vom Zahlungstag, den die Funktion gar nicht
    bekommt) bis zur nächsten neuen. Genau neun Jahre: keine Ermäßigung; ein Tag weniger: 10 %. Genau ein Jahr: 80 %; ein Tag weniger:
    90 %. Von einem 29. Februar zählt ein Jahr bis zum 28. Februar. -/
example :
    ermaessigungProzent ⟨2027, 7, 31⟩ ⟨2036, 7, 31⟩ = 0 ∧ ermaessigungProzent ⟨2027, 7, 31⟩ ⟨2036, 7, 30⟩ = 10 ∧
    ermaessigungProzent ⟨2027, 7, 31⟩ ⟨2028, 7, 31⟩ = 80 ∧ ermaessigungProzent ⟨2027, 7, 31⟩ ⟨2028, 7, 30⟩ = 90 ∧
    ermaessigungProzent ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ = 80 ∧ ermaessigungProzent ⟨2028, 2, 29⟩ ⟨2029, 2, 27⟩ = 90 ∧
    ermaessigungProzent ⟨2028, 2, 29⟩ ⟨2037, 2, 28⟩ = 0 ∧ ermaessigungProzent ⟨2028, 2, 29⟩ ⟨2037, 2, 27⟩ = 10 := by decide

/-- Zwei Beispiele. Alte Marke (angemeldet am 10. Februar, registriert am 20. Juli 2017): das Ende ist der 31. Juli 2027, nicht der
    Zehnjahrestag der Anmeldung. Neue Marke (angemeldet am 5. März 2019): Ende am 5. März 2029. Bis zum Ende ohne Zuschlag, danach
    mit 20 %, nach sechs Monaten zu spät. -/
theorem zuschlag_erst_nach_dem_ende :
    let f : Fristfunktion := .handlung .keine
    let alt : Datum := ⟨2027, 7, 31⟩
    let neu : Datum := ⟨2029, 3, 5⟩
    laufendesSchutzende ⟨2017, 2, 10⟩ ⟨2017, 7, 20⟩ ⟨2027, 1, 4⟩ = some alt ∧
    laufendesSchutzende ⟨2019, 3, 5⟩ ⟨2019, 7, 1⟩ ⟨2027, 1, 4⟩ = some neu ∧
    zahlung f argKalender alt ⟨2026, 7, 30⟩ = .zuFrueh ∧ zahlung f argKalender alt ⟨2026, 7, 31⟩ = .rechtzeitig ∧
    zahlung f argKalender alt ⟨2027, 7, 31⟩ = .rechtzeitig ∧ zahlung f argKalender alt ⟨2027, 8, 1⟩ = .mitZuschlag ∧
    zahlung f argKalender alt ⟨2028, 1, 31⟩ = .mitZuschlag ∧ zahlung f argKalender alt ⟨2028, 2, 1⟩ = .zuSpaet ∧
    zahlung f argKalender neu ⟨2029, 3, 5⟩ = .rechtzeitig ∧ zahlung f argKalender neu ⟨2029, 3, 6⟩ = .mitZuschlag ∧
    faelligerBetragCent .einzelmarke 0 (zahlung f argKalender neu ⟨2029, 3, 5⟩) = some 70000 ∧
    faelligerBetragCent .einzelmarke 0 (zahlung f argKalender neu ⟨2029, 3, 6⟩) = some 84000 ∧
    faelligerBetragCent .verbandsOderGewaehrleistungsmarke 0 (zahlung f argKalender neu ⟨2029, 3, 6⟩) = some 156000 ∧
    faelligerBetragCent .einzelmarke 90 .rechtzeitig = some 7000 ∧ faelligerBetragCent .einzelmarke 90 .mitZuschlag = some 8400 := by
  decide

/-! ## Gebühren der Anmeldung und Eintragungen (§§ 22 und 28 PAG) -/

/-- § 22 Abs 1 und 2 PAG: Anmeldegebühr samt Klassengebühr in Cent. `klassen`: Zahl der Klassen. Schriftengebühren sind nicht enthalten.
    @key 20003819/p22/abs1
    @key 20003819/p22/abs2 -/
def anmeldegebuehrCent (a : Markenart) (elektronisch : Bool) (klassen : Nat) : Nat :=
  let grund := match a with
    | .einzelmarke => 27000
    | .verbandsOderGewaehrleistungsmarke => 45000
  grund - (if elektronisch then 2000 else 0) + 7500 * (klassen - 3)

/-- § 22 Abs 3 und 4 PAG: Rückzahlung in Cent, wenn die Anmeldung nicht zur Registrierung führt; bei Rücknahme vor einem
    Mängelbehebungsauftrag (der nicht nur Gebühren betrifft) das Eineinhalbfache.
    @key 20003819/p22/abs3
    @key 20003819/p22/abs4 -/
def rueckzahlungCent (a : Markenart) (zurueckgezogenVorMaengelauftrag : Bool) : Nat :=
  let grund := match a with
    | .einzelmarke => 7000
    | .verbandsOderGewaehrleistungsmarke => 10000
  if zurueckgezogenVorMaengelauftrag then grund * 3 / 2 else grund

/-- Die frühe Rücknahme bringt mehr zurück. -/
theorem ruecktritt_vor_maengelauftrag_bringt_mehr (a : Markenart) : rueckzahlungCent a false < rueckzahlungCent a true := by
  cases a <;> decide

/-- Was nach § 22 Abs 5 PAG bei unvollständiger Klassengebühr geschieht. -/
inductive Klassenfolge where
  /-- Alle Klassengebühren bezahlt. -/
  | vollstaendig
  /-- Der Anmelder wird aufgefordert zu zahlen oder einzuschränken. -/
  | aufforderung
  /-- Nur die bezahlten Klassen bleiben (Einschränkung). -/
  | eingeschraenkt
  /-- Die Anmeldung ist zur Gänze zurückzuweisen. -/
  | zurueckweisen
  deriving DecidableEq, Repr

/-- § 22 Abs 5 PAG: `aufgefordert`: amtliche Aufforderung ergangen; `nachgezahlt`: fehlende Gebühren entrichtet; `beschraenkt`: auf die
    bezahlten Klassen beschränkt.
    @key 20003819/p22/abs5 -/
def klassengebuehrFolge (vollBezahlt aufgefordert nachgezahlt beschraenkt : Bool) : Klassenfolge :=
  if vollBezahlt || nachgezahlt then .vollstaendig
  else if !aufgefordert then .aufforderung
  else if beschraenkt then .eingeschraenkt
  else .zurueckweisen

/-- § 22 Abs 6 PAG: Teilungsgebühr in Cent.
    @key 20003819/p22/abs6 -/
def teilungsgebuehrCent : Nat := 20000

/-- Antrag nach § 28 Abs 1 PAG, der eine Marke betrifft. -/
inductive Registerantrag where
  /-- Änderung des Namens oder der Firma (Z 3). -/
  | namensaenderung
  /-- Wechsel des Anmelders oder Inhabers, Lizenz, Pfandrecht oder sonstiges Recht (Z 4). -/
  | inhaberLizenzPfand
  /-- Inhaberwechsel bei Verbands- oder Gewährleistungsmarke. -/
  | verbandsInhaberwechsel
  /-- Streitanmerkung. -/
  | streitanmerkung
  /-- Weiterbehandlung. -/
  | weiterbehandlung
  /-- Wiedereinsetzung in den vorigen Stand. -/
  | wiedereinsetzung
  deriving DecidableEq, Repr

/-- § 28 Abs 1 PAG mit den durch die PAG-ValV 2014 erhöhten Beträgen (Kopf): Betrag in Cent je Schutzrecht.
    @key 20003819/p28/abs1/satz1
    @key 20003819/p28/abs1/z3
    @key 20003819/p28/abs1/z4
    @key 20003819/p28/abs1/z5 -/
def registerGebuehrJeRechtCent : Registerantrag → Nat
  | .namensaenderung => 4100
  | .inhaberLizenzPfand => 8800
  | .verbandsInhaberwechsel => 35500
  | .streitanmerkung => 4100
  | .weiterbehandlung => 15600
  | .wiedereinsetzung => 22900

/-- § 28 Abs 2 PAG: Gesamtbetrag in Cent für `schutzrechte` gleichartige Schutzrechte eines Antrags: je Schutzrecht, die Gebühr für die
    Namensänderung aber nur einmal.
    @key 20003819/p28/abs2/satz1
    @key 20003819/p28/abs2/satz2 -/
def registerGebuehrCent (a : Registerantrag) (schutzrechte : Nat) : Nat :=
  if a == .namensaenderung then (if schutzrechte == 0 then 0 else registerGebuehrJeRechtCent a)
  else schutzrechte * registerGebuehrJeRechtCent a

/-- § 14 Tarifpost 10 Abs 1 Z 7 und 8 Gebührengesetz 1957: die Schriftengebühr je Antrag in Cent; für die Weiterbehandlung nennt die
    Tarifpost keine. -/
def schriftengebuehrCent : Registerantrag → Nat
  | .namensaenderung | .inhaberLizenzPfand | .verbandsInhaberwechsel | .wiedereinsetzung => 5900
  | .streitanmerkung => 2200
  | .weiterbehandlung => 0

/-- § 14 Tarifpost 10 Abs 1 Z 2 Gebührengesetz 1957: Schriftengebühr je Markenanmeldung in Cent. -/
def schriftengebuehrAnmeldungCent : Nat := 4400

/-- Was ein Antrag nach § 28 PAG für `schutzrechte` Marken insgesamt kostet (Gebühr und eine Schriftengebühr für den Antrag); ohne Marke
    nichts. -/
def registerGesamtCent (a : Registerantrag) (schutzrechte : Nat) : Nat :=
  if schutzrechte == 0 then 0 else registerGebuehrCent a schutzrechte + schriftengebuehrCent a

/-- Beispiele zu den Gebühren: elektronisch mit drei Klassen 250 Euro, mit fünf 400; schriftlich 270; die Verbandsmarke 450;
    mit den 44 Euro Schriftengebühren sind es 294 Euro. Die Umschreibung einer Marke kostet 88 Euro und 59 Euro Schriftengebühr. -/
example :
    anmeldegebuehrCent .einzelmarke true 3 = 25000 ∧ anmeldegebuehrCent .einzelmarke true 1 = 25000 ∧
    anmeldegebuehrCent .einzelmarke true 4 = 32500 ∧ anmeldegebuehrCent .einzelmarke true 5 = 40000 ∧
    anmeldegebuehrCent .einzelmarke false 3 = 27000 ∧ anmeldegebuehrCent .einzelmarke true 3 + schriftengebuehrAnmeldungCent = 29400 ∧
    anmeldegebuehrCent .verbandsOderGewaehrleistungsmarke false 3 = 45000 ∧
    anmeldegebuehrCent .verbandsOderGewaehrleistungsmarke true 4 = 50500 ∧
    rueckzahlungCent .einzelmarke false = 7000 ∧ rueckzahlungCent .einzelmarke true = 10500 ∧
    rueckzahlungCent .verbandsOderGewaehrleistungsmarke false = 10000 ∧
    rueckzahlungCent .verbandsOderGewaehrleistungsmarke true = 15000 ∧
    klassengebuehrFolge true false false false = .vollstaendig ∧ klassengebuehrFolge false false false false = .aufforderung ∧
    klassengebuehrFolge false true true false = .vollstaendig ∧ klassengebuehrFolge false true false true = .eingeschraenkt ∧
    klassengebuehrFolge false true false false = .zurueckweisen ∧ teilungsgebuehrCent = 20000 ∧
    registerGebuehrCent .inhaberLizenzPfand 1 = 8800 ∧ registerGebuehrCent .inhaberLizenzPfand 3 = 26400 ∧
    registerGebuehrCent .namensaenderung 3 = 4100 ∧ registerGebuehrCent .namensaenderung 0 = 0 ∧
    registerGebuehrCent .verbandsInhaberwechsel 1 = 35500 ∧ registerGebuehrCent .streitanmerkung 2 = 8200 ∧
    registerGebuehrCent .weiterbehandlung 1 = 15600 ∧ registerGebuehrCent .wiedereinsetzung 1 = 22900 := by decide

/-- Gesamtbeträge samt Schriftengebühr, je Antrag einmal. -/
example :
    registerGesamtCent .inhaberLizenzPfand 1 = 14700 ∧ registerGesamtCent .inhaberLizenzPfand 2 = 23500 ∧
    registerGesamtCent .namensaenderung 1 = 10000 ∧ registerGesamtCent .namensaenderung 3 = 10000 ∧
    registerGesamtCent .streitanmerkung 1 = 6300 ∧ registerGesamtCent .verbandsInhaberwechsel 1 = 41400 ∧
    registerGesamtCent .weiterbehandlung 1 = 15600 ∧ registerGesamtCent .wiedereinsetzung 1 = 28800 ∧
    registerGesamtCent .inhaberLizenzPfand 0 = 0 ∧ registerGesamtCent .streitanmerkung 0 = 0 := by decide

/-- Informationsschreiben, Monatsende und Wochenende, Frühjahr 2020. -/
example :
    let f : Fristfunktion := .handlung .keine
    informationSpaetestens ⟨2026, 3, 4⟩ = some ⟨2025, 9, 4⟩ ∧ informationSpaetestens ⟨2026, 8, 31⟩ = some ⟨2026, 2, 28⟩ ∧
    informationSpaetestens ⟨2018, 2, 28⟩ = none ∧ informationSpaetestens ⟨2018, 3, 1⟩ = some ⟨2017, 9, 1⟩ ∧
    schutzendeDatum ⟨2020, 2, 29⟩ 0 = ⟨2030, 2, 28⟩ ∧
    zahlung f argKalender ⟨2018, 8, 31⟩ ⟨2018, 8, 31⟩ = .offen ∧ zahlung f argKalender ⟨2018, 9, 1⟩ ⟨2018, 9, 1⟩ = .rechtzeitig ∧
    zahlung f argKalender ⟨2020, 4, 6⟩ ⟨2020, 4, 7⟩ = .zuschlagOffen ∧
    zahlung f argKalender ⟨2020, 4, 6⟩ ⟨2020, 10, 7⟩ = .offen ∧
    faelligerBetragCent .einzelmarke 0 .zuschlagOffen = none ∧ faelligerBetragCent .einzelmarke 0 .zuSpaet = none := by decide

/-- Grenzen: Informationsschreiben im Schaltjahr, früheste Zahlung, Fristen 2020, Karfreitag offen und Übergangsrecht. -/
example :
    informationSpaetestens ⟨2020, 8, 31⟩ = some ⟨2020, 2, 29⟩ ∧
    informationSpaetestens ⟨2032, 8, 31⟩ = some ⟨2032, 2, 29⟩ ∧
    fruehesteZahlung ⟨2028, 2, 29⟩ = ⟨2027, 2, 28⟩ ∧
    fruehjahr2020 ⟨2019, 3, 16⟩ = false ∧
    fruehjahr2020 ⟨2020, 3, 15⟩ = false ∧
    fruehjahr2020 ⟨2020, 3, 16⟩ = true ∧
    fruehjahr2020 ⟨2020, 3, 17⟩ = true ∧
    fruehjahr2020 ⟨2020, 10, 31⟩ = true ∧
    fruehjahr2020 ⟨2020, 11, 1⟩ = false ∧
    fruehjahr2020 ⟨2021, 10, 31⟩ = false ∧
    zahlung (.handlung .art5) argKalender ⟨2025, 10, 3⟩ ⟨2026, 4, 7⟩ = .offen ∧
    altesEnde ⟨1998, 1, 10⟩ = ⟨2028, 1, 31⟩ ∧
    altesEnde ⟨1999, 1, 10⟩ = ⟨2019, 1, 31⟩ ∧
    naechstesNeuesEnde ⟨2011, 3, 4⟩ ⟨2031, 3, 4⟩ = ⟨2041, 3, 4⟩ ∧
    naechstesNeuesEnde ⟨2000, 1, 1⟩ ⟨2070, 6, 1⟩ = ⟨2080, 1, 1⟩ ∧
    naechstesNeuesEnde ⟨2000, 1, 1⟩ ⟨2085, 1, 1⟩ = ⟨2090, 1, 1⟩ ∧
    naechstesNeuesEnde ⟨2000, 1, 1⟩ ⟨2999, 1, 1⟩ = ⟨3000, 1, 1⟩ ∧
    uebergangsgebuehrCent .einzelmarke ⟨2023, 1, 31⟩ ⟨2032, 1, 31⟩ = 70000 := by decide

end AustrianLawLean.MarkSchG.Schutzdauer
