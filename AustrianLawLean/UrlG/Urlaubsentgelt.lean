import AustrianLawLean.EFZG.Krankenstand

/-!
# Urlaubsentgelt (§ 6 UrlG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Urlaubsgesetz (UrlG) § 6 (`NOR12097975`), CC BY 4.0.

Zitate:
* **§ 6 Abs 1 UrlG:** „Während des Urlaubes behält der Arbeitnehmer den Anspruch auf das Entgelt nach
  Maßgabe der folgenden Bestimmungen.“
* **§ 6 Abs 2 UrlG:** „Ein nach Wochen, Monaten oder längeren Zeiträumen bemessenes Entgelt darf für die
  Urlaubsdauer nicht gemindert werden.“
* **§ 6 Abs 3 UrlG:** „In allen anderen Fällen ist für die Urlaubsdauer das regelmäßige Entgelt zu
  zahlen. Regelmäßiges Entgelt ist jenes Entgelt, das dem Arbeitnehmer gebührt hätte, wenn der Urlaub
  nicht angetreten worden wäre.“
* **§ 6 Abs 4 UrlG:** „Bei Akkord-, Stück- oder Gedinglöhnen, akkordähnlichen oder sonstigen
  leistungsbezogenen Prämien oder Entgelten ist das Urlaubsentgelt nach dem Durchschnitt der letzten
  dreizehn voll gearbeiteten Wochen unter Ausscheidung nur ausnahmsweise geleisteter Arbeiten zu
  berechnen.“
* **§ 6 Abs 5 UrlG:** „Durch Kollektivvertrag im Sinne des § 18 Abs. 4 Arbeitsverfassungsgesetz,
  BGBl. Nr. 22/1974, kann geregelt werden, welche Leistungen des Arbeitgebers als Urlaubsentgelt
  anzusehen sind. Die Berechnungsart für die Regelung der Höhe des Urlaubsentgeltes kann durch
  Kollektivvertrag abweichend von Abs. 3 und 4 geregelt werden.“
* **§ 6 Abs 6 UrlG:** „Das Urlaubsentgelt ist bei Antritt des Urlaubes für die ganze Urlaubsdauer im
  voraus zu zahlen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: OGH zu § 6 UrlG (57 Treffer am 4. 12. 2026).
* **OGH RS0058728** (`ECLI:AT:OGH0002:1988:RS0058728`, zuletzt 9ObA26/26b): »Diese Bestimmungen gehen vom
  sogenannten Ausfallsprinzip aus. Demnach hat der Arbeitnehmer während seines Urlaubs oder eines
  Krankenstandes grundsätzlich jenes Entgelt zu erhalten, das er verdient hätte, wenn er in dieser Zeit
  gearbeitet hätte.« (Die Bestimmungen sind § 3 Abs 3 EFZG, § 6 Abs 3 UrlG, § 10 UrlG.)
* **OGH RS0116309** (`ECLI:AT:OGH0002:2002:RS0116309`): »[…] bleiben die Vorschriften des
  Urlaubsgesetzes über die Einbeziehung regelmäßigen Entgelts für Überstunden und Rufbereitschaft
  anwendbar.« Das Modell verwendet das als Beleg dafür, dass regelmäßige Überstunden zum regelmäßigen
  Entgelt zählen (**Anwendung**; der Rechtssatz betrifft ausgegliederte Postunternehmen).
* **OGH RS0125030** (`ECLI:AT:OGH0002:2009:RS0125030`): »Der Urlaubsanspruch ist grundsätzlich ein
  Naturalanspruch, er hat keinen Entgeltcharakter und verkörpert ein höchstpersönliches Recht. Er kann
  daher während des Arbeitsverhältnisses nicht in Geld abgegolten werden.« (Nicht modelliert; siehe
  § 7 UrlG im Modul `AngG.Arbeitsvertrag`.)

## Befunde

* **Fixum bleibt (`fixum_unveraendert`):** Wer ein nach Wochen oder Monaten bemessenes Entgelt hat, bekommt
  im Urlaub genau dieses Entgelt.
