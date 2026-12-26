import AustrianLawLean.GmbHG.Gruendung

/-!
# Gesellschafterbeschlüsse, Abtretung, Gewinn (§§ 34, 35, 36, 39, 50, 76, 82 GmbHG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. GmbHG § 34 (`NOR12023033`), § 35
(`NOR12038609`), § 36 (`NOR40152069`), § 39 (`NOR12040500`), § 50 (`NOR12023049`), § 76
(`NOR40233217`), § 82 (`NOR12023081`).

Zitate:
* **§ 34 Abs 1 GmbHG:** „Die durch das Gesetz oder den Gesellschaftsvertrag den Gesellschaftern
  vorbehaltenen Beschlüsse werden in der Generalversammlung gefaßt, es sei denn, daß sämtliche
  Gesellschafter sich im einzelnen Falle schriftlich mit der zu treffenden Bestimmung oder doch mit
  der Abstimmung im schriftlichen Wege einverstanden erklären.“
* **§ 34 Abs 2 GmbHG:** „Bei der Abstimmung im schriftlichen Wege wird die nach dem Gesetze oder dem
  Gesellschaftsvertrage zu einer Beschlußfassung der Generalversammlung erforderliche Mehrheit nicht
  nach der Zahl der abgegebenen, sondern nach der Gesamtzahl der allen Gesellschaftern zustehenden
  Stimmen berechnet.“
* **§ 35 Abs 1 Z 1 GmbHG:** „die Prüfung und Feststellung des Jahresabschlusses, die Verteilung des
  Bilanzgewinns, falls letzterer im Gesellschaftsvertrag einer besonderen Beschlußfassung von Jahr zu
  Jahr vorbehalten ist, und die Entlastung der Geschäftsführer sowie des etwa bestehenden
  Aufsichtsrats; diese Beschlüsse sind in den ersten acht Monaten jedes Geschäftsjahrs für das
  abgelaufene Geschäftsjahr zu fassen;“
* **§ 36 Abs 2 GmbHG:** „Die Versammlung ist, soweit nicht eine Beschlussfassung außerhalb derselben
  zulässig ist, mindestens jährlich einmal und außer den im Gesetz oder im Gesellschaftsvertrag
  ausdrücklich bestimmten Fällen immer dann einzuberufen, wenn es das Interesse der Gesellschaft
  erfordert. Dies hat insbesondere ohne Verzug dann zu geschehen wenn sich ergibt, dass die Hälfte des
  Stammkapitals verloren gegangen ist oder die Eigenmittelquote (§ 23 URG) weniger als acht vom
  Hundert und die fiktive Schuldentilgungsdauer (§ 24 URG) mehr als 15 Jahre beträgt.“
* **§ 39 Abs 1 GmbHG:** „Die Beschlußfassung der Gesellschafter erfolgt, soweit das Gesetz oder der
  Gesellschaftsvertrag nichts anderes bestimmt, durch einfache Mehrheit der abgegebenen Stimmen.“
* **§ 39 Abs 2 GmbHG:** „Je zehn Euro einer übernommenen Stammeinlage gewähren eine Stimme, wobei
  Bruchteile unter zehn Euro nicht gezählt werden. Im Gesellschaftsvertrage können andere
  Bestimmungen getroffen werden; jedem Gesellschafter muß aber mindestens eine Stimme zustehen.“
* **§ 39 Abs 4 GmbHG:** „Wer durch die Beschlußfassung von einer Verpflichtung befreit, oder wem ein
  Vorteil zugewendet werden soll, hat hiebei weder im eigenen noch im fremden Namen das Stimmrecht.
  Das Gleiche gilt von der Beschlußfassung, welche die Vornahme eines Rechtsgeschäftes mit einem
  Gesellschafter oder die Einleitung oder Erledigung eines Rechtsstreites zwischen ihm und der
  Gesellschaft betrifft.“
* **§ 39 Abs 5 GmbHG:** „Wenn ein Gesellschafter selbst zum Geschäftsführer oder Aufsichtsrat oder
  Liquidator bestellt oder als solcher abberufen werden soll, so ist er bei der Beschlußfassung in
  der Ausübung seines Stimmrechtes nicht beschränkt.“
* **§ 50 Abs 1 GmbHG:** „Abänderungen des Gesellschaftsvertrages können nur mit einer Mehrheit von
  drei Vierteilen der abgegebenen Stimmen beschlossen werden. Die Abänderung kann im
  Gesellschaftsvertrage an weitere Erfordernisse geknüpft sein.“
