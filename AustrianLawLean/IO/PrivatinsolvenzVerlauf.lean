import AustrianLawLean.IO.Verfahrensaufhebung
import AustrianLawLean.IO.Verteilung
import AustrianLawLean.IO.Vertragserfuellung

/-!
# Langer Privatkonkurs: Gesamtvollstreckung, Prüfungen, Verteilung, Aufhebung (§§ 184a, 189a, 192a, 192b und § 183 Abs 4 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 184a (`NOR40233194`), § 189a (`NOR40233195`), § 192a (`NOR40233197`), § 192b (`NOR40233198`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 183 Abs 4 (`NOR40194007`), wichtiger Grund und Ausnahmen (§ 25a) in `IO.Vertragserfuellung`, unentbehrliche Wohnung (§ 5 Abs 4) in `IO.WirkungEroeffnung`, Insolvenzforderungen und Geldstrafen (§§ 51, 58) in `IO.Insolvenzforderungen`, Masseforderungen (§ 46) in `IO.Masseforderungen`, Verteilung (§ 128) in `IO.Verteilung`, Aufhebung (§§ 123a, 139) in `IO.Verfahrensaufhebung`.

* **§ 184a Abs 1:** Beantragt ein Gläubiger das Schuldenregulierungsverfahren, heißt es auch „Gesamtvollstreckung“. Sie ist zu beenden, „sobald der Schuldner die Annahme eines Sanierungsplans oder Zahlungsplans oder die Einleitung eines Abschöpfungsverfahrens beantragt“; das wirkt „mit Ablauf des Tages der öffentlichen Bekanntmachung“.
* **§ 184a Abs 2:** Bis dahin können Verträge über die unentbehrliche Wohnung und etwa Strom „nur aus wichtigem Grund“ aufgelöst werden, „solange der Schuldner die während des Verfahrens anfallenden Entgelte leistet“.
* **§ 184a Abs 3:** Vertragliche Forderungen, die „bei Beendigung der Gesamtvollstreckung“ bestehen, werden Insolvenzforderungen, außer Masseforderungen, Verträge für den „dringenden Lebensbedarf“ und Zinsen.
* **§ 189a:** Ohne Verwalter fragt das Gericht „alle sechs Monate“ beim Dachverband an, prüft „jährlich“ neues Vermögen, und der Schuldner ergänzt „jährlich“ sein Verzeichnis. „alle zwei Jahre“ sieht das Vollstreckungsorgan nach.
* **§ 192a:** Verteilt wird, „sobald eine Quote von zumindest 10% verteilt werden kann, jedenfalls aber nach drei Jahren“.
* **§ 192b:** Mangels Vermögens oder nach der Schlussverteilung wird erst aufgehoben, wenn der Schuldner „seit mehr als fünf Jahren“ keinen pfändbaren Bezug hatte und keiner zu erwarten ist. Davor sind alle „einzuvernehmen“.
* **§ 183 Abs 4:** Solange Verzeichnis, Zahlungsplan und Bescheinigungen vorliegen, wird nicht mangels Vermögens aufgehoben.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO: §§ 184a, 189a, 192a und 192b je 0; VwGH und VfGH je 0. Dazu Suche in den Entscheidungstexten. Im Volltext gelesen: 8 Ob 84/23w.

* **OGH 8 Ob 84/23w, RS0134596** (2023): § 183 Abs 4 schützt nicht mehr, »wenn kein offener Zahlungsplanantrag mehr vorliegt«, weil die Gläubiger den Plan nicht angenommen haben.

**Materialien** (Auslegungshilfe): ErläutRV 770 BlgNR XXVII. GP: Der ‚ewiger Konkurs‘ genannte Fall ohne Antrag des Schuldners soll weitergehen, solange pfändbares Einkommen kommt. Zum dringenden Lebensbedarf gehören zum Beispiel Wohnkosten. Zu § 192b darf auch ‚der Erwerb sonstigen Vermögens nicht zu erwarten sein‘. Verteilt werden soll seltener, weil oft ‚nur geringe Beträge‘ hereinkommen.

## Befunde