* **Regelmäßige Überstunden zählen, ausnahmsweise geleistete nicht
  (`regelmaessige_ueberstunden_zaehlen`, `ausnahmsweise_ueberstunden_zaehlen_nicht`):** Im Ausfallprinzip
  steigt das Urlaubsentgelt mit regelmäßigen Überstunden; ausnahmsweise geleistete ändern es nicht.
* **Gleiche Rechnung wie im Krankenstand (`leistungsentgelt_wie_efzg`):** Das Urlaubsentgelt bei
  Leistungsentgelt rechnet mit demselben Durchschnitt wie § 3 Abs 4 EFZG
  (`EFZG.Krankenstand.leistungsentgeltDurchschnitt`).
* **Durchschnitt bleibt in den Grenzen (`leistungsentgelt_hoechstens_schranke`):** Der Durchschnitt der
  Wochenentgelte ist nie höher als das größte der Wochenentgelte.

**Annahmen:** Beträge sind ganze Cent; die Wochenentgelte des Leistungsentgelts sind schon um nur
ausnahmsweise geleistete Arbeiten bereinigt (jüngste zuerst). Wer weniger als 13 Wochen voll gearbeitet
hat, wird mit den vorhandenen Wochen gerechnet (so rechnet `leistungsentgeltDurchschnitt`; für das
Urlaubsentgelt sagt § 6 Abs 4 dazu nichts, für die Feiertagsentgelt-Regel steht es in § 9 Abs 3 ARG).

## Nicht modelliert

* Die Berechnungsart durch Kollektivvertrag (§ 6 Abs 5): Der Kollektivvertrag ist Parameter; wer das
  Urlaubsentgelt anders berechnet, übergibt das Ergebnis.
* Die Fälligkeit (§ 6 Abs 6: bei Antritt, für die ganze Urlaubsdauer im Voraus), Sachbezüge, Zulagen,
  die Abgrenzung des „regelmäßigen“ Entgelts im Einzelfall, die Umrechnung auf Werktage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 UrlG, OGH RS0058728, RS0116309 | `fixum_unveraendert`, `regelmaessige_ueberstunden_zaehlen`, `leistungsentgelt_wie_efzg`, `leistungsentgelt_hoechstens_schranke`

namespace AustrianLawLean.UrlG.Urlaubsentgelt

open EFZG.Krankenstand

/-- Wie das Entgelt bemessen ist (§ 6 Abs 2 bis 4 UrlG). -/
inductive Entgeltart where
  /-- § 6 Abs 2: nach Wochen, Monaten oder längeren Zeiträumen bemessen. `entgeltFuerDenZeitraum` ist das
      vereinbarte Entgelt (Cent) für die Zeit des Urlaubs. -/
  | fix (entgeltFuerDenZeitraum : Nat)
  /-- § 6 Abs 3: regelmäßiges Entgelt nach dem Ausfallprinzip, in Cent: Grundentgelt, regelmäßige
      Überstundenentgelte und ausnahmsweise geleistete Überstundenentgelte für die Zeit des Urlaubs, wie
      sie ohne Urlaub gebührt hätten. -/
  | ausfall (grundentgelt regelmaessigeUeberstunden ausnahmsweiseUeberstunden : Nat)
  /-- § 6 Abs 4: Akkord-, Stück- oder Gedinglohn, leistungsbezogene Prämien: Wochenentgelte der letzten
      voll gearbeiteten Wochen in Cent (jüngste zuerst), `urlaubsWochen` Wochen Urlaub (ganzzahlig). -/
  | leistungsbezogen (wochenentgelte : List Nat) (urlaubsWochen : Nat)
  deriving DecidableEq, Repr

/-- Urlaubsentgelt in Cent nach § 6 Abs 2 bis 4 UrlG. Im Ausfallprinzip zählen regelmäßige Überstunden
    mit, ausnahmsweise geleistete nicht (§ 6 Abs 3: „regelmäßiges Entgelt“).
@key 10008376/p6/abs1, 10008376/p6/abs2, 10008376/p6/abs3/satz1, 10008376/p6/abs3/satz2, 10008376/p6/abs4 -/
def urlaubsentgelt : Entgeltart → Nat
  | .fix e => e
  | .ausfall g r _ => g + r
  | .leistungsbezogen ws n => leistungsentgeltDurchschnitt ws * n