* **§ 76 Abs 2 GmbHG:** „Zur Übertragung von Geschäftsanteilen mittels Rechtsgeschäftes unter Lebenden
  bedarf es eines Notariatsaktes. Der gleichen Form bedürfen Vereinbarungen über die Verpflichtung
  eines Gesellschafters zur künftigen Abtretung eines Geschäftsanteiles. Im Gesellschaftsvertrag kann
  die Übertragung von weiteren Voraussetzungen, insbesondere von der Zustimmung der Gesellschaft
  abhängig gemacht werden.“
* **§ 76 Abs 3 GmbHG:** „Die Übertragungsbefugnis schließt auch die Befugnis zur vertragsmäßigen
  Verpfändung in sich. Zu letzterer ist ein Notariatsakt nicht erforderlich.“
* **§ 82 Abs 1 GmbHG:** „Die Gesellschafter können ihre Stammeinlage nicht zurückfordern; sie haben,
  solange die Gesellschaft besteht, nur Anspruch auf den nach dem Jahresabschluß als Überschuß der
  Aktiven über die Passiven sich ergebenden Bilanzgewinn, soweit dieser nicht aus dem
  Gesellschaftsvertrag oder durch einen Beschluß der Gesellschafter von der Verteilung ausgeschlossen
  ist.“
* **§ 82 Abs 2 GmbHG:** „Die Verteilung des Bilanzgewinns erfolgt in Ermangelung besonderer
  Bestimmungen des Gesellschaftsvertrages nach Verhältnis der eingezahlten Stammeinlagen.“
* **§ 82 Abs 3 GmbHG:** „Zinsen von bestimmter Höhe dürfen für die Gesellschafter weder bedungen noch
  ausbezahlt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz), wörtlich: **RS0060256** (`ECLI:AT:OGH0002:1956:RS0060256`): »Ohne Notariatsform ist ein
derartiges Rechtsgeschäft nicht rechtswirksam, ja gar nicht vorhanden und es kann auch durch einen
derartigen Vorgang ein klagbarer Anspruch nicht erworben werden.« **RS0115336**
(`ECLI:AT:OGH0002:2001:RS0115336`): »Nach ständiger Rechtsprechung gilt das Formgebot des
Notariatsaktes gemäß § 76 Abs 2 GmbHG sowohl für das Verpflichtungsgeschäft als auch für das
Verfügungsgeschäft«. Beide gehen über den Wortlaut des § 76 Abs 2 hinaus (Rechtsfolge,
Verfügungsgeschäft) und sind im Modell als `Wirkung.keinGeschaeft` bzw. in `formgerecht` umgesetzt.

## Befunde

* **Schriftlich ist strenger (`schriftlich_strenger`):** Bei schriftlicher Abstimmung zählt die
  Mehrheit aller Stimmen, nicht der abgegebenen (§ 34 Abs 2). Was schriftlich durchgeht, hätte auch in
  der Generalversammlung eine einfache Mehrheit gehabt; umgekehrt nicht (`enthaltungen_schriftlich`).
* **Genau 25 % blockiert nicht, mehr als 25 % schon (`dreiviertel_sperrminoritaet`):** Wer über
  25 % der Stimmen hat, kann eine Dreiviertelmehrheit (§ 50 Abs 1) verhindern; wer genau 25 % hat,
  nicht. Die einfache Mehrheit (§ 39 Abs 1) verhindert, wer mindestens 50 % hat
  (`sperre_ist_nichtannahme`).
* **Abtretung nur mit Notariatsakt, Verpfändung ohne (`abtretung_braucht_notariatsakt`):**
  Auch die Verpflichtung zur künftigen Abtretung braucht den Notariatsakt; die Verpfändung nicht
  (§ 76 Abs 2 und 3).
* **Verteilung nach eingezahlten Einlagen (`verteilung_beispiel`).**

**Annahmen:** Stimmen in ganzen Zahlen; „drei Viertel der abgegebenen Stimmen“ heißt im Modell
mindestens drei Viertel (Lehre, nicht im Wortlaut); „einstimmig“ heißt: keine Gegenstimme.
Blockieren heißt: Selbst wenn alle übrigen Stimmen mit Ja abgegeben werden, kommt der Beschluss nicht
zustande.