* **Wer selbst nichts beantragt, bleibt lange im Verfahren** (`io_privat_aufhebung`): Aufgehoben wird erst, wenn der letzte pfändbare Bezug mehr als fünf Jahre zurückliegt; die Zeit vor der Eröffnung zählt mit. Wer nie einen hatte, muss nicht so lange warten. Eine Entschuldung ist die Aufhebung nicht: § 192b sagt darüber nichts, dafür braucht es einen Antrag auf Zahlungsplan oder Abschöpfungsverfahren (§§ 193, 199).
* **Neue Vertragsschulden kommen mit in die Entschuldung** (`io_privat_neue_forderungen`), wenn sie bis zum Ende der Gesamtvollstreckung entstanden sind; Strafen und gesetzlicher Schadenersatz nicht.
* **Miete und Strom sind geschützt, solange laufend gezahlt wird** (`io_privat_vertragsschutz`).

## Auslegung

* **Beginn der drei Jahre** (§ 192a): Der Text sagt nicht, ab wann. Das Modell rechnet ab der Eröffnung und ab der letzten Verteilung; gehen die Antworten auseinander, ist es `offen`.
* **Fünf Jahre ohne Bezug** (§ 192b): Nach dem Wortlaut zählt auch die Zeit vor der Eröffnung.
* **Fristen des Gerichts** (§ 189a): Sie laufen ab der letzten Prüfung, beim ersten Mal ab der Eröffnung. Sie sagen, wann eine Prüfung fällig ist; ein freier Tag verschiebt sie nicht.
* **Tag der Beendigung** (§ 184a): Am Tag der Bekanntmachung läuft die Gesamtvollstreckung noch. Forderungen, die an diesem Tag entstehen, zählen mit.
* **Forderung aus der Zeit vor der Eröffnung:** Sie ist ohnehin Insolvenzforderung (§ 51), auch wenn sie den Lebensbedarf betrifft; Geldstrafen nie (§ 58 Z 2). Der Tag der Eröffnung gehört noch dazu, weil sie erst mit dem Tag nach der Bekanntmachung wirkt (§ 2 Abs 1); `eroeffnung` meint den Tag der Bekanntmachung.

## Spannungen

### Anderes Vermögen zu erwarten

* **Art:** Materialien
* **Wortlaut:** Aufgehoben wird, wenn der Schuldner keinen pfändbaren Bezug hatte „und ein solcher nicht zu erwarten ist“ (§ 192b). Von anderem Vermögen, etwa einer Erbschaft, ist nicht die Rede.
* **Rechtsprechung:** Keine Entscheidung gefunden. Nach ErläutRV 770 BlgNR XXVII. GP darf auch ‚der Erwerb sonstigen Vermögens nicht zu erwarten sein‘.
* **Modell:** `aufhebung` gibt dann `offen`.

## Zeitlicher Bereich

* §§ 184a, 189a, 192a und 192b gelten für Verfahren, die nach dem 30. Juni 2021 eröffnet wurden (§ 282 Abs 2, `NOR40233199`). Davor gab es keine Gesamtvollstreckung (`phase` gibt `keine`), keine festen Prüfungen (`faellig` gibt `false`) und keine Fünfjahresgrenze (`aufhebung`); für die Verteilung galt allein § 128 (`verteilen` gibt `offen`).

## Nicht modelliert

* Bezeichnung im Edikt, Inhalt der Prüfungen (Grundbuch, § 25b EO, § 48 EO), Inventar über neues Vermögen, Hinweis auf die Schuldenberatung, Aufforderung zur Anmeldung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 184a, 189a, 192a, 192b IO, § 183 Abs 4 IO (Gesamtvollstreckung, Schutz von Wohnung und Strom, neue Forderungen, regelmäßige Prüfungen, Verteilung ab 10 Prozent, Aufhebung nach fünf Jahren), OGH RS0134596 | `io_privat_gesamtvollstreckung`, `io_privat_vertragsschutz`, `io_privat_neue_forderungen`, `io_privat_pruefungen`, `io_privat_verteilung`, `io_privat_aufhebung`, `io_privat_aufhebung_zahlungsplan`

namespace AustrianLawLean.IO.PrivatinsolvenzVerlauf

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Verfahrensaufhebung (mangelsVermoegens nachSchlussverteilung)
open AustrianLawLean.IO.Vertragserfuellung (Grund Ausnahme)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn)

/-! ## Gesamtvollstreckung (§ 184a) -/

/-- Wie es um die Gesamtvollstreckung steht. -/
inductive Phase where
  /-- Es gibt keine. -/
  | keine
  /-- Sie läuft. -/
  | laeuft
  /-- Sie läuft noch, das Gericht muss sie aber beenden. -/
  | zuBeenden
  /-- Sie ist beendet. -/
  | beendet
  deriving DecidableEq, Repr

