/-!
# Notarversorgung: Beiträge, Fremdleistungen, Solidaritätsbeitrag und Anpassung fester Beträge (§§ 10, 11 Abs 2, 12, 25 NVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Notarversorgungsgesetz (NVG 2020, BGBl. I Nr. 100/2018, zuletzt geändert durch BGBl. I Nr. 50/2025;
RIS-Gesetzesnummer 20010533): § 10 (`NOR40210736`), § 11 (`NOR40210737`), § 12 (`NOR40210738`), § 25 (`NOR40210751`), § 23 (`NOR40210749`). Die Paragraphen dieses Moduls
haben keine kundgemachte künftige Fassung (abgefragt: Fassung vom 2. Jänner 2027). Die im Gesetz genannten Eurobeträge sind die Werte bei Inkrafttreten (2020); die
jährlichen Anpassungsfaktoren (§ 23) und der Beitragssatz (§ 10 Abs 3) setzt die Hauptversammlung der Versorgungsanstalt fest und stehen nicht im Gesetzestext: Sie sind Parameter.

Zitate:
* **§ 10 Abs 2:** „Die in die Vorsorge einbezogenen Personen haben monatlich einen Beitrag in der Höhe des jeweils als Beitragssatz festgesetzten Prozentsatzes der Beitragsgrundlage,
  mindestens jedoch 297,43 €, zu entrichten. Überschreitet der Beitragssatz 10%, so ist für jeden vollen Prozentpunkt darüber der jeweilige Mindestbeitrag um 29,73 € zu erhöhen.
  An die Stelle der genannten Beträge treten ab 1. Jänner eines jeden Jahres die unter Bedachtnahme auf § 25 mit dem jeweiligen Anpassungsfaktor (§ 23) vervielfachten Beträge.“
* **§ 10 Abs 4:** „Die Beitragspflicht beginnt mit dem Kalendermonat, in dem die Voraussetzung für die Einbeziehung in die Vorsorge eintritt; sie endet mit dem Kalendermonat, in dem diese Voraussetzung wegfällt.“
* **§ 11 Abs 2 Satz 1:** „Bedient sich eine in die Vorsorge einbezogene Person oder eine Notar-Partnerschaft, der die in die Vorsorge einbezogene Person angehört, einer Fremdleistung (§ 2 Z 6)
  und wird diese unmittelbar oder mittelbar durch ein oder mehrere Unternehmen im Sinne des § 5 Abs. 3 erbracht, so kann die in die Vorsorge einbezogene Person nur 75% des dafür von ihr
  geleisteten oder auf sie entfallenden, von den Finanzbehörden als Betriebsausgabe anerkannten Betrages unter Ausschluss der Umsatzsteuer als Minderung der Beitragsgrundlage geltend machen.“
* **§ 11 Abs 2 Satz 2:** „Weist die in die Vorsorge einbezogene Person nach, dass die dem/der Erbringer/in der Fremdleistung zu deren Erbringung entstandenen Aufwendungen exklusive Umsatzsteuer höher
  als 75% der von der in die Vorsorge einbezogenen Person oder der Notar-Partnerschaft für diese Fremdleistung an den/die Erbringer/in gezahlten Gegenleistung exklusive Umsatzsteuer sind,
  so kann die in die Vorsorge einbezogene Person dafür einen entsprechend höheren Betrag als Minderung der Beitragsgrundlage geltend machen, höchstens aber den von den Finanzbehörden als
  Betriebsausgabe anerkannten Betrag.“
* **§ 12 Abs 1 und 2:** „Von jeder nach diesem Bundesgesetz zur Auszahlung gelangenden Pension (ausgenommen Pensionssonderzahlungen) ist ein von der Hauptversammlung (§ 83 Abs. 4 Z 6) festgesetzter
  Beitrag einzubehalten, der jedoch 2,3% der zustehenden Leistung nicht überschreiten darf.“ und „Der Beitrag ist nur so weit zu entrichten, als damit der jeweils geltende Mindestbetrag der
  Berufsunfähigkeitspension (§ 52 Abs. 6 und 7) nicht unterschritten wird.“