## Nicht modelliert

* Einberufung, Ladungsfristen, Beschlussanfechtung (§§ 41, 42), Stimmbindungsverträge, Bevollmächtigte
  (§ 39 Abs 3), Treuhandanteile, Zustimmung der Gesellschaft zur Abtretung (Vinkulierung, § 76 Abs 2
  Satz 3), Anteilsbuch.
* Die weiteren Beschlussgegenstände des § 35, Kapitalerhöhung und -herabsetzung, Nachschüsse.
* Die Kapitalerhaltung im Übrigen (§§ 82 Abs 4, 83, Haftung der Gesellschafter): nur der
  Bilanzgewinn als Obergrenze der Ausschüttung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34, 35, 36, 39, 50, 76, 82 GmbHG, OGH RS0060256, RS0115336 | `schriftlich_strenger`, `sperre_ist_nichtannahme`, `dreiviertel_sperrminoritaet`, `abtretung_nur_mit_notariatsakt`

namespace AustrianLawLean.GmbHG.Gesellschafter

open Gruendung

/-- Erforderliche Mehrheit eines Gesellschafterbeschlusses. -/
inductive Mehrheit where
  /-- § 39 Abs 1: einfache Mehrheit der abgegebenen Stimmen. -/
  | einfach
  /-- § 50 Abs 1: drei Viertel der abgegebenen Stimmen. -/
  | dreiViertel
  /-- Einstimmigkeit (etwa § 50 Abs 3 und 4, oder nach Gesellschaftsvertrag). -/
  | einstimmig
  deriving DecidableEq, Repr

/-- Ist ein Beschluss mit `ja` und `nein` Stimmen (abgegebene Stimmen) angenommen? -/
def angenommen (m : Mehrheit) (ja nein : Nat) : Bool :=
  match m with
  | .einfach => decide (nein < ja)
  | .dreiViertel => decide (0 < ja) && decide (3 * (ja + nein) ≤ 4 * ja)
  | .einstimmig => decide (0 < ja) && decide (nein = 0)

/-- § 39 Abs 2 Satz 1: Je zehn Euro (1 000 Cent) einer Stammeinlage eine Stimme, Bruchteile unter
    zehn Euro zählen nicht. -/
def stimmen (stammeinlage : Nat) : Nat := stammeinlage / 1000

/-- § 34 Abs 2: Bei schriftlicher Abstimmung zählt die Mehrheit nach der Gesamtzahl aller Stimmen:
    einfache Mehrheit heißt dann mehr als die Hälfte aller Stimmen. -/
def schriftlichEinfach (gesamt ja : Nat) : Bool := decide (gesamt < 2 * ja)

/-- § 34 Abs 1: Schriftliche Abstimmung ist nur zulässig, wenn alle Gesellschafter einverstanden
    sind (bei der FlexKapG kann der Gesellschaftsvertrag das lockern, § 7 FlexKapGG). -/
def schriftlichZulaessig (alleEinverstanden : Bool) : Bool := alleEinverstanden

/-- § 35 Abs 1 Z 1: Der Jahresabschluss ist in den ersten acht Monaten des Geschäftsjahrs für das
    abgelaufene zu beschließen. `monate`: Monate seit Beginn des neuen Geschäftsjahrs. Ohne Datum und daher ohne die längere Frist der Pandemie (`UGB.JahresabschlussPandemie.versammlungRechtzeitig`). -/
def jahresabschlussFristOk (monate : Nat) : Bool := decide (monate ≤ 8)

/-- § 36 Abs 2: Die Versammlung ist ohne Verzug einzuberufen, wenn die Hälfte des Stammkapitals
    verloren ist (Eigenkapital höchstens die Hälfte des Stammkapitals) oder die Eigenmittelquote unter
    8 % und die fiktive Schuldentilgungsdauer über 15 Jahre liegt. Beträge in Cent. -/
def versammlungOhneVerzug (eigenkapital : Int) (stammkapital : Nat)
    (eigenmittelquoteProzent : Nat) (schuldentilgungsJahre : Nat) : Bool :=
  decide (2 * eigenkapital ≤ (stammkapital : Int)) ||
  (decide (eigenmittelquoteProzent < 8) && decide (15 < schuldentilgungsJahre))

