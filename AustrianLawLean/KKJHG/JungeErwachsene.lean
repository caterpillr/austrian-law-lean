import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Kärntner Kinder- und Jugendhilfegesetz (K-KJHG): Hilfen für junge Erwachsene (§ 48)

Fassung: RIS, geltende Fassung am 14. Dezember 2026. § 48: LKT40008934 (ab 31. 12. 2013, im Abruf unverändert).
Gesetzesnummer 20000255. § 4: LKT40008890 (ab 31. 12. 2013, gelesen am 22. 12. 2026).
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 48 K-KJHG (Wortlaut): „§ 48 Hilfen für junge Erwachsene (1) Jungen Erwachsenen können ambulante Hilfen und Hilfen durch
Betreuung bei nahen Angehörigen, bei Pflegepersonen oder in sozialpädagogischen Einrichtungen gewährt werden, wenn zum
Zeitpunkt der Vollendung des 18. Lebensjahres bereits Erziehungshilfen gewährt werden und dies zur Erreichung der im
Hilfeplan definierten Ziele dringend notwendig ist. (2) Die Hilfen können nur mit Zustimmung der jungen Erwachsenen und nur
so lange gewährt werden, als dies aufgrund der individuellen Lebenssituation notwendig ist. Die Hilfen enden jedenfalls mit
der Vollendung des 21. Lebensjahres. (3) Während der Erbringung von Hilfen für junge Erwachsene gelten die Bestimmungen
dieses Gesetzes mit der Maßgabe, dass anstelle der Worte „Kinder oder Jugendliche“ das Wort „junger Erwachsener“ in der
jeweiligen grammatikalischen Form tritt.“

§ 4 K-KJHG (Auszug, LKT40008890): „junge Erwachsene: Personen, die das 18., aber noch nicht das 21. Lebensjahr vollendet haben;“
und „nahe Angehörige: bis zum dritten Grad Verwandte oder Verschwägerte, Ehepartner, Lebensgefährten oder eingetragene Partner von
Elternteilen.“

## Lesarten

* **Zeitpunkt der Erziehungshilfe.** `erziehungshilfeBei18` ist die Bedingung in den Worten des § 48 Abs 1 („zum Zeitpunkt der Vollendung
  des 18. Lebensjahres bereits Erziehungshilfen gewährt werden“; Wien sagt „gewährt wurden“). Ob eine schon davor beendete Hilfe genügt,
  entscheidet, wer die Eingabe setzt; das Modell entscheidet es nicht.
* **„wenn“ oder „nur wenn“.** Abs 1 sagt „können … gewährt werden, wenn …“, nicht „nur wenn“, und nennt zwei Bedingungen: Erziehungshilfen
  bei 18 und die dringende Notwendigkeit. Sind beide erfüllt, ist die Bedingung des Abs 1 erfüllt. Fehlt eine, hängt die Antwort an der
  Eingabe `nurWenn` (Voreinstellung `offen`): Mit `ja` ist sie „nein“, sonst „offen“, denn ein „wenn“ allein sagt für diesen Fall nichts
  (`kkjhg_ohne_erziehungshilfe`, `kkjhg_dringend_nicht_notwendig`). Die Eingabe gilt für beide Bedingungen gleich. **Analogie:**
  Zum gleich gebauten § 31 StKJHG nennt der VwGH (Ra 2024/11/0149, 22. 10. 2025, Rz 24) beide Bedingungen als Voraussetzung; zu
  Kärnten ist das nicht entschieden, die Eingabe bleibt. Für die Zustimmung und
  die fortdauernde Notwendigkeit trägt Abs 2 („nur …“) die notwendige Bedingung ausdrücklich.
* **Befugnis.** „können … gewährt werden“: `hilfeMoeglich = ja` heißt, die Hilfe darf gewährt werden, nicht dass sie gewährt werden muss.
  Das ist eine Angabe zur Bedeutung von `ja`, kein bewiesener Befund.
* **Feststehend vor offen.** Alter und fehlende Zustimmung sind Tatsachen; stehen sie fest, ist die Antwort „nein“, auch wenn die Wertungen
  offen sind.
* **Wertungen.** „Dringend notwendig“ (Abs 1) und „solange … notwendig“ (Abs 2) sind Wertungen des Trägers.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Hilfen für junge Erwachsene Kinder- und Jugendhilfe" --gericht Vwgh --text` (0 Treffer) und
`ris.py judikatur "Kinder- und Jugendhilfegesetz § 33" --gericht Lvwg --text` (0 Treffer; die Suche galt dem Wiener Gesetz
und liefert für Kärnten nichts Gesondertes). Nachgeprüft am 20. 12. 2026: `ris.py judikatur "K-KJHG §48"` (Lvwg und Vwgh
je 0 Treffer). Die Wortsuche (18. 12. 2026) fand beim VwGH nur eine Entscheidung zum steiermärkischen Gesetz und bei den
Landesverwaltungsgerichten zwölf Treffer, laut Kurzinformation keiner zu § 48 K-KJHG. Keine Rechtsprechung zu § 48 im Modell.