/-- Ein Schuldenregulierungsverfahren. -/
structure Verfahren where
  /-- Tag, an dem die Eröffnung bekannt gemacht wurde. -/
  eroeffnung : Datum
  /-- Ein Gläubiger hat es beantragt. -/
  glaeubigerantrag : Bool
  /-- Tag, an dem der Schuldner einen Sanierungsplan, einen Zahlungsplan oder das Abschöpfungsverfahren beantragt hat. -/
  schuldnerantrag : Option Datum
  /-- Tag, an dem die Beendigung der Gesamtvollstreckung bekannt gemacht wurde. -/
  bekanntgemacht : Option Datum
  deriving DecidableEq, Repr

/-- § 184a Abs 1: Wie steht es an diesem Tag? Anfechten kann die Beendigung niemand.
    * @key p184a/abs1/satz1
    * @key p184a/abs1/satz2
    * @key p184a/abs1/satz3 -/
def phase (v : Verfahren) (tag : Datum) : Phase :=
  if !v.glaeubigerantrag || Datum.lt v.eroeffnung ⟨2021, 7, 1⟩ then .keine
  else if v.bekanntgemacht.any (Datum.lt · tag) then .beendet
  else if v.schuldnerantrag.any (Datum.le · tag) then .zuBeenden
  else .laeuft

/-- Eröffnet auf Antrag der Bank am 1. März 2027, Zahlungsplan beantragt am 10. Mai, Beendigung bekannt gemacht am 14. Mai. -/
def beispiel : Verfahren := ⟨⟨2027, 3, 1⟩, true, some ⟨2027, 5, 10⟩, some ⟨2027, 5, 14⟩⟩

/-- Der eigene Antrag beendet sie nicht von selbst; erst nach dem Tag der Bekanntmachung ist sie vorbei. -/
theorem io_privat_gesamtvollstreckung :
    let p := phase beispiel
    p ⟨2027, 5, 9⟩ = .laeuft ∧ p ⟨2027, 5, 10⟩ = .zuBeenden ∧ p ⟨2027, 5, 14⟩ = .zuBeenden ∧ p ⟨2027, 5, 15⟩ = .beendet ∧ phase { beispiel with glaeubigerantrag := false } ⟨2027, 5, 9⟩ = .keine ∧ phase { beispiel with eroeffnung := ⟨2021, 6, 30⟩ } ⟨2021, 9, 1⟩ = .keine ∧ phase { beispiel with eroeffnung := ⟨2021, 7, 1⟩ } ⟨2021, 9, 1⟩ = .laeuft ∧ phase { beispiel with schuldnerantrag := none, bekanntgemacht := none } ⟨2030, 1, 1⟩ = .laeuft := by
  decide

/-- Was der Vertrag betrifft. -/
inductive Vertrag where
  /-- Miete oder Nutzung einer Wohnung. `unentbehrlich`: Der Schuldner und seine Familie im Haushalt brauchen sie. -/
  | wohnung (unentbehrlich : Wertung)
  /-- Vertrag, den man braucht, um eine solche Wohnung zu benützen, etwa Strom oder Gas. `notwendig`: Er ist dafür nötig, und die Wohnung ist unentbehrlich. -/
  | versorgung (notwendig : Wertung)
  /-- Etwas anderes, etwa ein Fitnessvertrag. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 184a Abs 2 mit § 25a: Ist es dem Vertragspartner verwehrt, den Vertrag an diesem Tag aufzulösen? `laufendGezahlt`: Der Schuldner zahlt, was während des Verfahrens anfällt. `nichtGeregelt` heißt nur, dass § 184a nicht entgegensteht.
    * @key p184a/abs2/satz1
    * @key p184a/abs2/satz2 -/
def aufloesen (v : Verfahren) (tag : Datum) (w : Vertrag) (laufendGezahlt : Wertung) (g : Grund) (a : Ausnahme) : Ausgang :=
  let betrifft := match w with | .wohnung u => u | .versorgung n => n | .anderer => .nein
  let laeuft := Wertung.ofBool (phase v tag = .laeuft || phase v tag = .zuBeenden)
  ausschlussWenn ((laeuft.und (betrifft.und laufendGezahlt)).und (g.wichtig.nicht.und a.gilt.nicht))