/-- § 39 Abs 4 und 5: Stimmverbot bei Befreiung oder Vorteil und bei Rechtsgeschäften mit dem
    Gesellschafter; bei seiner Bestellung oder Abberufung als Geschäftsführer ist er nicht
    beschränkt. -/
def stimmverbot (befreitOderBegunstigt rechtsgeschaeftMitIhm bestellungOderAbberufungAlsOrgan : Bool) :
    Bool :=
  !bestellungOderAbberufungAlsOrgan && (befreitOderBegunstigt || rechtsgeschaeftMitIhm)

/-- Geschäfte nach § 76 GmbHG. -/
inductive Geschaeft where
  /-- Übertragung eines Geschäftsanteils unter Lebenden (§ 76 Abs 2 Satz 1). -/
  | abtretung
  /-- Verpflichtung zur künftigen Abtretung (§ 76 Abs 2 Satz 2). -/
  | abtretungsverpflichtung
  /-- Vertragsmäßige Verpfändung (§ 76 Abs 3). -/
  | verpfaendung
  deriving DecidableEq, Repr

/-- § 76 Abs 2 und 3: Welche Geschäfte brauchen einen Notariatsakt? -/
def brauchtNotariatsakt : Geschaeft → Bool
  | .abtretung => true
  | .abtretungsverpflichtung => true
  | .verpfaendung => false

/-- Form genügt, wenn das Geschäft keinen Notariatsakt braucht oder in Notariatsakt vorliegt.
    (Die Anwaltsurkunde gibt es nur bei der FlexKapG, § 12 FlexKapGG.) -/
def formgerecht (g : Geschaeft) (f : Form) : Bool :=
  !brauchtNotariatsakt g || decide (f = .notariatsakt)

/-- Wirkung eines Geschäfts nach der Form. -/
inductive Wirkung where
  /-- Wirksam (soweit nicht Vinkulierung oder anderes entgegensteht; nicht modelliert). -/
  | wirksam
  /-- OGH RS0060256: ohne Notariatsform „nicht rechtswirksam, ja gar nicht vorhanden“. -/
  | keinGeschaeft
  deriving DecidableEq, Repr

/-- Wirkung eines Geschäfts mit der gewählten Form. -/
def wirkung (g : Geschaeft) (f : Form) : Wirkung :=
  if formgerecht g f then .wirksam else .keinGeschaeft

/-- § 82 Abs 1 und 5: Höchstbetrag, der an die Gesellschafter ausgeschüttet werden darf: der
    Bilanzgewinn, vermindert um den von der Verteilung ausgeschlossenen Betrag und um die
    Schmälerung nach Abs 5; nie negativ. Beträge in Cent. -/
def ausschuettbar (bilanzgewinn ausgeschlossen schmaelerung : Int) : Int :=
  max 0 (bilanzgewinn - ausgeschlossen - schmaelerung)

/-- § 82 Abs 2: Anteil eines Gesellschafters am zu verteilenden Betrag nach Verhältnis der
    eingezahlten Stammeinlagen (abgerundet auf Cent). -/
def anteil (betrag eingezahlt summeEingezahlt : Nat) : Nat := betrag * eingezahlt / summeEingezahlt

/-! ## Sätze und Beispiele -/

/-- Befund (§ 34 Abs 2): Was schriftlich mit einfacher Mehrheit aller Stimmen beschlossen ist, wäre
    auch in der Generalversammlung bei gleichem Abstimmungsverhalten angenommen worden. -/
theorem schriftlich_strenger (gesamt ja nein : Nat) (h : ja + nein ≤ gesamt)
    (hs : schriftlichEinfach gesamt ja = true) : angenommen .einfach ja nein = true := by
  simp only [schriftlichEinfach, angenommen, decide_eq_true_eq] at *
  omega

/-- Gegenbeispiel zur Umkehrung: 40 von 100 Stimmen Ja, 10 Nein, 50 Enthaltungen. In der Versammlung
    angenommen, schriftlich nicht. -/
theorem enthaltungen_schriftlich :
    angenommen .einfach 40 10 = true ∧ schriftlichEinfach 100 40 = false := by decide

