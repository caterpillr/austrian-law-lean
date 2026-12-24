import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Kinder- und Jugendhilfegesetz 2013: Hilfen für junge Erwachsene (§ 33) und Rückwirkung des Kostenersatzes (§ 36 Abs 1)

Fassung: RIS, geltende Fassung am 14. Dezember 2026 (LGBl. Nr. 51/2013, zuletzt geändert durch LGBl. Nr. 32/2026).
§ 33: LWI40004875 (ab 1. 1. 2014, im Abruf unverändert), § 36: LWI40004878 (ab 1. 1. 2014). Gesetzesnummer 20000259.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 33 WKJHG 2013 (Wortlaut): „Hilfen für junge Erwachsene § 33. (1) Jungen Erwachsenen können ambulante Hilfen und
Hilfen durch Betreuung bei bis zum dritten Grad Verwandten oder Verschwägerten, bei Pflegepersonen oder in
sozialpädagogischen Einrichtungen gewährt werden, wenn zum Zeitpunkt der Vollendung des 18. Lebensjahres bereits
Erziehungshilfen gewährt wurden und dies zur Erreichung der im Hilfeplan definierten Ziele dringend notwendig ist.
(2) Die Hilfe kann nur mit Zustimmung der jungen Erwachsenen und nur solange gewährt werden, als dies auf Grund der
individuellen Lebenssituation notwendig ist. Die Hilfen enden jedenfalls mit der Vollendung des 21. Lebensjahres.“

§ 36 Abs 1 Satz 1 und 2 WKJHG 2013 (Auszug): „Die Kosten der Vollen Erziehung und die Betreuung von jungen Erwachsenen
gemäß § 33 sind, soweit dadurch der Unterhalt tatsächlich geleistet wurde, von den Eltern des Kindes im Rahmen der
gesetzlichen Unterhaltspflicht zu ersetzen, soweit sie nach ihren Lebensverhältnissen dazu im Stande sind. Die
Geltendmachung von Kostenersatz kann für drei Jahre rückwirkend erfolgen. […]“

## Lesarten

* **Junger Erwachsener.** Das Gesetz bestimmt den Begriff nicht (Wortsuche im ganzen Gesetzestext, Fassung vom 14. 12. 2026); das
  Inhaltsverzeichnis nennt keinen allgemeinen Begriffsparagraphen (§ 38 betrifft nur Pflegekinder).
  Das Modell liest ihn als Spanne vom 18. Geburtstag bis vor dem 21. Geburtstag: die Untergrenze folgt aus dem
  Stichtag des § 33 Abs 1, die Obergrenze aus § 33 Abs 2 Satz 2. **Lesart.**
* **Zeitpunkt der Erziehungshilfe.** `erziehungshilfeBei18` ist die Bedingung in den Worten des § 33 Abs 1 („zum Zeitpunkt der
  Vollendung des 18. Lebensjahres bereits Erziehungshilfen gewährt wurden“). Ob eine schon davor beendete Hilfe genügt, entscheidet, wer
  die Eingabe setzt; das Modell entscheidet es nicht.
* **„wenn“ oder „nur wenn“.** Abs 1 sagt „können … gewährt werden, wenn …“, nicht „nur wenn“, und nennt zwei Bedingungen: Erziehungshilfen
  bei 18 und die dringende Notwendigkeit. Sind beide erfüllt, ist die Bedingung des Abs 1 erfüllt. Fehlt eine, hängt die Antwort an der
  Eingabe `nurWenn` (Voreinstellung `offen`): Mit `ja` ist sie „nein“, sonst „offen“, denn ein „wenn“ allein sagt für diesen Fall nichts
  (`wkjhg_ohne_erziehungshilfe`, `wkjhg_dringend_nicht_notwendig`). Die Eingabe gilt für beide Bedingungen gleich. **Analogie:**
  Zum gleich gebauten § 31 StKJHG nennt der VwGH (Ra 2024/11/0149, 22. 10. 2025, Rz 24) beide Bedingungen als Voraussetzung; zu
  Wien ist das nicht entschieden, die Eingabe bleibt. Für die Zustimmung und
  die fortdauernde Notwendigkeit trägt Abs 2 („nur …“) die notwendige Bedingung ausdrücklich.
