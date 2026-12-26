import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Schischulgesetz 1995: Betriebszeit, Gruppengröße, Ruhen und Fortbetrieb (§ 8 Abs 1 und 4, § 11 Abs 2, § 11a)

Fassung: RIS, Landesrecht Tirol, geltende Fassung vom 13. Dezember 2026, Gesetz LGBl. Nr. 15/1995, zuletzt geändert durch LGBl. Nr. 22/2026
(Gesetzesnummer 10000183). Dokumentnummern: § 8 `LTI40029388`, § 11 `LTI40035718`, § 11a `LTI40029392`.

* **§ 8 Abs 1 TSchischG:** „Der Schischulinhaber hat sicherzustellen, dass die Leistungen seiner Schischule in der Zeit zwischen dem
  15. Dezember und dem 20. März nach den vom Tiroler Schilehrerverband anerkannten Regeln in Anspruch genommen werden können, soweit die
  Pisten- bzw. Loipenverhältnisse im betreffenden Schischulgebiet die Ausübung der jeweiligen Tätigkeit zulassen.“
* **§ 8 Abs 4 TSchischG:** „Der Schischulinhaber hat seine Gäste zur Erteilung von Schiunterricht einer ihrem schiläuferischen Können
  entsprechenden Leistungsgruppe zuzuweisen. Die Anzahl der Personen in einer Gruppe darf zwölf nicht übersteigen. Diese Höchstzahl darf aus
  zwingenden Gründen kurzfristig um höchstens drei überschritten werden. Die Höchstzahl zwölf gilt auch für Gruppen, in denen die Gäste beim
  Schilaufen auf Schipisten, Schirouten oder Loipen begleitet werden.“
* **§ 11 Abs 2 TSchischG:** „Nach dem Tod des Bewilligungsinhabers steht das Recht zum Betrieb der Schischule bis zum 15. Mai des
  nächstfolgenden Jahres der Verlassenschaft und gegebenenfalls dem erbberechtigten Ehegatten oder dem erbberechtigten eingetragenen Partner
  und den erbberechtigten Kindern und Wahlkindern des Bewilligungsinhabers zu.“