## Befunde

* **Gleiche Altersgrenze wie in Wien**: Ab Vollendung des 21. Lebensjahres ist die Hilfe „nein“, egal wie die Wertungen ausfallen
  (ausgewiesen, `kkjhg_keine_hilfe_ab_21`).
* **Der Kreis der Angehörigen ist in Kärnten weiter gefasst als in Wien**: § 4 Z 6 nennt neben Verwandten und Verschwägerten bis zum dritten
  Grad auch Ehepartner, Lebensgefährten und eingetragene Partner von Elternteilen; § 33 Abs 1 WKJHG 2013 nennt nur Verwandte oder
  Verschwägerte. Der Kreis ist nicht modelliert.
* **§ 48 nennt keine schriftliche Vereinbarung**: Das Modell kennt in Kärnten kein Vereinbarungsfeld. Abs 3 erklärt aber „die Bestimmungen
  dieses Gesetzes“ für anwendbar (anstelle der Worte „Kinder oder Jugendliche“ tritt „junger Erwachsener“); § 46 Abs 1 verlangt
  eine schriftliche Vereinbarung für Erziehungshilfen, mit denen die Eltern oder sonst mit der Pflege und Erziehung betraute Personen
  einverstanden sind, § 40 Abs 1 einen Hilfeplan als Grundlage von Erziehungshilfen. Ob das über Abs 3 auch für Hilfen an junge
  Erwachsene gilt, sagt § 48 nicht ausdrücklich; das Modell entscheidet es nicht.
* **Fehlt eine Bedingung des Abs 1** (Erziehungshilfe bei 18, dringende Notwendigkeit), hängt die Antwort in den Beispielfällen, in denen
  alles Übrige bejaht ist, an der Lesart „wenn“ oder „nur wenn“ (`kkjhg_ohne_erziehungshilfe`, `kkjhg_dringend_nicht_notwendig`).
* **Fortdauernde Notwendigkeit und Zustimmung** sind nach Abs 2 notwendig (`kkjhg_weiter_nein`, `kkjhg_ohne_zustimmung_nein`).

## Nicht modelliert

* Die Wahl der Hilfeart und die Frage, ob jemand zu den „nahen Angehörigen“ (§ 4 Z 6) gehört: nicht geführt.
* Abs 3 (gelesen, Wortlaut oben): Die übrigen Bestimmungen des Gesetzes gelten für junge Erwachsene mit dem Austausch der Worte. Diese
  Bestimmungen (etwa Hilfeplan § 40, Vereinbarung § 46, Kostentragung und Kostenersatz § 49) sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 48 K-KJHG | `kkjhg_ohne_erziehungshilfe`, `kkjhg_hilfe_monoton`

namespace AustrianLawLean.KKJHG.JungeErwachsene

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-- Tatsachen (Pflichtfelder, ohne Voreinstellung) und Wertungen für eine Hilfe nach § 48 K-KJHG. -/
structure Lage where
  /-- Vollendete Lebensjahre (ganze Jahre; die Grenzen „Vollendung“ des 18. und 21. Lebensjahres sind damit exakt). -/
  alter : Nat
  /-- § 48 Abs 1: „zum Zeitpunkt der Vollendung des 18. Lebensjahres bereits Erziehungshilfen gewährt werden“ (Tatsache). -/
  erziehungshilfeBei18 : Bool
  /-- § 48 Abs 2 Satz 1: Zustimmung der jungen Erwachsenen (Tatsache). -/
  zustimmung : Bool
  /-- § 48 Abs 1: „zur Erreichung der im Hilfeplan definierten Ziele dringend notwendig“ (Wertung). -/
  dringendNotwendig : Wertung.Wertung
  /-- § 48 Abs 2 Satz 1: „solange … notwendig … aufgrund der individuellen Lebenssituation“ (Wertung). -/
  weiterNotwendig : Wertung.Wertung
  /-- Lesart zu § 48 Abs 1: Sind die beiden Bedingungen (Erziehungshilfe bei 18, dringend notwendig) notwendig („nur wenn“)? Voreinstellung `offen`. -/
  nurWenn : Wertung.Wertung := .offen

/-- § 4 Z 2: junger Erwachsener ist, wer das 18. Lebensjahr vollendet und das 21. noch nicht vollendet hat. -/
def jungerErwachsener (alter : Nat) : Bool := 18 ≤ alter && alter < 21

/-- § 48 Abs 1 und 2: Hilfe für junge Erwachsene. Feststehende Ausschlüsse (Alter, fehlende Zustimmung) gehen vor den Wertungen:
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