/-! ### Beispiele -/

/-- Beispiele: Monatsgehalt 3 000 Euro bleibt; Stundenlohn mit regelmäßigen Überstunden (2 000 Euro Grund
    plus 300 Euro regelmäßig, 80 Euro ausnahmsweise) ergibt 2 300 Euro; Akkord mit Wochenentgelten 700,
    800 und 900 Euro und zwei Urlaubswochen ergibt 2 Mal 800 Euro. -/
example :
    urlaubsentgelt (.fix 300000) = 300000 ∧
    urlaubsentgelt (.ausfall 200000 30000 8000) = 230000 ∧
    urlaubsentgelt (.leistungsbezogen [70000, 80000, 90000] 2) = 160000 := by
  decide

/-! ### Sätze -/

/-- Befund (§ 6 Abs 2): Das Fixum wird für die Urlaubsdauer nicht gemindert. -/
theorem fixum_unveraendert (e : Nat) : urlaubsentgelt (.fix e) = e := rfl

/-- Befund (§ 6 Abs 3, OGH RS0058728 und RS0116309 als Beleg): Mehr regelmäßige Überstunden geben nie
    weniger Urlaubsentgelt. -/
theorem regelmaessige_ueberstunden_zaehlen (g r r' a : Nat) (h : r ≤ r') :
    urlaubsentgelt (.ausfall g r a) ≤ urlaubsentgelt (.ausfall g r' a) := by
  simp only [urlaubsentgelt]
  omega

/-- Befund (§ 6 Abs 3): Ausnahmsweise geleistete Überstunden ändern das Urlaubsentgelt nicht. -/
theorem ausnahmsweise_ueberstunden_zaehlen_nicht (g r a a' : Nat) :
    urlaubsentgelt (.ausfall g r a) = urlaubsentgelt (.ausfall g r a') := rfl

/-- Befund (§ 6 Abs 4 UrlG und § 3 Abs 4 EFZG): Das Urlaubsentgelt für `n` Wochen bei Leistungsentgelt ist
    `n` Mal der Durchschnitt, den auch § 3 Abs 4 EFZG verwendet. -/
theorem leistungsentgelt_wie_efzg (ws : List Nat) (n : Nat) :
    urlaubsentgelt (.leistungsbezogen ws n) = leistungsentgeltDurchschnitt ws * n := rfl

/-- Hilfssatz: Eine Summe von Zahlen, jede höchstens `m`, ist höchstens `m` mal die Länge. -/
private theorem summe_le_laenge_mal (m : Nat) :
    ∀ (xs : List Nat) (acc : Nat), (∀ x ∈ xs, x ≤ m) →
      xs.foldl (· + ·) acc ≤ acc + m * xs.length
  | [], acc, _ => by simp
  | x :: xs, acc, h => by
    have hx : x ≤ m := h x (List.mem_cons_self ..)
    have ih := summe_le_laenge_mal m xs (acc + x) (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp only [List.foldl_cons, List.length_cons]
    have : m * (xs.length + 1) = m * xs.length + m := by rw [Nat.mul_succ]
    omega

/-- Befund (§ 6 Abs 4): Ist jedes Wochenentgelt höchstens `m`, so ist auch der Durchschnitt höchstens
    `m` (der Durchschnitt liegt nie über dem größten Wochenentgelt). -/
theorem leistungsentgelt_hoechstens_schranke (ws : List Nat) (m : Nat) (h : ∀ x ∈ ws, x ≤ m) :
    leistungsentgeltDurchschnitt ws ≤ m := by
  unfold leistungsentgeltDurchschnitt
  simp only
  split
  · exact Nat.zero_le _
  · rename_i hl
    have hs := summe_le_laenge_mal m (ws.take 13) 0 (fun x hx => h x (List.mem_of_mem_take hx))
    have hpos : 0 < (ws.take 13).length := Nat.pos_of_ne_zero hl
    apply Nat.div_le_of_le_mul
    simp only [Nat.zero_add] at hs
    rw [Nat.mul_comm]
    exact hs

end AustrianLawLean.UrlG.Urlaubsentgelt