* **§ 11a Abs 1 und 3 TSchischG:** „Der Schischulinhaber kann den Betrieb einer Schischule a) für die Dauer der gesamten Betriebszeit (§ 8
  Abs. 1) einer Saison sowie b) außerhalb der Betriebszeit für beliebige Zeiten ruhen lassen. Ein zeitweiliges Ruhen während der
  Betriebszeit ist nicht zulässig.“ „Das Ruhen des Betriebes einer Schischule nach Abs. 1 lit. b und die Wiederaufnahme des Betriebes sind
  dem Tiroler Schilehrerverband jeweils im Nachhinein innerhalb von drei Wochen schriftlich zu melden.“ (Abs 2: „Das Ruhen des Betriebes einer
  Schischule nach Abs. 1 lit. a ist dem Tiroler Schilehrerverband im Vorhinein schriftlich zu melden.“)

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "Tiroler Schischulgesetz"` bei VfGH, OGH (Justiz) und VwGH: 0 Treffer; beim Landesverwaltungsgericht Tirol ein Treffer
zu § 5 und § 57 (siehe `TSchischG.Vorbehalt`), keiner zu § 8 oder § 11 (13. 12. 2026). Kein Rechtsprechungssatz in diesem Modul.

## Befunde

* **Die Saison ist 96 oder 97 Tage lang (`betriebszeit_tage_beispiele`):** vom 15. Dezember bis 20. März sind es 96 Tage, wenn der Februar 28
  Tage hat (Saison 2026/27), und 97 Tage bei einem Schaltjahr-Februar (Saison 2027/28). Gezeigt an den zwei Saisonen, nicht für alle Jahre.
* **Gruppengröße: 12, in zwingenden Fällen kurzfristig höchstens 15 (`gruppe_grenzen`, `gruppe_ueber_fuenfzehn_nie`):** Bei mehr als 15 Personen
  ist die Gruppe unzulässig, gleichgültig, wie die Wertungen zu den zwingenden Gründen und zur Kurzfristigkeit ausfallen. Für jede Größe von 13 bis 15 hängt alles an
  den beiden Wertungen (`gruppe_dreizehn_haengt_an_wertung`, `gruppe_dreizehn_offen_beispiele`).
* **Eine kleinere Gruppe ist nie das Problem (`gruppe_kleiner_bleibt_zulaessig`):** Ist eine Gruppe zulässig, ist jede kleinere es auch.
* **Wer in der Betriebszeit stirbt, dessen Erben dürfen die laufende Saison zu Ende führen (`fortbetrieb_deckt_laufende_saison`):** Das Ende der
  Frist (15. Mai des nächstfolgenden Jahres) liegt für jeden Todestag zwischen 15. Dezember und 20. März nicht vor dem Saisonende. Auch nach
  einem Tod vor dem 15. Dezember reicht die Frist über die ganze Saison, die in demselben Jahr beginnt (`fortbetrieb_deckt_naechste_saison`).
  Nach einem Tod im Dezember reicht die Frist nicht mehr bis zur nächsten Saison, die am 15. Dezember des Folgejahres beginnt
  (`fortbetrieb_endet_im_mai`, ein Beispiel). Folge der Lesart von `fortbetriebEnde` („nächstfolgendes Jahr“ ist das Kalenderjahr nach dem
  Todesjahr): Nach einem Tod im Jänner bis 20. März reicht die Frist bis 15. Mai des Folgejahres und deckt damit auch die ganze nächste Saison
  (zweites Beispiel desselben Satzes); ob das Gesetz das so will, sagt der Wortlaut nicht.
* **Ruhen mitten in der Saison ist nicht zulässig (`ruhen_mitten_in_saison_unzulaessig`):** Ein Ruhen, das innerhalb der Betriebszeit beginnt und
  endet, ist (bei gültigen Monatsnummern) unzulässig, außer es umfasst die gesamte Betriebszeit.

## Nicht modelliert

* Die Anerkennung der „vom Tiroler Schilehrerverband anerkannten Regeln“, die „Pisten- bzw. Loipenverhältnisse“ (die Betriebspflicht gilt nur
  soweit sie die Tätigkeit zulassen), die Leistungsgruppen und die Höchstzahl der Gäste auf Schitouren (§ 8 Abs 4 Satz 5: vom Inhaber
  „unter Berücksichtigung ihrer Leistungsfähigkeit“ festzusetzen).
* § 8 Abs 2 (Aufnahme der Gäste) steht in `TSchischG/Pflichten.lean`, die Strafbarkeit der Pflichten in `TSchischG/Strafen.lean`.
* Wer „Fortbetriebsberechtigter“ ist, wer Geschäftsführer sein muss und die Anzeigepflichten nach § 11 Abs 2 Satz 3; die Meldung des Ruhens
  im Vorhinein (§ 11a Abs 2) nach Form und Inhalt. `ruhenMeldungNachtraeglichRechtzeitig` rechnet nur die Dreiwochenfrist des Abs 3.
* Wochenenden und Feiertage am Fristende (das Landesgesetz regelt sie nicht; Anwendung des § 902 Abs 2 ABGB ist eine Lesart, siehe unten).
* Das Ruhen nach Abs 1 lit a, das über die Betriebszeit hinausreicht, und seine Wirkung auf die Fortbildung; die Wirksamkeit unrichtiger Meldungen
  (Abs 4: „unwirksam“).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 Abs 1 und 4, § 11 Abs 2, § 11a Tiroler Schischulgesetz 1995 | `betriebszeit_tage_beispiele`, `gruppe_ueber_fuenfzehn_nie`, `gruppe_kleiner_bleibt_zulaessig`, `ruhen_mitten_in_saison_unzulaessig`, `fortbetrieb_deckt_laufende_saison`, `fortbetrieb_deckt_naechste_saison`

namespace AustrianLawLean.TSchischG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Hilfssätze zur Datumsordnung -/

/-- Hilfssatz: `Datum.le` als Aussage über Jahr, Monat und Tag (für `omega`). -/
theorem le_wahr (a b : Datum) : Datum.le a b = true ↔
    (a.jahr < b.jahr ∨ (a.jahr = b.jahr ∧ (a.monat < b.monat ∨ (a.monat = b.monat ∧ a.tag ≤ b.tag)))) := by
  unfold Datum.le
  simp

/-- Hilfssatz: `Datum.lt` als Aussage über Jahr, Monat und Tag (für `omega`). -/
theorem lt_wahr (a b : Datum) : Datum.lt a b = true ↔
    (a.jahr < b.jahr ∨ (a.jahr = b.jahr ∧ (a.monat < b.monat ∨ (a.monat = b.monat ∧ a.tag < b.tag)))) := by
  unfold Datum.lt
  simp

/-! ## Betriebszeit (§ 8 Abs 1) -/

/-- § 8 Abs 1: erster Tag der Betriebszeit der Saison, die im Jahr `s` beginnt (15. Dezember `s`). -/
def betriebszeitBeginn (s : Nat) : Datum := ⟨s, 12, 15⟩

/-- § 8 Abs 1: letzter Tag der Betriebszeit der Saison, die im Jahr `s` beginnt (20. März `s + 1`). -/
def betriebszeitEnde (s : Nat) : Datum := ⟨s + 1, 3, 20⟩

/-- § 8 Abs 1: Liegt der Tag `d` in der Betriebszeit der Saison `s`? **Lesart:** „zwischen dem 15. Dezember und dem 20. März“ schließt beide
    genannten Tage ein. -/
def inBetriebszeit (s : Nat) (d : Datum) : Bool :=
  Datum.le (betriebszeitBeginn s) d && Datum.le d (betriebszeitEnde s)

/-- Zahl der Tage der Betriebszeit der Saison `s` (beide Endtage eingeschlossen, **Lesart** wie bei `inBetriebszeit`). -/
def betriebszeitTage (s : Nat) : Nat :=
  Datum.toTag (betriebszeitEnde s) - Datum.toTag (betriebszeitBeginn s) + 1

/-- **Satz (§ 8 Abs 1, Grenze beidseitig):** Der 15. Dezember ist der erste, der 20. März der letzte Tag; der 14. Dezember und der 21. März
    liegen außerhalb. -/
theorem betriebszeit_grenzen :
    inBetriebszeit 2026 ⟨2026, 12, 14⟩ = false ∧ inBetriebszeit 2026 ⟨2026, 12, 15⟩ = true ∧
    inBetriebszeit 2026 ⟨2027, 3, 20⟩ = true ∧ inBetriebszeit 2026 ⟨2027, 3, 21⟩ = false := by decide

/-- **Satz (§ 8 Abs 1, Länge der Betriebszeit):** 96 Tage in der Saison 2026/27 (Februar 2027 mit 28 Tagen) und 97 Tage in der Saison 2027/28
    (Schaltjahr 2028). Gezeigt an diesen zwei Saisonen. -/
theorem betriebszeit_tage_beispiele : betriebszeitTage 2026 = 96 ∧ betriebszeitTage 2027 = 97 := by decide

/-- **Satz (§ 8 Abs 1):** Jeder Tag der Betriebszeit (mit Monatsnummer höchstens 12) liegt im Dezember des Beginnjahres oder im Jänner, Februar oder März des Folgejahres;
    der Sommer gehört nie dazu. -/
theorem betriebszeit_nur_winter (s : Nat) (d : Datum) (hm : d.monat ≤ 12) (h : inBetriebszeit s d = true) :
    (d.jahr = s ∧ d.monat = 12) ∨ (d.jahr = s + 1 ∧ d.monat ≤ 3) := by
  simp only [inBetriebszeit, betriebszeitBeginn, betriebszeitEnde, Bool.and_eq_true, le_wahr] at h
  omega

/-! ## Gruppengröße (§ 8 Abs 4) -/

/-- § 8 Abs 4 Satz 2 und 3: Ist eine Gruppe mit `n` Personen zulässig? Bis zwölf: ja. Von 13 bis 15: nur, wenn zwingende Gründe vorliegen und
    die Überschreitung kurzfristig ist (zwei Wertungen des Aufrufers, verknüpft mit `und`). Über 15: nein, gleichgültig, wie die Wertungen
    ausfallen. -/
def gruppeZulaessig (n : Nat) (zwingenderGrund kurzfristig : Wertung) : Wertung :=
  if n ≤ 12 then .ja
  else if n ≤ 15 then Wertung.und zwingenderGrund kurzfristig
  else .nein

/-- **Satz (§ 8 Abs 4, Grenzen beidseitig):** Zwölf Personen sind zulässig, 13 nur mit Wertung; 15 hängen an der Wertung, 16 sind unzulässig. -/
theorem gruppe_grenzen :
    gruppeZulaessig 12 .nein .nein = .ja ∧ gruppeZulaessig 13 .ja .ja = .ja ∧ gruppeZulaessig 13 .nein .ja = .nein ∧
    gruppeZulaessig 15 .ja .ja = .ja ∧ gruppeZulaessig 16 .ja .ja = .nein := by decide

/-- **Satz (§ 8 Abs 4, feststehend schlägt offen):** Bei mehr als 15 Personen ist die Gruppe unzulässig, wie auch immer die Wertungen ausfallen,
    auch wenn sie offen sind. -/
theorem gruppe_ueber_fuenfzehn_nie (n : Nat) (h : 15 < n) (z k : Wertung) : gruppeZulaessig n z k = .nein := by
  unfold gruppeZulaessig
  have h1 : ¬ n ≤ 12 := by omega
  have h2 : ¬ n ≤ 15 := by omega
  simp [h1, h2]

/-- **Satz (§ 8 Abs 4):** Für jede Gruppengröße von 13 bis 15 Personen ist das Ergebnis die Verknüpfung (`Wertung.und`) der beiden Wertungen, also allein von ihnen abhängig (sind beide offen, ist es offen). -/
theorem gruppe_dreizehn_haengt_an_wertung (n : Nat) (h1 : 13 ≤ n) (h2 : n ≤ 15) (z k : Wertung) :
    gruppeZulaessig n z k = Wertung.und z k := by
  have h3 : ¬ n ≤ 12 := by omega
  simp [gruppeZulaessig, h3, h2]

/-- **Beispiel (§ 8 Abs 4):** Beide Wertungen offen: 13 Personen bleiben offen; 14 Personen mit feststehendem zwingendem Grund, aber offener Kurzfristigkeit auch. -/
theorem gruppe_dreizehn_offen_beispiele : gruppeZulaessig 13 .offen .offen = .offen ∧ gruppeZulaessig 14 .ja .offen = .offen := by decide

/-- **Satz (§ 8 Abs 4):** Ist eine Gruppe zulässig, ist jede kleinere es auch (mit denselben Wertungen). -/
theorem gruppe_kleiner_bleibt_zulaessig (n m : Nat) (hm : m ≤ n) (z k : Wertung) (h : gruppeZulaessig n z k = .ja) :
    gruppeZulaessig m z k = .ja := by
  unfold gruppeZulaessig at h ⊢
  by_cases h1 : m ≤ 12
  · simp [h1]
  · by_cases h2 : n ≤ 12
    · omega
    · by_cases h3 : n ≤ 15
      · have h4 : m ≤ 15 := by omega
        simpa [h1, h2, h3, h4] using h
      · simp [h2, h3] at h

/-! ## Ruhen des Betriebes (§ 11a) -/

/-- § 11a Abs 1: Darf der Betrieb von `beginn` bis `ende` (beide Tage eingeschlossen) ruhen, bezogen auf die Saison `s`? Zulässig ist das Ruhen
    a) für die gesamte Betriebszeit (der Zeitraum umfasst sie vom ersten bis zum letzten Tag) oder b) ganz außerhalb der Betriebszeit
    (endet vor ihrem Beginn oder beginnt nach ihrem Ende). **Lesart:** Ein Ruhen, das die gesamte Betriebszeit umfasst und darüber
    hinausreicht, fällt unter lit a. -/
def ruhenZulaessig (s : Nat) (beginn ende : Datum) : Bool :=
  (Datum.le beginn (betriebszeitBeginn s) && Datum.le (betriebszeitEnde s) ende) ||
  Datum.lt ende (betriebszeitBeginn s) || Datum.lt (betriebszeitEnde s) beginn

/-- **Satz (§ 11a Abs 1 Satz 2, Grenzen beidseitig):** Ein Ruhen vom 1. November bis 14. Dezember (außerhalb) ist zulässig, schon ab dem
    15. Dezember (am ersten Tag der Betriebszeit) nicht mehr; die gesamte Betriebszeit vom 15. Dezember bis 20. März ist zulässig, aber bis zum
    19. März nicht. -/
theorem ruhen_grenzen :
    ruhenZulaessig 2026 ⟨2026, 11, 1⟩ ⟨2026, 12, 14⟩ = true ∧ ruhenZulaessig 2026 ⟨2026, 11, 1⟩ ⟨2026, 12, 15⟩ = false ∧
    ruhenZulaessig 2026 ⟨2026, 12, 15⟩ ⟨2027, 3, 20⟩ = true ∧ ruhenZulaessig 2026 ⟨2026, 12, 15⟩ ⟨2027, 3, 19⟩ = false ∧
    ruhenZulaessig 2026 ⟨2027, 3, 21⟩ ⟨2027, 5, 1⟩ = true ∧ ruhenZulaessig 2026 ⟨2027, 3, 20⟩ ⟨2027, 5, 1⟩ = false := by decide

/-- **Satz (§ 11a Abs 1 Satz 2):** Ein Ruhen, das innerhalb der Betriebszeit beginnt und endet (beide Tage in der Betriebszeit) und nicht deren
    gesamten Umfang hat, ist unzulässig („ein zeitweiliges Ruhen während der Betriebszeit ist nicht zulässig“). -/
theorem ruhen_mitten_in_saison_unzulaessig (s : Nat) (beginn ende : Datum) (hmb : beginn.monat ≤ 12) (hme : ende.monat ≤ 12)
    (hb : inBetriebszeit s beginn = true) (he : inBetriebszeit s ende = true)
    (hnicht : ¬ (Datum.le beginn (betriebszeitBeginn s) = true ∧ Datum.le (betriebszeitEnde s) ende = true)) :
    ruhenZulaessig s beginn ende = false := by
  cases hr : ruhenZulaessig s beginn ende with
  | false => rfl
  | true =>
    exfalso
    simp only [ruhenZulaessig, Bool.or_eq_true, Bool.and_eq_true] at hr
    simp only [inBetriebszeit, betriebszeitBeginn, betriebszeitEnde, Bool.and_eq_true, le_wahr] at hb he
    simp only [betriebszeitBeginn, betriebszeitEnde, le_wahr, lt_wahr] at hnicht hr
    omega

/-- § 11a Abs 3: Rechtzeitigkeit der nachträglichen Meldung des Ruhens (lit b) oder der Wiederaufnahme: binnen drei Wochen ab dem Tag des
    Ereignisses. **Lesart:** Das Ende der Frist ist der Tag, der dem Ereignistag nach drei Wochen entspricht (21 Tage später), wie bei
    Wochenfristen nach § 902 Abs 2 ABGB. -/
def ruhenMeldungNachtraeglichRechtzeitig (ereignis meldung : Datum) : Bool :=
  Datum.le ereignis meldung && Datum.le meldung (Datum.plusTage ereignis 21)

/-- **Satz (§ 11a Abs 3, Grenze beidseitig, Lesart):** Ruhen ab dem 1. Mai 2027: Meldung am 22. Mai noch rechtzeitig, am 23. Mai nicht mehr;
    vor dem Ereignis ist eine nachträgliche Meldung keine. -/
theorem ruhen_meldung_grenze :
    ruhenMeldungNachtraeglichRechtzeitig ⟨2027, 5, 1⟩ ⟨2027, 5, 22⟩ = true ∧
    ruhenMeldungNachtraeglichRechtzeitig ⟨2027, 5, 1⟩ ⟨2027, 5, 23⟩ = false ∧
    ruhenMeldungNachtraeglichRechtzeitig ⟨2027, 5, 1⟩ ⟨2027, 4, 30⟩ = false := by decide

/-! ## Fortbetrieb nach dem Tod des Inhabers (§ 11 Abs 2) -/

/-- § 11 Abs 2: Ende des Fortbetriebsrechts nach dem Tod am Tag `tod`: der 15. Mai des nächstfolgenden Jahres. **Lesart:** „nächstfolgendes
    Jahr“ ist das Kalenderjahr nach dem Todesjahr. -/
def fortbetriebEnde (tod : Datum) : Datum := ⟨tod.jahr + 1, 5, 15⟩

/-- § 11 Abs 2: Besteht am Tag `d` das Fortbetriebsrecht nach dem Tod am Tag `tod`? (Vom Todestag bis zum 15. Mai des Folgejahres einschließlich,
    **Lesart** für beide Endpunkte.) -/
def fortbetriebBerechtigt (tod d : Datum) : Bool :=
  Datum.le tod d && Datum.le d (fortbetriebEnde tod)

/-- **Satz (§ 11 Abs 2):** Stirbt der Bewilligungsinhaber in der Betriebszeit der Saison `s`, reicht das Fortbetriebsrecht mindestens bis zum
    letzten Tag dieser Betriebszeit: Die laufende Saison darf zu Ende geführt werden. -/
theorem fortbetrieb_deckt_laufende_saison (s : Nat) (tod : Datum) (h : inBetriebszeit s tod = true) :
    fortbetriebBerechtigt tod (betriebszeitEnde s) = true := by
  simp only [inBetriebszeit, betriebszeitBeginn, betriebszeitEnde, fortbetriebBerechtigt, fortbetriebEnde, Bool.and_eq_true,
    le_wahr] at h ⊢
  omega

/-- **Satz (§ 11 Abs 2):** Stirbt der Bewilligungsinhaber vor dem 15. Dezember eines Jahres (etwa zwischen zwei Saisonen), liegt die gesamte
    Betriebszeit der Saison, die in diesem Jahr beginnt, im Fortbetriebsrecht: Es reicht bis zum 15. Mai des Folgejahres, die Saison endet am
    20. März. -/
theorem fortbetrieb_deckt_naechste_saison (tod : Datum) (h2 : Datum.lt tod ⟨tod.jahr, 12, 15⟩ = true) :
    fortbetriebBerechtigt tod (betriebszeitBeginn tod.jahr) = true ∧ fortbetriebBerechtigt tod (betriebszeitEnde tod.jahr) = true := by
  simp only [betriebszeitBeginn, betriebszeitEnde, fortbetriebBerechtigt, fortbetriebEnde, Bool.and_eq_true, le_wahr,
    lt_wahr, true_and] at h2 ⊢
  omega

/-- **Beispiel (Grenze der Wirkung):** Stirbt der Inhaber am 20. Dezember 2026 (in der Saison 2026/27), dauert das Fortbetriebsrecht bis zum
    15. Mai 2027; der Beginn der nächsten Saison (15. Dezember 2027) liegt nicht mehr darin. Stirbt er dagegen am 10. Jänner 2027, reicht das Recht
    nach der Lesart von `fortbetriebEnde` bis 15. Mai 2028 und deckt auch die ganze nächste Saison 2027/28. -/
theorem fortbetrieb_endet_im_mai :
    fortbetriebBerechtigt ⟨2026, 12, 20⟩ (betriebszeitEnde 2026) = true ∧
    fortbetriebBerechtigt ⟨2026, 12, 20⟩ ⟨2027, 5, 15⟩ = true ∧ fortbetriebBerechtigt ⟨2026, 12, 20⟩ ⟨2027, 5, 16⟩ = false ∧
    fortbetriebBerechtigt ⟨2026, 12, 20⟩ (betriebszeitBeginn 2027) = false ∧
    fortbetriebBerechtigt ⟨2027, 1, 10⟩ (betriebszeitEnde 2027) = true := by decide

end AustrianLawLean.TSchischG.Betrieb