* **Befugnis.** § 33 Abs 1 sagt „können … gewährt werden“: `hilfeMoeglich = ja` heißt, die Hilfe darf gewährt werden, nicht dass sie gewährt
  werden muss. Das ist eine Angabe zur Bedeutung von `ja`, kein bewiesener Befund.
* **Rückwirkung des Kostenersatzes.** „Die Geltendmachung von Kostenersatz kann für drei Jahre rückwirkend erfolgen“ sagt nicht, wie die drei
  Jahre gezählt werden. `rueckwirkendMoeglich` fragt für die Kosten eines Leistungstages und rechnet drei Lesarten: vom Leistungstag drei Jahre
  vorwärts, vom Tag der Geltendmachung drei Jahre zurück (die beiden unterscheiden sich am Schalttag, `rueckwirkend_schalttag`) und vorwärts
  mit Verschiebung eines Endes an einem freien Tag (Regel und Kalender sind Parameter). Stimmen sie nicht überein, ist das Ergebnis `offen`.
  Dass der Ersatz höchstens drei Jahre zurückreicht, ist ebenfalls eine **Lesart**.
* **Vereinbarung.** § 33 nennt keine schriftliche Vereinbarung. § 31 Abs 1 verlangt sie für Erziehungshilfen, mit denen die Eltern
  oder sonst mit Pflege und Erziehung betraute Personen einverstanden sind; ob das für Hilfen an junge Erwachsene gilt, sagt § 33
  nicht, und das Modul führt dazu keine Eingabe. Das Modell sagt dazu nichts (weder „verlangt“ noch „nicht verlangt“).
* **Feststehend vor offen.** Ein Alter außerhalb der Spanne und die fehlende Zustimmung sind Tatsachen. Stehen sie fest, ist die Antwort
  „nein“, auch wenn die Wertungen („dringend notwendig“, „solange notwendig“) offen sind.
* **Wertungen.** „Dringend notwendig“ (Abs 1) und „solange … notwendig“ (Abs 2) sind Wertungen des Trägers. Das Modell
  entscheidet sie nicht, sondern nimmt sie als Parameter (`Grundlagen.Wertung.Wertung`).

## Rechtsprechung

Abgefragt: `ris.py judikatur "Hilfen für junge Erwachsene Kinder- und Jugendhilfe" --gericht Vwgh --text` (0 Treffer) und
`ris.py judikatur "Kinder- und Jugendhilfegesetz § 33" --gericht Lvwg --text` (0 Treffer). Nachgeprüft am 20. 12. 2026:
`ris.py judikatur "WKJHG 2013 §33"` (Lvwg und Vwgh je 0 Treffer). Keine Rechtsprechung zu § 33 im Modell. Hinweis: Die Wortsuche
(18. 12. 2026) fand beim VwGH nur Ra 2024/11/0149 (22. 10. 2025, ECLI:AT:VWGH:2025:RA2024110149.L02) zu § 31 des steiermärkischen
Gesetzes (es betrifft weder Wien noch Kärnten und wird hier nicht angewandt, allenfalls Analogie) und bei den Landesverwaltungsgerichten
zwölf Treffer, laut Kurzinformation keiner zu § 33 oder zu Hilfen für junge Erwachsene.

## Befunde

* **Feststehend schlägt offen** (ausgewiesen, `wkjhg_keine_hilfe_ab_21`): Wer 21 ist, kann nach § 33 keine Hilfe mehr erhalten,
  egal wie die Wertungen ausfallen. Das ist keine Auslegungsfrage, sondern der Satz „Die Hilfen
  enden jedenfalls mit der Vollendung des 21. Lebensjahres“.
* **Grenzen beidseitig**: Die letzte Hilfe ist bei 20 vollendeten Lebensjahren möglich, bei 21 nicht mehr (`wkjhg_grenze_21`). Die Untergrenze 18
  (`wkjhg_grenze_18`) beruht auf der Lesart „junger Erwachsener“ oben.