/-- Ausgewiesen (feststehend schlägt offen): Ab Vollendung des 21. Lebensjahres ist die Hilfe „nein“, egal wie die Wertungen ausfallen
(§ 48 Abs 2 Satz 2: „enden jedenfalls mit der Vollendung des 21. Lebensjahres“). -/
theorem kkjhg_keine_hilfe_ab_21 (l : Lage) (h : 21 ≤ l.alter) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  have h' : ¬ (l.alter < 21) := by omega
  simp [hilfeMoeglich, jungerErwachsener, h']

/-- Vor Vollendung des 18. Lebensjahres gibt es keine Hilfe für junge Erwachsene (§ 4 Z 2, `jungerErwachsener`). -/
theorem kkjhg_keine_hilfe_unter_18 (l : Lage) (h : l.alter < 18) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  have h' : ¬ (18 ≤ l.alter) := by omega
  simp [hilfeMoeglich, jungerErwachsener, h']

/-- Feststehend schlägt offen: ohne Zustimmung der jungen Erwachsenen (§ 48 Abs 2 Satz 1) ist die Antwort „nein“. -/
theorem kkjhg_ohne_zustimmung_nein (l : Lage) (h : l.zustimmung = false) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  simp [hilfeMoeglich, h]

/-- § 48 Abs 1 unter der Lesart „nur wenn“: Ist die Hilfe nicht dringend notwendig, ist die Antwort „nein“. -/
theorem kkjhg_dringend_nein (l : Lage) (h : l.dringendNotwendig = Wertung.Wertung.nein) (hw : l.nurWenn = Wertung.Wertung.ja) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  unfold hilfeMoeglich
  split
  · rfl
  · rw [h, hw]
    cases l.erziehungshilfeBei18 <;> cases l.weiterNotwendig <;> rfl

/-- Dieselbe Lesartfrage für die zweite Bedingung des Abs 1: nicht dringend notwendig ergibt unter „nur wenn“ „nein“, sonst „offen“. -/
theorem kkjhg_dringend_nicht_notwendig (w : Wertung.Wertung) :
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := .nein, weiterNotwendig := .ja, nurWenn := w }
      = Wertung.Wertung.und .offen (Wertung.Wertung.nicht w) := by
  cases w <;> decide

/-- § 48 Abs 2 Satz 1: Ist die Hilfe nach der Lebenssituation nicht mehr notwendig, ist die Antwort „nein“. -/
theorem kkjhg_weiter_nein (l : Lage) (h : l.weiterNotwendig = Wertung.Wertung.nein) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  unfold hilfeMoeglich
  split
  · rfl
  · rw [h]
    cases l.erziehungshilfeBei18 <;> cases l.nurWenn <;> cases l.dringendNotwendig <;> rfl

/-- Die Lesarten zu „wenn“ für die erste Bedingung: ohne Erziehungshilfe unter „nur wenn“ „nein“, sonst „offen“; mit beiden
Bedingungen ist es in jeder Lesart „ja“. -/
theorem kkjhg_ohne_erziehungshilfe (w : Wertung.Wertung) :
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := false, zustimmung := true,
                    dringendNotwendig := .ja, weiterNotwendig := .ja, nurWenn := w }
      = Wertung.Wertung.und .offen (Wertung.Wertung.nicht w) ∧
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := .ja, weiterNotwendig := .ja, nurWenn := w } = Wertung.Wertung.ja := by
  cases w <;> decide

/-- Grenze oben: Der letzte Wert mit Hilfe sind 20 vollendete Lebensjahre (vor dem 21. Geburtstag); bei 20 und zwei „ja“-Wertungen ist die Hilfe „ja“. -/
theorem kkjhg_grenze_21 :
    hilfeMoeglich { alter := 20, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja ∧
    hilfeMoeglich { alter := 21, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.nein := by
  decide

/-- Grenze unten: Mit 17 ist keine Hilfe nach § 48 möglich, mit 18 schon (bei sonst gleichen Tatsachen und „ja“-Wertungen). -/
theorem kkjhg_grenze_18 :
    hilfeMoeglich { alter := 17, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.nein ∧
    hilfeMoeglich { alter := 18, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja := by
  decide

/-- Offen bleibt offen: Bei erfüllten Tatsachen und bejahter Notwendigkeit nach Abs 2 bleibt die Antwort offen, solange „dringend
notwendig“ offen ist. -/
theorem kkjhg_offen_bleibt_offen (l : Lage) (h : l.dringendNotwendig = Wertung.Wertung.offen)
    (hj : l.weiterNotwendig = Wertung.Wertung.ja) (hn : jungerErwachsener l.alter = true)
    (he : l.erziehungshilfeBei18 = true) (hz : l.zustimmung = true) :
    hilfeMoeglich l = Wertung.Wertung.offen := by
  simp [hilfeMoeglich, h, hj, hn, he, hz]
  cases l.nurWenn <;> rfl

/-- **Satz (Monotonie):** Wird eine offene Wertung (Notwendigkeit nach Abs 1 oder 2, Lesart „nur wenn“) entschieden, ändert sich ein
schon entschiedenes Ergebnis nicht. -/
theorem kkjhg_hilfe_monoton (l : Lage) :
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
theorem kkjhg_ausgaenge_erreicht :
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

end AustrianLawLean.KKJHG.JungeErwachsene