/-- Hilfssatz: Die Dreiviertelmehrheit ist strenger als die einfache Mehrheit. -/
theorem dreiviertel_impliziert_einfach (ja nein : Nat)
    (h : angenommen .dreiViertel ja nein = true) : angenommen .einfach ja nein = true := by
  simp only [angenommen, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Wer mit dem Anteil `a` (Hundertstelprozent der Stimmen, 10 000 = alle) einen Beschluss der
    Mehrheit `m` blockiert: Selbst wenn alle übrigen Stimmen mit Ja abgegeben werden, kommt er nicht
    zustande, wenn der Anteilsinhaber mit Nein stimmt. -/
def blockiert (m : Mehrheit) (a : Nat) : Bool := !angenommen m (10000 - a) a

/-- Befund (§ 50 Abs 1 mit § 39 Abs 1): Die Sperre in Formeln: Bei einfacher Mehrheit ab 50 %, bei
    Dreiviertelmehrheit ab mehr als 25 %, bei Einstimmigkeit ab dem kleinsten Anteil. -/
theorem sperre_ist_nichtannahme (a : Nat) (h : a ≤ 10000) :
    (blockiert .einfach a = true ↔ 5000 ≤ a) ∧
    (blockiert .dreiViertel a = true ↔ 2500 < a) ∧
    (blockiert .einstimmig a = true ↔ 0 < a) := by
  simp only [blockiert, angenommen, Bool.not_eq_true', Bool.and_eq_false_iff,
    decide_eq_false_iff_not]
  omega

/-- Befund: Genau 25 % blockiert die Dreiviertelmehrheit nicht, 25,01 % schon (Hundertstelprozent). -/
theorem dreiviertel_sperrminoritaet :
    blockiert .dreiViertel 2500 = false ∧ blockiert .dreiViertel 2501 = true ∧
    blockiert .einfach 4999 = false ∧ blockiert .einfach 5000 = true := by decide

/-- Befund (§ 76 Abs 2 und 3): Abtretung und Abtretungsverpflichtung brauchen den Notariatsakt, die
    Verpfändung nicht; ohne Notariatsakt ist die Abtretung „gar nicht vorhanden“ (OGH RS0060256). -/
theorem abtretung_braucht_notariatsakt :
    wirkung .abtretung .notariatsakt = .wirksam ∧
    wirkung .abtretung .schriftlich = .keinGeschaeft ∧
    wirkung .abtretung .muendlich = .keinGeschaeft ∧
    wirkung .abtretungsverpflichtung .schriftlich = .keinGeschaeft ∧
    wirkung .verpfaendung .schriftlich = .wirksam := by decide

/-- Hilfssatz: Nur der Notariatsakt macht eine Abtretung wirksam. -/
theorem abtretung_nur_mit_notariatsakt (f : Form) :
    wirkung .abtretung f = .wirksam ↔ f = .notariatsakt := by
  cases f <;> decide

/-- Zwei Gesellschafter mit je 5 000 Euro Einlage haben je 500 Stimmen; wer von der Beschlussfassung
    befreit würde, darf nicht mitstimmen, außer bei seiner Bestellung zum Geschäftsführer. -/
example :
    stimmen 500000 = 500 ∧ stimmen 5999 = 5 ∧
    stimmverbot true false false = true ∧ stimmverbot false false false = false ∧
    stimmverbot true false true = false := by decide

/-- § 82: Ausschüttung nie über dem Bilanzgewinn und nie negativ; Verteilung 70 : 30. -/
theorem verteilung_beispiel :
    ausschuettbar 1000000 0 0 = 1000000 ∧ ausschuettbar 1000000 300000 800000 = 0 ∧
    anteil 1000000 700 1000 = 700000 ∧ anteil 1000000 300 1000 = 300000 := by decide

/-- Hilfssatz: Die Ausschüttung übersteigt nie den (nichtnegativen) Bilanzgewinn. -/
theorem ausschuettbar_le (b a s : Int) (ha : 0 ≤ a) (hs : 0 ≤ s) :
    0 ≤ ausschuettbar b a s ∧ ausschuettbar b a s ≤ max 0 b := by
  unfold ausschuettbar
  omega

/-- Frist des Jahresabschlusses und Verlustanzeige: Beispiele für beide Ausgänge. -/
example :
    jahresabschlussFristOk 8 = true ∧ jahresabschlussFristOk 9 = false ∧
    versammlungOhneVerzug 400000 1000000 30 3 = true ∧
    versammlungOhneVerzug 900000 1000000 30 3 = false ∧
    versammlungOhneVerzug 900000 1000000 5 20 = true := by decide

end AustrianLawLean.GmbHG.Gesellschafter