* **Fortdauernde Notwendigkeit und Zustimmung** sind nach Abs 2 notwendig (`wkjhg_weiter_nein`, `wkjhg_ohne_zustimmung_nein`).
* **Fehlt eine Bedingung des Abs 1** (Erziehungshilfe bei 18, dringende Notwendigkeit), hängt die Antwort in den Beispielfällen, in denen
  alles Übrige bejaht ist, an der Lesart „wenn“ oder „nur wenn“ (`wkjhg_ohne_erziehungshilfe`, `wkjhg_dringend_nicht_notwendig`).
* **Drei Jahre rückwirkend** lässt sich am Schalttag und an freien Tagen verschieden zählen (`rueckwirkend_schalttag`, `rueckwirkend_grenze`).

## Nicht modelliert

* Die Wahl der Hilfeart (ambulant, Betreuung bei Verwandten oder Verschwägerten, Pflegepersonen, Einrichtungen) und die
  Frage, ob der Verwandtschaftsgrad erfüllt ist: als Tatsache nicht geführt.
* Die Lebensverhältnisse der Eltern (§ 36 Abs 1 „im Stande sind“, eine Wertung): nicht modelliert, Höhe des Kostenersatzes
  nicht berechnet.
* § 34 (Durchführung, Abs 1 bis 4: Träger, Maßnahme nach Persönlichkeit, Änderung und Aufhebung, Aufsuchen) ist gelesen und nicht modelliert;
  er nennt keine Vereinbarung. § 35 regelt nur die vorläufige Kostentragung durch das Land Wien.
* § 36 Abs 1 Satz 1 (Ersatzpflicht der Eltern, „im Stande sind“), Satz 3 („Von der Einhebung von Kostenersatz kann abgesehen werden, wenn der Aufwand
  dafür in keinem Verhältnis zum Nutzen steht“) und Abs 2 (Kostenersatz zwischen örtlich zuständigen Trägern): nicht modelliert.
* § 25 (Hilfeplanung) und § 31 (Vereinbarung): gelesen, nicht modelliert; ob § 31 für junge Erwachsene gilt, ist hier nicht entschieden.
* Die Hilfen für Kinder und Jugendliche (§§ 29 bis 32) und die Zuständigkeit (§ 4) sind nicht Gegenstand dieses Moduls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33, 36 WKJHG 2013 | `wkjhg_ohne_erziehungshilfe`, `wkjhg_hilfe_monoton`, `rueckwirkend_schalttag`

namespace AustrianLawLean.WKJHG.JungeErwachsene

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-- Tatsachen (Pflichtfelder, ohne Voreinstellung) und Wertungen für eine Hilfe nach § 33 WKJHG 2013. -/
structure Lage where
  /-- Vollendete Lebensjahre (ganze Jahre; die Grenzen „Vollendung“ des 18. und 21. Lebensjahres sind damit exakt). -/
  alter : Nat
  /-- § 33 Abs 1: Erziehungshilfen waren bei Vollendung des 18. Lebensjahres bereits gewährt (Tatsache). -/
  erziehungshilfeBei18 : Bool
  /-- § 33 Abs 2: Zustimmung der jungen Erwachsenen (Tatsache). -/
  zustimmung : Bool
  /-- § 33 Abs 1: „zur Erreichung der im Hilfeplan definierten Ziele dringend notwendig“ (Wertung). -/
  dringendNotwendig : Wertung.Wertung
  /-- § 33 Abs 2: „auf Grund der individuellen Lebenssituation notwendig ist“ (Wertung). -/
  weiterNotwendig : Wertung.Wertung
  /-- Lesart zu § 33 Abs 1: Sind die beiden Bedingungen (Erziehungshilfe bei 18, dringend notwendig) notwendig („nur wenn“)? Voreinstellung `offen`. -/
  nurWenn : Wertung.Wertung := .offen

/-- Lesart (siehe Dateikopf): junger Erwachsener ist, wer das 18. Lebensjahr vollendet und das 21. noch nicht vollendet hat. -/
def jungerErwachsener (alter : Nat) : Bool := 18 ≤ alter && alter < 21