/-- Alte Stromschulden sind kein wichtiger Grund. Wer die laufende Rechnung nicht zahlt, verliert den Schutz; ebenso nach dem Ende der Gesamtvollstreckung. -/
theorem io_privat_vertragsschutz :
    let t : Datum := ⟨2027, 5, 1⟩
    let s := aufloesen beispiel
    s t (.versorgung .ja) .ja .verzugVorEroeffnung .keine = .ausgeschlossen ∧ s t (.wohnung .ja) .ja .keinWichtiger .keine = .ausgeschlossen ∧ s t (.wohnung .ja) .ja (.anderer .ja) .keine = .nichtGeregelt ∧ s t (.wohnung .ja) .ja .keinWichtiger (.schwereNachteile .ja) = .nichtGeregelt ∧ s t (.wohnung .ja) .nein .verzugVorEroeffnung .keine = .nichtGeregelt ∧ s t (.wohnung .nein) .ja .keinWichtiger .keine = .nichtGeregelt ∧ s t (.versorgung .offen) .ja .keinWichtiger .keine = .offen ∧ s t .anderer .ja .keinWichtiger .keine = .nichtGeregelt ∧
    s ⟨2027, 5, 14⟩ (.wohnung .ja) .ja .keinWichtiger .keine = .ausgeschlossen ∧ s ⟨2027, 5, 15⟩ (.wohnung .ja) .ja .keinWichtiger .keine = .nichtGeregelt := by
  decide

/-- Woher eine Forderung gegen den Schuldner kommt. -/
inductive Herkunft where
  /-- Sie ist eine Masseforderung. -/
  | masse
  /-- Aus einem Vertrag, in Geld bewertbar. `lebensbedarf`: Er deckt den dringenden Lebensbedarf, etwa das Wohnen. -/
  | vertrag (lebensbedarf : Wertung)
  /-- Zinsen aus einem Vertrag; die seit der Eröffnung sind keine Insolvenzforderung. -/
  | zinsen
  /-- Nicht aus einem Vertrag, etwa gesetzlicher Schadenersatz. -/
  | gesetz
  /-- Geldstrafe. -/
  | strafe
  deriving DecidableEq, Repr

/-- Was sie im Verfahren ist. -/
inductive Einordnung where
  /-- Insolvenzforderung: Zahlungsplan und Restschuldbefreiung erfassen sie. -/
  | insolvenzforderung
  /-- Masseforderung. -/
  | masseforderung
  /-- Keines von beiden: Der Schuldner muss sie neben dem Verfahren selbst zahlen, etwa neue Miete oder eine Geldstrafe. -/
  | neueSchuld
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 184a Abs 3 mit §§ 51 und 58: Was ist eine Forderung, die am Tag `entstanden` entstanden ist, aus Sicht des Tages `heute`?
    * @key p184a/abs3/satz1
    * @nicht-modelliert p184a/abs3/satz2: Aufforderung zur Anmeldung. -/
def einordnung (v : Verfahren) (entstanden heute : Datum) : Herkunft → Einordnung
  | .masse => .masseforderung
  | .strafe => .neueSchuld
  | .vertrag lebensbedarf =>
    if Datum.le entstanden v.eroeffnung then .insolvenzforderung
    else if phase v heute = .beendet && v.bekanntgemacht.any (Datum.le entstanden ·) then
      match lebensbedarf with | .ja => .neueSchuld | .nein => .insolvenzforderung | .offen => .offen
    else .neueSchuld
  | .zinsen | .gesetz => if Datum.le entstanden v.eroeffnung then .insolvenzforderung else .neueSchuld