* **§ 25:** „Zur Vervielfachung mit dem Anpassungsfaktor ist der am 31. Dezember des vorangegangenen Jahres geltende feste Betrag heranzuziehen; wird jedoch der feste Betrag mit 1. Jänner eines Jahres
  in Geltung gesetzt, so ist dieser Betrag zur Vervielfachung heranzuziehen. Der vervielfachte Betrag ist auf Cent zu runden.“
* **§ 23 Abs 8:** „Die zur Anpassung verwendeten Faktoren sind jeweils auf drei Dezimalen zu runden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` zu `"NVG §10"`, `"NVG §12"`, `"NVG §23"` und `"NVG §25"` beim Obersten Gerichtshof und beim Verwaltungsgerichtshof: Der Oberste Gerichtshof hat keine Treffer. Der Verwaltungsgerichtshof hat 12 Treffer zu „NVG §10“ und 2 zu „NVG §12“; sie betreffen
ausnahmslos das Notarversorgungsgesetz 1972 (RIS-Angabe „NVG 1972 §10“, „NVG 1972 §12“), nicht das NVG 2020, und sind nicht verwendet. Zu „NVG §23“ und „NVG §25“ gibt es keine Treffer. Damit gibt es keinen Praxisfall.

## Befunde

* **Mindestbeitrag steigt je vollem Prozentpunkt über 10 % (`mindestbeitrag_ab_11_prozent`):** Bei Beitragssatz 14 % beträgt der Mindestbeitrag im Gesetzesstand von 2020 297,43 € + 4 × 29,73 € = 416,35 €; bei 10,99 % noch 297,43 €. Der Beitrag ist nie niedriger als der Mindestbeitrag (`beitrag_mindestens_mindestbeitrag`).
* **Der Beitrag steigt mit der Grundlage (`beitrag_monoton`):** Höhere Beitragsgrundlage bedeutet nie einen niedrigeren Beitrag.
* **Anpassung mit Faktoren ab 1,000 senkt nie (`fortschreiben_nie_weniger`):** Der Satz gilt unter der Annahme, dass jeder Faktor mindestens 1,000 (1 000 Tausendstel) beträgt. Dass die Hauptversammlung nie einen niedrigeren Faktor festsetzt, folgt aus dem Gesetzestext der festen Beträge nicht; die Annahme ist Parameter, kein Befund über die Praxis.
* **Fremdleistung: Minderung nie unter 75 % und nie über dem anerkannten Betrag (`fremdleistung_zwischen_75_und_100`).**
* **Solidaritätsbeitrag höchstens 2,3 % und nie unter den Mindestbetrag (`solidaritaet_hoechstens_2_3`, `solidaritaet_laesst_mindestbetrag`):** Pensionssonderzahlungen sind ausgenommen (`solidaritaet_sonderzahlung_null`).
* **Eine Beitragspflicht gilt für den ganzen Kalendermonat (`beitragsmonate_ein_monat`):** Beginn und Ende im selben Monat ergeben einen vollen Beitragsmonat; es gibt keine tageweise Aufteilung.

Als „ausgewiesen“ gekennzeichnete Befunde entfalten nur die Definition (`decide` oder Umformung der Definition); sie sind keine zusätzliche Aussage über das Gesetz. Mehr als die Definition zeigen: `fortschreiben_nie_weniger`, `solidaritaet_laesst_mindestbetrag` und die Beispiele.

**Annahmen und Lesarten:**
* **Rundung:** Der Beitrag aus Prozentsatz mal Beitragsgrundlage wird kaufmännisch auf Cent gerundet (Lesart; für den Beitrag sagt das Gesetz nichts zur Rundung). Für angepasste feste Beträge ordnet § 25 „auf Cent zu runden“ an; die Rundungsregel (kaufmännisch) ist Lesart.
* **Fortschreibung:** Jedes Jahr wird der am 31. Dezember geltende Betrag mit dem Faktor des Jahres vervielfacht und gerundet; die Faktoren stehen als Liste (älteste zuerst) in Tausendsteln (Annahme aus § 23 Abs 8, drei Dezimalen).
* **Beitragssatz in Hundertstel Prozent** (1 400 = 14,00 %); „voller Prozentpunkt“ ist ein volles Hundert.
* **Fremdleistung:** Ob ein Unternehmen im Sinne des § 5 Abs 3 beteiligt ist, ist Eingabe von `fremdleistungMinderung`; ohne es gilt Abs 2 nicht (der Betrag bleibt dann ungemindert wie anerkannt). Den Betrag „entsprechend höher“ liest das Modell als den nachgewiesenen Aufwand des Erbringers, begrenzt durch den anerkannten Betrag. **Issue-Kandidat.**

## Nicht modelliert

* Beitragsgrundlage im Einzelnen (§ 11 Abs 1: Einkünfte aus selbständiger und nichtselbständiger Tätigkeit), Festsetzung durch die Anstalt (Abs 4), Kanzleiablöse (§ 10 Abs 5), Ruhen der Beitragspflicht (Abs 6).
* Fälligkeit, Beitragsschuldner, Neuberechnung und Verzugszinsen (§§ 13 bis 18), Beitragssatz selbst (Hauptversammlung, § 10 Abs 3), die Höhe des Solidaritätsbeitrags (Hauptversammlung).
* Die tatsächlichen Anpassungsfaktoren der Jahre 2021 bis 2026: Sie stehen nicht im RIS-Gesetzestext.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NVG.Beitrag

/-- Kaufmännische Rundung von `z / n` auf eine ganze Zahl (Lesart: Halbe aufrunden). -/
def rundeKaufm (z n : Nat) : Nat := (2 * z + n) / (2 * n)

/-- § 10 Abs 2 (Gesetzesstand 2020): der Mindestbeitrag in Cent (297,43 €). -/
def mindestbeitragBasis : Nat := 29743

/-- § 10 Abs 2 (Gesetzesstand 2020): der Zuschlag je vollem Prozentpunkt über 10 % in Cent (29,73 €). -/
def zuschlagJeProzentpunkt : Nat := 2973

/-- § 25 und § 23 Abs 8: ein fester Betrag (in Cent) wird Jahr für Jahr mit dem Faktor des Jahres (in Tausendsteln, 1 000 = 1,000) vervielfacht und auf Cent gerundet;
    `faktoren` listet die Faktoren der Jahre ab 2021, ältestes zuerst. Der jeweils am 31. Dezember geltende Betrag ist die Grundlage der Vervielfachung (§ 25 Satz 1). -/
def fortschreiben (basis : Nat) (faktoren : List Nat) : Nat :=
  faktoren.foldl (fun b f => rundeKaufm (b * f) 1000) basis

/-- Befund (ausgewiesen: entfaltet die Definition): Ohne Faktoren bleibt der feste Betrag der Betrag des Gesetzes (Stand 2020). -/
theorem fortschreiben_leer (basis : Nat) : fortschreiben basis [] = basis := rfl

/-- Befund: Mit Faktoren von mindestens 1,000 sinkt kein fester Betrag: Der angepasste Betrag ist nie kleiner als der Ausgangsbetrag. -/
theorem fortschreiben_nie_weniger (basis : Nat) (faktoren : List Nat) (h : ∀ f ∈ faktoren, 1000 ≤ f) :
    basis ≤ fortschreiben basis faktoren := by
  unfold fortschreiben
  induction faktoren generalizing basis with
  | nil => exact Nat.le_refl _
  | cons f fs ih =>
    have hf : 1000 ≤ f := h f (List.mem_cons_self ..)
    have hfs : ∀ g ∈ fs, 1000 ≤ g := fun g hg => h g (List.mem_cons_of_mem _ hg)
    simp only [List.foldl_cons]
    have step : basis ≤ rundeKaufm (basis * f) 1000 := by
      unfold rundeKaufm
      have : basis * 1000 ≤ basis * f := Nat.mul_le_mul_left _ hf
      omega
    exact Nat.le_trans step (ih _ hfs)

/-- § 10 Abs 2: der Mindestbeitrag in Cent bei Beitragssatz `satzBp` (Hundertstel Prozent, 1 400 = 14 %): der angepasste Mindestbeitrag plus der angepasste Zuschlag
    je vollem Prozentpunkt über 10 %. -/
def mindestbeitrag (satzBp : Nat) (faktoren : List Nat) : Nat :=
  fortschreiben mindestbeitragBasis faktoren + (if 1000 < satzBp then (satzBp - 1000) / 100 else 0) * fortschreiben zuschlagJeProzentpunkt faktoren

/-- § 10 Abs 2: der Monatsbeitrag in Cent: der Prozentsatz der Beitragsgrundlage `grundlage` (Cent), mindestens der Mindestbeitrag. -/
def beitrag (satzBp grundlage : Nat) (faktoren : List Nat) : Nat :=
  max (rundeKaufm (satzBp * grundlage) 10000) (mindestbeitrag satzBp faktoren)

/-- Befund (ausgewiesen: entfaltet die Definition): Der Beitrag ist nie niedriger als der Mindestbeitrag. -/
theorem beitrag_mindestens_mindestbeitrag (satzBp grundlage : Nat) (faktoren : List Nat) :
    mindestbeitrag satzBp faktoren ≤ beitrag satzBp grundlage faktoren := by
  unfold beitrag
  exact Nat.le_max_right _ _

/-- Befund: Eine höhere Beitragsgrundlage führt nie zu einem niedrigeren Beitrag. -/
theorem beitrag_monoton (satzBp g g' : Nat) (faktoren : List Nat) (h : g ≤ g') :
    beitrag satzBp g faktoren ≤ beitrag satzBp g' faktoren := by
  unfold beitrag rundeKaufm
  have : satzBp * g ≤ satzBp * g' := Nat.mul_le_mul_left _ h
  have h2 : (2 * (satzBp * g) + 10000) / (2 * 10000) ≤ (2 * (satzBp * g') + 10000) / (2 * 10000) :=
    Nat.div_le_div_right (by omega)
  omega

/-- Befund: Bis einschließlich 10,99 % bleibt der Mindestbeitrag der Grundbetrag, ab 11 % steigt er um einen Zuschlag je vollem Prozentpunkt (Gesetzesstand 2020 ohne Faktoren): 14 % ergibt 297,43 € + 4 × 29,73 € = 416,35 €. -/
theorem mindestbeitrag_ab_11_prozent :
    mindestbeitrag 1000 [] = 29743 ∧ mindestbeitrag 1099 [] = 29743 ∧ mindestbeitrag 1100 [] = 29743 + 2973 ∧
    mindestbeitrag 1400 [] = 41635 := by
  decide

/-- § 10 Abs 4 (Beitragsmonate): Zahl der Kalendermonate, für die ein Beitrag zu entrichten ist, von einschließlich `(Jahr, Monat)` des Beginns bis einschließlich des Endes; jeder angefangene Kalendermonat zählt voll. -/
def beitragsmonate (von bis : Nat × Nat) : Nat :=
  if von.1 * 12 + von.2 ≤ bis.1 * 12 + bis.2 then (bis.1 * 12 + bis.2) - (von.1 * 12 + von.2) + 1 else 0

/-- Befund (ausgewiesen: entfaltet die Definition): Beginnt und endet die Pflicht im selben Kalendermonat, ist genau ein voller Beitragsmonat zu zahlen. -/
theorem beitragsmonate_ein_monat (j m : Nat) : beitragsmonate (j, m) (j, m) = 1 := by
  simp [beitragsmonate]

/-- § 11 Abs 2: die zulässige Minderung der Beitragsgrundlage durch eine Fremdleistung in Cent. `anerkannt` ist der als Betriebsausgabe anerkannte Betrag (ohne Umsatzsteuer),
    `gegenleistung` die gezahlte Gegenleistung (ohne Umsatzsteuer), `aufwand` der nachgewiesene Aufwand des Erbringers (ohne Umsatzsteuer), `ueberUnternehmen` ob die Leistung über ein Unternehmen im Sinne des § 5 Abs 3 erbracht wird.
    Lesart: Der entsprechend höhere Betrag ist der nachgewiesene Aufwand, höchstens der anerkannte Betrag. -/
def fremdleistungMinderung (anerkannt gegenleistung aufwand : Nat) (ueberUnternehmen : Bool) : Nat :=
  if ueberUnternehmen = false then anerkannt
  else if 3 * gegenleistung < 4 * aufwand then min aufwand anerkannt
  else anerkannt * 75 / 100

/-- Befund: Bei Leistungen über ein Unternehmen nach § 5 Abs 3 beträgt die Minderung nie weniger als 75 % des anerkannten Betrags und nie mehr als dieser Betrag selbst, wenn der als Betriebsausgabe
    anerkannte Betrag die gezahlte Gegenleistung nicht übersteigt (Annahme `anerkannt ≤ gegenleistung`; ohne sie kann die Minderung unter 75 % des anerkannten Betrags liegen, weil das Modell den
    nachgewiesenen Aufwand als absoluten Betrag nimmt). -/
theorem fremdleistung_zwischen_75_und_100 (anerkannt gegenleistung aufwand : Nat) (h : anerkannt ≤ gegenleistung) :
    anerkannt * 75 / 100 ≤ fremdleistungMinderung anerkannt gegenleistung aufwand true ∧
    fremdleistungMinderung anerkannt gegenleistung aufwand true ≤ anerkannt := by
  unfold fremdleistungMinderung
  simp only [Bool.true_eq_false, ↓reduceIte]
  split
  · omega
  · omega

/-- Gegenbeispiel zur Annahme `anerkannt ≤ gegenleistung`: Ist der anerkannte Betrag (1 000) höher als die Gegenleistung (500) und der Aufwand 400, dann liegt die Minderung (400) unter 75 % des
    anerkannten Betrags (750). -/
theorem fremdleistung_ohne_annahme_unter_75 : fremdleistungMinderung 1000 500 400 true < 1000 * 75 / 100 := by
  decide

/-- § 12: der einbehaltene Solidaritätsbeitrag in Cent: `satzBp` der von der Hauptversammlung festgesetzte Satz (Hundertstel Prozent, höchstens 2,30 %), `leistung` die zustehende Pension (Cent),
    `mindest` der geltende Mindestbetrag der Berufsunfähigkeitspension; bei Pensionssonderzahlungen entfällt er. -/
def solidaritaet (satzBp leistung mindest : Nat) (sonderzahlung : Bool) : Nat :=
  if sonderzahlung then 0 else min (leistung * min satzBp 230 / 10000) (leistung - mindest)

/-- Befund: Der Solidaritätsbeitrag beträgt höchstens 2,3 % der zustehenden Leistung (ob der Satz höher festgesetzt wurde, ändert daran nichts). -/
theorem solidaritaet_hoechstens_2_3 (satzBp leistung mindest : Nat) (s : Bool) :
    solidaritaet satzBp leistung mindest s * 10000 ≤ leistung * 230 := by
  unfold solidaritaet
  split
  · omega
  · have h1 : min (leistung * min satzBp 230 / 10000) (leistung - mindest) ≤ leistung * min satzBp 230 / 10000 := Nat.min_le_left _ _
    have h2 : (leistung * min satzBp 230 / 10000) * 10000 ≤ leistung * min satzBp 230 := Nat.div_mul_le_self _ _
    have h3 : leistung * min satzBp 230 ≤ leistung * 230 := Nat.mul_le_mul_left _ (Nat.min_le_right _ _)
    generalize min (leistung * min satzBp 230 / 10000) (leistung - mindest) = x at *
    generalize leistung * min satzBp 230 / 10000 = y at *
    generalize leistung * min satzBp 230 = z at *
    have h4 : x * 10000 ≤ y * 10000 := Nat.mul_le_mul_right _ h1
    exact Nat.le_trans h4 (Nat.le_trans h2 h3)

/-- Befund: Die Pension nach Einbehalt unterschreitet den Mindestbetrag nie, solange sie davor nicht darunter lag: Hatte die Pension den Mindestbetrag, bleibt mindestens der Mindestbetrag übrig. -/
theorem solidaritaet_laesst_mindestbetrag (satzBp leistung mindest : Nat) (s : Bool) (h : mindest ≤ leistung) :
    mindest ≤ leistung - solidaritaet satzBp leistung mindest s := by
  unfold solidaritaet
  split
  · omega
  · have := Nat.min_le_right (leistung * min satzBp 230 / 10000) (leistung - mindest)
    omega

/-- Befund (ausgewiesen: entfaltet die Definition): Von Pensionssonderzahlungen wird nichts einbehalten. -/
theorem solidaritaet_sonderzahlung_null (satzBp leistung mindest : Nat) :
    solidaritaet satzBp leistung mindest true = 0 := by
  simp [solidaritaet]

/-! ## Beispiele -/

/-- Beispiel (Beitrag, jeder Ausgang), Gesetzesstand 2020 ohne Faktoren, Beitragssatz 14 % (angenommen): bei einer Beitragsgrundlage von 5 000 € (500 000 Cent) 700 € (70 000 Cent);
    bei 1 000 € Grundlage ergäbe der Prozentsatz 140 €, der Mindestbeitrag von 416,35 € gilt. Mit einem Faktor von 1,030 für ein Jahr steigt der Mindestbeitrag auf 306,35 € plus 4 × 30,62 € (297,43 € mal 1,030 gerundet, 29,73 € mal 1,030 gerundet). -/
theorem beispiel_beitrag :
    beitrag 1400 500000 [] = 70000 ∧ beitrag 1400 100000 [] = 41635 ∧
    mindestbeitrag 1400 [1030] = 30635 + 4 * 3062 := by
  decide

/-- Beispiel (Fremdleistung, jeder Ausgang): anerkannt 10 000 €, gezahlt 10 000 €, Aufwand des Erbringers 6 000 €: nur 75 % (7 500 €); Aufwand 9 000 € (über 75 %): 9 000 €;
    Aufwand 12 000 € (über dem anerkannten Betrag): höchstens 10 000 €; ohne Unternehmen: voller Betrag. -/
theorem beispiel_fremdleistung :
    fremdleistungMinderung 1000000 1000000 600000 true = 750000 ∧
    fremdleistungMinderung 1000000 1000000 900000 true = 900000 ∧
    fremdleistungMinderung 1000000 1000000 1200000 true = 1000000 ∧
    fremdleistungMinderung 1000000 1000000 600000 false = 1000000 := by
  decide

/-- Beispiel (Solidaritätsbeitrag, jeder Ausgang): Pension 4 000 €, Satz 2 % bei Mindestbetrag 2 955,17 €: 80 €; Pension 2 970 €: es bleibt der Mindestbetrag (14,83 € einbehalten, nicht 59,40 €);
    Satz 4 % wirkt nur bis 2,3 %: 92 €; Sonderzahlung: nichts. -/
theorem beispiel_solidaritaet :
    solidaritaet 200 400000 295517 false = 8000 ∧ solidaritaet 200 297000 295517 false = 1483 ∧
    solidaritaet 400 400000 295517 false = 9200 ∧ solidaritaet 200 400000 295517 true = 0 := by
  decide

end AustrianLawLean.NVG.Beitrag