/-- § 33 Abs 1 und 2: Hilfe für junge Erwachsene. Feststehende Ausschlüsse (Alter, fehlende Zustimmung) gehen vor den Wertungen:
dann „nein“. Abs 1 ist erfüllt, wenn beide Bedingungen vorliegen; fehlt eine, ist er nur dann sicher nicht erfüllt, wenn „wenn“ als „nur
wenn“ gelesen wird (`nurWenn`), sonst offen. Dazu die fortdauernde Notwendigkeit (Abs 2). Verknüpfung nach Kleene. -/
def hilfeMoeglich (l : Lage) : Wertung.Wertung :=
  if !jungerErwachsener l.alter || !l.zustimmung then
    Wertung.Wertung.nein
  else
    Wertung.Wertung.und
      (Wertung.Wertung.oder (Wertung.Wertung.und (Wertung.Wertung.ofBool l.erziehungshilfeBei18) l.dringendNotwendig)
        (Wertung.Wertung.und .offen (Wertung.Wertung.nicht l.nurWenn)))
      l.weiterNotwendig

/-- Der Tag drei Jahre vor `g` (Klemmregel wie `Datum.plusJahre`: der 29. Februar wird zum 28. Februar). -/
def dreiJahreZurueck (g : Datum) : Datum :=
  ⟨g.jahr - 3, g.monat, min g.tag (Datum.tageImMonat (g.jahr - 3) g.monat)⟩

/-- § 36 Abs 1 Satz 2, nur das Zeitfenster: Reicht die Rückwirkung am Tag `geltendmachung` noch bis zur Leistung vom Tag `leistung`?
Liegt die Geltendmachung vor der Leistung, ist die Eingabe für diese Frage nicht sinnvoll, und das Ergebnis ist `offen`
(`rueckwirkend_vor_leistung`); die übrigen Voraussetzungen des Kostenersatzes sind nicht geprüft.
Gerechnet werden drei Lesarten (vorwärts vom Leistungstag, rückwärts vom Tag der Geltendmachung, vorwärts mit Verschiebung nach der Regel
`r` im Kalender `k`). `ja`: nach beiden unverschobenen Rechnungen; `nein`: nach keiner der drei; sonst `offen`. Das `nein` beruht auf der **Lesart**, dass „für drei
Jahre rückwirkend“ höchstens drei Jahre heißt (`rueckwirkend_grenze`). -/
def rueckwirkendMoeglich (k : Fristende.Fristkalender) (r : Fristende.Regel) (leistung geltendmachung : Datum) : Wertung.Wertung :=
  let vor := Datum.le geltendmachung (Datum.plusJahre leistung 3)
  let zurueck := Datum.le (dreiJahreZurueck geltendmachung) leistung
  let verschoben := decide (Datum.toTag geltendmachung ≤ (r.ende k (Datum.toTag (Datum.plusJahre leistung 3))).spaet)
  if Datum.lt geltendmachung leistung then .offen
  else if vor && zurueck then .ja else if vor || zurueck || verschoben then .offen else .nein