/-- Ein Handyvertrag aus der Zeit der Gesamtvollstreckung kommt in den Zahlungsplan, die laufende Miete nicht. Mietschulden von früher sind Insolvenzforderungen. -/
theorem io_privat_neue_forderungen :
    let e := fun t h => einordnung beispiel t ⟨2027, 6, 1⟩ h
    e ⟨2027, 4, 1⟩ (.vertrag .nein) = .insolvenzforderung ∧ e ⟨2027, 5, 14⟩ (.vertrag .nein) = .insolvenzforderung ∧ e ⟨2027, 5, 15⟩ (.vertrag .nein) = .neueSchuld ∧ e ⟨2027, 4, 1⟩ (.vertrag .ja) = .neueSchuld ∧ e ⟨2027, 4, 1⟩ (.vertrag .offen) = .offen ∧ e ⟨2027, 4, 1⟩ .zinsen = .neueSchuld ∧ e ⟨2027, 4, 1⟩ .gesetz = .neueSchuld ∧ e ⟨2027, 4, 1⟩ .masse = .masseforderung ∧ e ⟨2027, 4, 1⟩ .strafe = .neueSchuld ∧
    e ⟨2027, 3, 1⟩ (.vertrag .ja) = .insolvenzforderung ∧ e ⟨2027, 3, 2⟩ (.vertrag .ja) = .neueSchuld ∧ e ⟨2027, 3, 1⟩ .gesetz = .insolvenzforderung ∧ e ⟨2027, 3, 2⟩ .gesetz = .neueSchuld ∧ e ⟨2027, 3, 1⟩ .zinsen = .insolvenzforderung ∧ e ⟨2027, 2, 1⟩ .strafe = .neueSchuld ∧
    einordnung beispiel ⟨2027, 4, 1⟩ ⟨2027, 5, 14⟩ (.vertrag .nein) = .neueSchuld ∧ einordnung { beispiel with glaeubigerantrag := false } ⟨2027, 4, 1⟩ ⟨2027, 6, 1⟩ (.vertrag .nein) = .neueSchuld := by
  decide

/-! ## Regelmäßige Prüfungen ohne Verwalter (§ 189a) -/

/-- Was regelmäßig geprüft wird. -/
inductive Pruefung where
  /-- Anfrage beim Dachverband der Sozialversicherungsträger nach einem Arbeitgeber (Z 1). -/
  | dachverband
  /-- Suche des Gerichts nach neuem Vermögen, etwa im Grundbuch (Z 2). -/
  | gericht
  /-- Der Schuldner ergänzt sein Verzeichnis (Z 3). -/
  | verzeichnis
  /-- Das Vollstreckungsorgan sieht am Wohnort nach (Z 4). -/
  | nachschau
  deriving DecidableEq, Repr

/-- Abstand in Monaten. -/
def Pruefung.monate : Pruefung → Nat
  | .dachverband => 6
  | .gericht | .verzeichnis => 12
  | .nachschau => 24

/-- § 189a: Ist diese Prüfung an diesem Tag fällig? `letzte`: Tag der letzten Prüfung, beim ersten Mal der Eröffnung. `hinweis`: Seither gab es einen Hinweis auf einen Arbeitgeber oder sonst jemanden, der dem Schuldner etwas zahlen muss.
    * @key p189a/t1
    * @key p189a/z1
    * @key p189a/z2
    * @key p189a/z3
    * @key p189a/z4
    * @nicht-modelliert p189a/z5: Inventar über neu erworbenes Vermögen. -/
def faellig (eroeffnung : Datum) (verwalterBestellt : Bool) (p : Pruefung) (letzte tag : Datum) (hinweis : Bool) : Bool :=
  !verwalterBestellt && Datum.le ⟨2021, 7, 1⟩ eroeffnung && (Datum.le (letzte.plusMonate p.monate) tag || (hinweis && p = .dachverband))

/-- Letzte Prüfung am 1. März 2027. Nur bei der Anfrage beim Dachverband führt ein Hinweis zu einer früheren Prüfung. -/
theorem io_privat_pruefungen :
    let f := fun p tag => faellig ⟨2026, 9, 1⟩ false p ⟨2027, 3, 1⟩ tag false
    f .dachverband ⟨2027, 8, 31⟩ = false ∧ f .dachverband ⟨2027, 9, 1⟩ = true ∧ f .gericht ⟨2028, 2, 29⟩ = false ∧ f .gericht ⟨2028, 3, 1⟩ = true ∧ f .verzeichnis ⟨2028, 2, 29⟩ = false ∧ f .verzeichnis ⟨2028, 3, 1⟩ = true ∧ f .nachschau ⟨2029, 2, 28⟩ = false ∧ f .nachschau ⟨2029, 3, 1⟩ = true ∧
    faellig ⟨2026, 9, 1⟩ false .dachverband ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ true = true ∧ faellig ⟨2026, 9, 1⟩ false .gericht ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ true = false ∧ faellig ⟨2026, 9, 1⟩ true .dachverband ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ false = false ∧ faellig ⟨2021, 6, 30⟩ false .dachverband ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ false = false ∧ faellig ⟨2021, 7, 1⟩ false .dachverband ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ false = true := by
  decide

/-! ## Verteilung (§ 192a) -/

/-- § 192a mit § 128: Muss an die Insolvenzgläubiger verteilt werden? `pruefung`: Tag der allgemeinen Prüfungstagsatzung. `letzte`: Tag der letzten Verteilung. `verteilbar`, `forderungen`: in Cent.
    * @key p192a/t1 -/
def verteilen (eroeffnung pruefung : Datum) (letzte : Option Datum) (tag : Datum) (verteilbar forderungen : Nat) : Ausgang :=
  let vorbei := fun d : Datum => Datum.lt (d.plusJahre 3) tag
  let genug : Wertung :=
    if verteilbar = 0 then .nein
    else if Datum.lt eroeffnung ⟨2021, 7, 1⟩ then .offen
    else if forderungen ≤ 10 * verteilbar then .ja
    else if !vorbei eroeffnung then .nein
    else if letzte.all vorbei then .ja else .offen
  Verteilung.verteilen pruefung tag genug

/-- 50.000 Euro Schulden: Verteilt wird ab 5.000 Euro, sonst nach drei Jahren. -/
theorem io_privat_verteilung :
    let v := verteilen ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩
    v none ⟨2028, 1, 1⟩ 500000 5000000 = .besteht ∧ v none ⟨2028, 1, 1⟩ 499999 5000000 = .nichtGeregelt ∧ v none ⟨2030, 3, 1⟩ 100000 5000000 = .nichtGeregelt ∧ v none ⟨2030, 3, 2⟩ 100000 5000000 = .besteht ∧ v (some ⟨2029, 1, 1⟩) ⟨2030, 3, 2⟩ 100000 5000000 = .offen ∧ v (some ⟨2029, 1, 1⟩) ⟨2032, 1, 1⟩ 100000 5000000 = .offen ∧ v (some ⟨2029, 1, 1⟩) ⟨2032, 1, 2⟩ 100000 5000000 = .besteht ∧ v none ⟨2030, 3, 2⟩ 0 5000000 = .nichtGeregelt ∧
    v none ⟨2027, 4, 30⟩ 500000 5000000 = .ausgeschlossen ∧ verteilen ⟨2021, 6, 30⟩ ⟨2021, 9, 1⟩ none ⟨2022, 1, 1⟩ 500000 5000000 = .offen ∧ verteilen ⟨2021, 7, 1⟩ ⟨2021, 9, 1⟩ none ⟨2022, 1, 1⟩ 500000 5000000 = .besteht := by
  decide

/-! ## Aufhebung (§ 192b, § 183 Abs 4) -/

/-- Weshalb das Verfahren enden soll. -/
inductive Anlass where
  /-- Es ist kein Vermögen für die Kosten da (§ 123a). `reicht`: Das Vermögen deckt die Kosten. `vorschuss`: Jemand erlegt einen Vorschuss. `nach183`: Die Voraussetzungen des § 183 Abs 1 liegen vor; dazu gehört ein offener Antrag auf Annahme eines Zahlungsplans. -/
  | keinVermoegen (reicht vorschuss nach183 : Wertung)
  /-- Alles ist verteilt (§ 139). -/
  | verteilt (vollzugNachgewiesen : Bool)
  deriving DecidableEq, Repr

/-- § 123a mit § 183 Abs 4, § 139: Wäre nach den allgemeinen Regeln aufzuheben? -/
def Anlass.traegt : Anlass → Ausgang
  | .keinVermoegen reicht vorschuss nach183 => mangelsVermoegens reicht (vorschuss.oder nach183)
  | .verteilt vollzug => nachSchlussverteilung vollzug

/-- Was über Einkommen und Vermögen des Schuldners bekannt ist. -/
structure Aussicht where
  /-- Letzter Tag, für den er einen pfändbaren Bezug hatte; `none`, wenn nie. -/
  letzterBezug : Option Datum
  /-- Ein pfändbarer Bezug ist zu erwarten. -/
  bezugErwartet : Wertung
  /-- Anderes Vermögen ist zu erwarten, etwa eine Erbschaft. -/
  vermoegenErwartet : Wertung
  deriving DecidableEq, Repr