/-- Ausgewiesen (feststehend schlägt offen): Ab Vollendung des 21. Lebensjahres ist die Hilfe „nein“, egal wie die Wertungen ausfallen
(§ 33 Abs 2 Satz 2: „enden jedenfalls mit der Vollendung des 21. Lebensjahres“). -/
theorem wkjhg_keine_hilfe_ab_21 (l : Lage) (h : 21 ≤ l.alter) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  have h' : ¬ (l.alter < 21) := by omega
  simp [hilfeMoeglich, jungerErwachsener, h']

/-- Vor Vollendung des 18. Lebensjahres gibt es keine Hilfe für junge Erwachsene (Lesart `jungerErwachsener`). -/
theorem wkjhg_keine_hilfe_unter_18 (l : Lage) (h : l.alter < 18) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  have h' : ¬ (18 ≤ l.alter) := by omega
  simp [hilfeMoeglich, jungerErwachsener, h']

/-- Feststehend schlägt offen: ohne Zustimmung der jungen Erwachsenen (§ 33 Abs 2 Satz 1) ist die Antwort „nein“. -/
theorem wkjhg_ohne_zustimmung_nein (l : Lage) (h : l.zustimmung = false) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  simp [hilfeMoeglich, h]

/-- § 33 Abs 1 unter der Lesart „nur wenn“: Ist die Hilfe nicht dringend notwendig, ist die Antwort „nein“. -/
theorem wkjhg_dringend_nein (l : Lage) (h : l.dringendNotwendig = Wertung.Wertung.nein) (hw : l.nurWenn = Wertung.Wertung.ja) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  unfold hilfeMoeglich
  split
  · rfl
  · rw [h, hw]
    cases l.erziehungshilfeBei18 <;> cases l.weiterNotwendig <;> rfl

/-- Dieselbe Lesartfrage für die zweite Bedingung des Abs 1: nicht dringend notwendig ergibt unter „nur wenn“ „nein“, sonst „offen“. -/
theorem wkjhg_dringend_nicht_notwendig (w : Wertung.Wertung) :
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := .nein, weiterNotwendig := .ja, nurWenn := w }
      = Wertung.Wertung.und .offen (Wertung.Wertung.nicht w) := by
  cases w <;> decide

/-- § 33 Abs 2 Satz 1: Ist die Hilfe nach der Lebenssituation nicht mehr notwendig, ist die Antwort „nein“. -/
theorem wkjhg_weiter_nein (l : Lage) (h : l.weiterNotwendig = Wertung.Wertung.nein) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  unfold hilfeMoeglich
  split
  · rfl
  · rw [h]
    cases l.erziehungshilfeBei18 <;> cases l.nurWenn <;> cases l.dringendNotwendig <;> rfl

/-- Die Lesarten zu „wenn“ für die erste Bedingung: ohne Erziehungshilfe unter „nur wenn“ „nein“, sonst „offen“; mit beiden
Bedingungen ist es in jeder Lesart „ja“. -/
theorem wkjhg_ohne_erziehungshilfe (w : Wertung.Wertung) :
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := false, zustimmung := true,
                    dringendNotwendig := .ja, weiterNotwendig := .ja, nurWenn := w }
      = Wertung.Wertung.und .offen (Wertung.Wertung.nicht w) ∧
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := .ja, weiterNotwendig := .ja, nurWenn := w } = Wertung.Wertung.ja := by
  cases w <;> decide

/-- Grenze oben: Der letzte Wert mit Hilfe sind 20 vollendete Lebensjahre (vor dem 21. Geburtstag); bei 20 und zwei „ja“-Wertungen ist die Hilfe „ja“. -/
theorem wkjhg_grenze_21 :
    hilfeMoeglich { alter := 20, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja ∧
    hilfeMoeglich { alter := 21, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.nein := by
  decide

/-- Grenze unten: Mit 17 ist keine Hilfe nach § 33 möglich, mit 18 schon (bei sonst gleichen Tatsachen und „ja“-Wertungen). -/
theorem wkjhg_grenze_18 :
    hilfeMoeglich { alter := 17, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.nein ∧
    hilfeMoeglich { alter := 18, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja := by
  decide

/-- Offen bleibt offen: Bei erfüllten Tatsachen und bejahter Notwendigkeit nach Abs 2 bleibt die Antwort offen, solange „dringend
notwendig“ offen ist. -/
theorem wkjhg_offen_bleibt_offen (l : Lage) (h : l.dringendNotwendig = Wertung.Wertung.offen)
    (hj : l.weiterNotwendig = Wertung.Wertung.ja) (hn : jungerErwachsener l.alter = true)
    (he : l.erziehungshilfeBei18 = true) (hz : l.zustimmung = true) :
    hilfeMoeglich l = Wertung.Wertung.offen := by
  simp [hilfeMoeglich, h, hj, hn, he, hz]
  cases l.nurWenn <;> rfl

/-- **Satz (Monotonie):** Wird eine offene Wertung (Notwendigkeit nach Abs 1 oder 2, Lesart „nur wenn“) entschieden, ändert sich ein
schon entschiedenes Ergebnis nicht. -/
theorem wkjhg_hilfe_monoton (l : Lage) :
    Monoton (fun p : Wertung.Wertung × Wertung.Wertung × Wertung.Wertung =>
      hilfeMoeglich { l with dringendNotwendig := p.1, weiterNotwendig := p.2.1, nurWenn := p.2.2 }) := by
  intro a a' h
  have h1 : Wertung.Wertung.Verfeinert a.1 a'.1 := h.1
  have h2 : Wertung.Wertung.Verfeinert a.2.1 a'.2.1 := h.2.1
  have h3 : Wertung.Wertung.Verfeinert a.2.2 a'.2.2 := h.2.2
  show Wertung.Wertung.Verfeinert
    (hilfeMoeglich { l with dringendNotwendig := a.1, weiterNotwendig := a.2.1, nurWenn := a.2.2 })
    (hilfeMoeglich { l with dringendNotwendig := a'.1, weiterNotwendig := a'.2.1, nurWenn := a'.2.2 })
  unfold hilfeMoeglich
  dsimp only
  split
  · exact Or.inr rfl
  · exact Wertung.Wertung.und_mono
      (Wertung.Wertung.oder_mono (Wertung.Wertung.und_mono (Or.inr rfl) h1)
        (Wertung.Wertung.und_mono (Or.inr rfl) (Wertung.Wertung.nicht_mono h3)))
      h2

/-- Die Monotonie angewandt: Ohne Erziehungshilfe und nicht mehr notwendig (Abs 2) steht „nein“ fest; die offene Lesart zu
entscheiden ändert daran nichts. -/
example : hilfeMoeglich
    { alter := 19, erziehungshilfeBei18 := false, zustimmung := true,
      dringendNotwendig := .offen, weiterNotwendig := .nein, nurWenn := .offen } = .nein := by decide

/-- Alle Ausgänge werden erreicht: „ja“, „nein“ (durch Zustimmung) und „offen“ (dringend notwendig ist offen). -/
theorem wkjhg_ausgaenge_erreicht :
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.offen, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.offen ∧
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := false,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.nein ∧
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja := by
  decide

/-- Kostenersatz nach § 36 Abs 1 Satz 2 für eine Leistung vom 3. März 2023: Am 3. März 2026 (genau drei Jahre) ist die Geltendmachung
möglich, am 4. März 2026 nicht mehr. Für eine Leistung vom 1. März 2023 ist das Ende am 1. März 2026 ein Sonntag: Am Montag danach ist die
Antwort offen (Verschiebung), am Dienstag „nein“. -/
theorem rueckwirkend_grenze :
    rueckwirkendMoeglich Fristende.argKalender .zivilrecht ⟨2023, 3, 3⟩ ⟨2026, 3, 3⟩ = .ja ∧
    rueckwirkendMoeglich Fristende.argKalender .zivilrecht ⟨2023, 3, 3⟩ ⟨2026, 3, 4⟩ = .nein ∧
    rueckwirkendMoeglich Fristende.argKalender .zivilrecht ⟨2023, 3, 1⟩ ⟨2026, 3, 2⟩ = .offen ∧
    rueckwirkendMoeglich Fristende.argKalender .zivilrecht ⟨2023, 3, 1⟩ ⟨2026, 3, 3⟩ = .nein := by
  decide +kernel

/-- Eine Geltendmachung vor der Leistung beantwortet die Funktion nicht: Am Vortag der Leistung ist das Ergebnis offen, am Tag der
Leistung `ja`. -/
theorem rueckwirkend_vor_leistung :
    rueckwirkendMoeglich Fristende.argKalender .keine ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ = .offen ∧
    rueckwirkendMoeglich Fristende.argKalender .keine ⟨2026, 3, 3⟩ ⟨2026, 3, 3⟩ = .ja := by
  decide +kernel

/-- Am Schalttag gehen die Zählrichtungen auseinander: Für eine Leistung vom 28. Februar 2025 endet die Frist vorwärts gezählt am 28. Februar
2028, rückwärts gezählt reicht der 29. Februar 2028 noch bis zum Leistungstag. Das Ergebnis ist offen, auch ohne Verschiebung. -/
theorem rueckwirkend_schalttag :
    rueckwirkendMoeglich Fristende.argKalender .keine ⟨2025, 2, 28⟩ ⟨2028, 2, 28⟩ = .ja ∧
    rueckwirkendMoeglich Fristende.argKalender .keine ⟨2025, 2, 28⟩ ⟨2028, 2, 29⟩ = .offen ∧
    rueckwirkendMoeglich Fristende.argKalender .keine ⟨2025, 2, 28⟩ ⟨2028, 3, 1⟩ = .nein := by
  decide +kernel

end AustrianLawLean.WKJHG.JungeErwachsene