/-- § 192b Satz 1: Steht fest, dass auf Dauer nichts zu holen ist? -/
def Aussicht.dauerhaftNichts (a : Aussicht) (tag : Datum) : Wertung :=
  (Wertung.ofBool (a.letzterBezug.all fun b => Datum.lt (b.plusJahre 5) tag)).und (a.bezugErwartet.nicht.und (if a.vermoegenErwartet = .nein then .ja else .offen))

/-- Was das Gericht tut. -/
inductive Schritt where
  /-- Es hebt das Verfahren auf. -/
  | aufheben
  /-- Zuerst sind der Schuldner und die Gläubiger zu hören. -/
  | anhoeren
  /-- Das Verfahren geht weiter. -/
  | weiter
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 192b: Hebt das Gericht das Schuldenregulierungsverfahren an diesem Tag auf? `gehoert`: Der Schuldner und die Insolvenzgläubiger wurden einvernommen.
    * @key p192b/t1/satz1
    * @key p192b/t1/satz2 -/
def aufhebung (eroeffnung tag : Datum) (an : Anlass) (a : Aussicht) (gehoert : Bool) : Schritt :=
  let neu := Datum.le ⟨2021, 7, 1⟩ eroeffnung
  match an.traegt, (if neu then a.dauerhaftNichts tag else .ja) with
  | .besteht, .ja => if neu && !gehoert then .anhoeren else .aufheben
  | .offen, .nein | .besteht, .nein | .nichtGeregelt, _ | .ausgeschlossen, _ => .weiter
  | _, _ => .offen

/-- Letzter pfändbarer Lohn am 31. März 2024, kein Vermögen: Aufgehoben wird frühestens am 1. April 2029. In Verfahren vor dem 1. Juli 2021 gilt die Grenze nicht. -/
theorem io_privat_aufhebung :
    let leer : Anlass := .keinVermoegen .nein .nein .nein
    let a : Aussicht := ⟨some ⟨2024, 3, 31⟩, .nein, .nein⟩
    let h := aufhebung ⟨2025, 3, 1⟩
    h ⟨2029, 3, 31⟩ leer a true = .weiter ∧ h ⟨2029, 4, 1⟩ leer a true = .aufheben ∧ h ⟨2029, 4, 1⟩ leer a false = .anhoeren ∧ h ⟨2029, 4, 1⟩ leer { a with bezugErwartet := .ja } true = .weiter ∧ h ⟨2029, 4, 1⟩ leer { a with bezugErwartet := .offen } true = .offen ∧ h ⟨2029, 4, 1⟩ leer { a with vermoegenErwartet := .ja } true = .offen ∧ h ⟨2026, 1, 1⟩ leer { a with letzterBezug := none } true = .aufheben ∧
    h ⟨2029, 3, 31⟩ (.verteilt true) a true = .weiter ∧ h ⟨2029, 4, 1⟩ (.verteilt true) a true = .aufheben ∧ h ⟨2029, 4, 1⟩ (.verteilt false) a true = .weiter ∧ h ⟨2029, 4, 1⟩ (.keinVermoegen .offen .nein .nein) a true = .offen ∧ h ⟨2029, 3, 31⟩ (.keinVermoegen .offen .nein .nein) a true = .weiter ∧ h ⟨2029, 4, 1⟩ (.keinVermoegen .nein .ja .nein) a true = .weiter ∧
    aufhebung ⟨2021, 6, 30⟩ ⟨2025, 1, 1⟩ leer a false = .aufheben ∧ aufhebung ⟨2021, 7, 1⟩ ⟨2025, 1, 1⟩ leer a false = .weiter := by
  decide

/-- § 183 Abs 4 mit RS0134596: Ein offener Antrag auf einen Zahlungsplan hält das Verfahren am Leben. Lehnen die Gläubiger ihn ab, fällt dieser Schutz weg. Nach der Schlussverteilung hilft er nicht.
    * @key p183/abs4 -/
theorem io_privat_aufhebung_zahlungsplan :
    let a : Aussicht := ⟨none, .nein, .nein⟩
    let h := fun an => aufhebung ⟨2025, 3, 1⟩ ⟨2027, 1, 1⟩ an a true
    h (.keinVermoegen .nein .nein .ja) = .weiter ∧ h (.keinVermoegen .nein .nein .nein) = .aufheben ∧ h (.keinVermoegen .nein .nein .offen) = .offen ∧ h (.verteilt true) = .aufheben := by
  decide

end AustrianLawLean.IO.PrivatinsolvenzVerlauf
