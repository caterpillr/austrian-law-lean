import AustrianLawLean.Grundlagen.Wertung

/-!
# Europäische Betriebsverfassung: Geltungsbereich (§§ 171, 172 ArbVG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, ArbVG (Gesetzesnummer `10008329`): § 171 (`NOR40003578`), § 172 (`NOR40123110`).

Zitate:
* **§ 171 ArbVG:**
  * § 171 Abs 1 Satz 1: „Die Bestimmungen des V. Teiles gelten für“
  * § 171 Abs 1 Z 1 Satz 1: „Unternehmen, die“
  * § 171 Abs 1 Z 1 lit a Satz 1: „unter den II.“
  * § 171 Abs 1 Z 1 lit a Satz 2: „Teil fallen, deren“
  * § 171 Abs 1 Z 1 lit b: „zentrale Leitung im Inland liegt und die“
  * § 171 Abs 1 Z 1 lit c: „mindestens 1 000 Arbeitnehmer in den Mitgliedstaaten und“
  * § 171 Abs 1 Z 1 lit d: „jeweils mindestens 150 Arbeitnehmer davon in mindestens zwei Mitgliedstaaten beschäftigen;“
  * § 171 Abs 1 Z 2 Satz 1: „Unternehmensgruppen im Sinne des § 176, die“
  * § 171 Abs 1 Z 2 lit a Satz 1: „unter den II.“
  * § 171 Abs 1 Z 2 lit a Satz 2: „Teil fallen, deren“
  * § 171 Abs 1 Z 2 lit b: „zentrale Leitung im Inland liegt und die“
  * § 171 Abs 1 Z 2 lit c: „mindestens 1 000 Arbeitnehmer in den Mitgliedstaaten und“
  * § 171 Abs 1 Z 2 lit d: „jeweils mindestens 150 Arbeitnehmer davon in mindestens zwei der Unternehmensgruppe angehörenden Unternehmen in verschiedenen Mitgliedstaaten beschäftigen.“
  * § 171 Abs 2: „Mitgliedstaaten im Sinne des V. Teiles sind die Mitgliedstaaten der Europäischen Union sowie die anderen Vertragsparteien des Abkommens über den Europäischen Wirtschaftsraum.“
  * § 171 Abs 3: „Unter zentraler Leitung im Sinne des V. Teiles ist die zentrale Leitung des Unternehmens bzw., im Falle einer Unternehmensgruppe, die zentrale Leitung des herrschenden Unternehmens zu verstehen.“
  * § 171 Abs 4 Satz 1: „Liegt die zentrale Leitung nicht in einem Mitgliedstaat, gilt“
  * § 171 Abs 4 Z 1: „die Leitung des als Vertreter benannten Betriebes oder Unternehmens im Inland oder, in Ermangelung eines solchen,“
  * § 171 Abs 4 Z 2: „die Leitung des Betriebes oder Unternehmens im Inland, in dem verglichen mit den anderen in den Mitgliedstaaten liegenden Betrieben des Unternehmens oder Unternehmen der Unternehmensgruppe die meisten Arbeitnehmer beschäftigt sind, als zentrale Leitung im Sinne von Abs. 3.“
  * § 171 Abs 5 Satz 1: „Für die Ermittlung der gemäß Abs. 1 maßgebenden Arbeitnehmerzahl ist jeweils die Zahl der im Durchschnitt während der letzten zwei Jahre, gerechnet ab dem Antrag der Arbeitnehmer oder ihrer Vertreter oder des Vorschlages der zentralen Leitung gemäß § 177 Abs. 1, beschäftigten Arbeitnehmer (§ 36) zu berücksichtigen.“
  * § 171 Abs 5 Satz 2: „§ 40 Abs. 1 letzter Satz ist anzuwenden.“
  * § 171 Abs 6 Satz 1: „Die Befugnisse und Zuständigkeiten des Europäischen Betriebsrates und die Verfahren zur Unterrichtung und Anhörung der Arbeitnehmer erstrecken sich auf alle dem Unternehmen bzw. der Unternehmensgruppe im Sinne des V. Teiles angehörenden Betriebe und Unternehmen mit Sitz in den Mitgliedstaaten.“
  * § 171 Abs 6 Satz 2: „In der Vereinbarung gemäß den §§ 189 oder 190 kann ein größerer Geltungsbereich vorgesehen werden.“
* **§ 172 ArbVG:**
  * § 172: „Für die Ermittlung der Zahl der im Inland beschäftigten Arbeitnehmer (§ 171 Abs. 5), die Pflichten der inländischen örtlichen Unternehmensleitung gemäß den §§ 177 Abs. 2 und 3 und 206 Abs. 2, die Entsendung der österreichischen Mitglieder in das besondere Verhandlungsgremium (§§ 179, 180) bzw. in den Europäischen Betriebsrat (§ 193), die Beendigung ihrer Mitgliedschaft zum besonderen Verhandlungsgremium gemäß § 185 Abs. 2 Z 2 bis 4 und 6 bzw. zum Europäischen Betriebsrat gemäß § 196 Abs. 4 Z 2 bis 4 und 6, die für sie geltende Verschwiegenheitspflicht (§ 204) und die für sie geltenden Schutzbestimmungen (§ 205 Abs. 1) sowie das Recht auf Bildungsfreistellung (§ 205 Abs. 2) gelten die Bestimmungen des V. Teiles auch dann, wenn die zentrale Leitung nicht im Inland liegt.“

## Rechtsprechung

Aus dem Entscheidungstext: OGH 8 ObA 107/06b (`ECLI:AT:OGH0002:2007:008OBA00107.06B.0131.000`) zieht § 172 heran, um zu zeigen, dass der Gesetzgeber einzelne
Pflichten (unter anderem Auskünfte und Entsendungen) auch für Unternehmen mit zentraler Leitung außerhalb Österreichs vorsieht. Weitere Treffer zu §§ 171 und 172
wurden nicht ausgewertet; VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Gleich viele Arbeitnehmer (§ 171 Abs 4 Z 2):** Haben mehrere Einheiten die meisten Arbeitnehmer, sagt der Text nicht, welche Leitung gilt (offen).
* **Austritt eines Staates:** Der Text nennt die Mitgliedstaaten der Europäischen Union und die anderen Vertragsparteien des EWR-Abkommens; wer das ist, ist Eingabe.

## Befunde

* **Befund:** Das Unternehmen braucht 1 000 Arbeitnehmer in den Mitgliedstaaten und je 150 in zweien; bei 999 oder bei 149 in einem der zwei gilt der V. Teil nicht
  (`arbvg_europa_schwellen`).
* **Befund:** Ein Teil der Pflichten gilt auch dann, wenn die zentrale Leitung nicht in Österreich liegt (`arbvg_europa_auslandsleitung`).

## Annahmen

* Die Zahlen sind bereits für den Zeitraum der letzten zwei Jahre gemittelt (oder werden als Monatsstände eingegeben, `arbvgDurchschnittErreicht`); § 40 Abs 1 letzter
  Satz ist bei der Zählung anzuwenden (nicht gerechnet).
* Welcher Staat Mitgliedstaat ist, gibt der Aufrufer an: Die eingegebenen Listen enthalten nur Mitgliedstaaten.
* „Unter den II. Teil fallen“ ist eine Eingabe.

## Nicht modelliert

* § 176 (Begriff der Unternehmensgruppe) und die §§ 177 bis 207 (Verfahren, Gremium, Europäischer Betriebsrat).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 171, 172 ArbVG (Schwellen 1 000 und 150, zentrale Leitung, Auslandsleitung), OGH 8 ObA 107/06b | `arbvg_europa_schwellen`, `arbvg_europa_leitung`, `arbvg_europa_auslandsleitung`

namespace AustrianLawLean.ArbVG.EuropaGeltung171

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Summe einer Liste von Zahlen. -/
def summe (l : List Nat) : Nat := l.foldl (· + ·) 0

/-- **Schwellen eines Unternehmens (§ 171 Abs 1 Z 1 lit c und d):** mindestens 1 000 Arbeitnehmer in den Mitgliedstaaten und je mindestens 150 in mindestens zwei
    davon. `jeStaat` enthält je Mitgliedstaat die Zahl der Arbeitnehmer.
    @key 10008329/p171/abs1/z1/litb
    @key 10008329/p171/abs1/z1/litc
    @key 10008329/p171/abs1/z1/litd -/
def arbvgUnternehmenSchwellen (jeStaat : List Nat) : Bool :=
  decide (1000 ≤ summe jeStaat) && decide (2 ≤ (jeStaat.filter (150 ≤ ·)).length)

/-- Arbeitnehmer eines Unternehmens der Gruppe in einem Mitgliedstaat (je Unternehmen und Staat ein Eintrag). -/
structure Stand where
  unternehmen : Nat
  staat : Nat
  arbeitnehmer : Nat

/-- **Schwellen einer Unternehmensgruppe (§ 171 Abs 1 Z 2 lit c und d):** 1 000 insgesamt und zwei verschiedene Unternehmen in zwei verschiedenen Mitgliedstaaten mit
    je mindestens 150.
    @key 10008329/p171/abs1/z2/litb
    @key 10008329/p171/abs1/z2/litc
    @key 10008329/p171/abs1/z2/litd -/
def arbvgGruppeSchwellen (l : List Stand) : Bool :=
  decide (1000 ≤ summe (l.map Stand.arbeitnehmer)) &&
    l.any (fun a => 150 ≤ a.arbeitnehmer && l.any (fun b => 150 ≤ b.arbeitnehmer && a.unternehmen != b.unternehmen && a.staat != b.staat))

/-- **Geltung des V. Teiles (§ 171 Abs 1):** unter dem II. Teil, zentrale Leitung im Inland und die Schwellen; § 171 Abs 2 bestimmt die Mitgliedstaaten.
    @key 10008329/p171/abs1/satz1
    @key 10008329/p171/abs1/z1/satz1
    @key 10008329/p171/abs1/z1/lita/satz1
    @key 10008329/p171/abs1/z1/lita/satz2
    @key 10008329/p171/abs1/z2/satz1
    @key 10008329/p171/abs1/z2/lita/satz1
    @key 10008329/p171/abs1/z2/lita/satz2
    @key 10008329/p171/abs2
    @key 10008329/p171/abs3 -/
def arbvgGeltung (unterTeil2 leitungImInland : Wertung) (schwellen : Bool) : Wertung :=
  und unterTeil2 (und leitungImInland (ofBool schwellen))

/-- **Durchschnitt der letzten zwei Jahre (§ 171 Abs 5):** die Monatsstände erreichen im Mittel die Schwelle.
    @key 10008329/p171/abs5/satz1
    @key 10008329/p171/abs5/satz2 -/
def arbvgDurchschnittErreicht (monate : List Nat) (schwelle : Nat) : Bool := !monate.isEmpty && decide (schwelle * monate.length ≤ summe monate)

/-- Wer im Inland als zentrale Leitung gilt. -/
inductive Leitung where
  /-- Die zentrale Leitung liegt im Inland. -/
  | imInland
  /-- Ein als Vertreter benannter Betrieb oder Unternehmen im Inland. -/
  | vertreter
  /-- Die inländische Einheit mit den meisten Arbeitnehmern. -/
  | groessteEinheitImInland
  /-- Keine Leitung im Inland. -/
  | nichtImInland
  | offen
  deriving DecidableEq, Repr

/-- Höchste Zahl einer Liste. -/
def hoechste (l : List Nat) : Nat := l.foldl max 0

/-- **Zentrale Leitung bei Sitz außerhalb der Mitgliedstaaten (§ 171 Abs 3 und 4):** Liegt sie in einem Mitgliedstaat, kommt es darauf an, ob das Österreich ist; sonst
    zuerst der benannte Vertreter im Inland, sonst die Einheit im Inland mit den meisten Arbeitnehmern verglichen mit den anderen Einheiten in den Mitgliedstaaten.
    Bei Gleichstand mit einer ausländischen Einheit: offen.
    @key 10008329/p171/abs4/satz1
    @key 10008329/p171/abs4/z1
    @key 10008329/p171/abs4/z2 -/
def arbvgZentraleLeitung (inMitgliedstaat inOesterreich vertreterImInland : Bool) (inland ausland : List Nat) : Leitung :=
  if inMitgliedstaat then if inOesterreich then .imInland else .nichtImInland
  else if vertreterImInland then .vertreter
  else if inland.isEmpty then .nichtImInland
  else if hoechste ausland < hoechste inland then .groessteEinheitImInland
  else if hoechste inland < hoechste ausland then .nichtImInland
  else .offen

/-- **Reichweite (§ 171 Abs 6):** alle Betriebe und Unternehmen mit Sitz in den Mitgliedstaaten; eine Vereinbarung nach §§ 189 oder 190 kann mehr vorsehen (‚kann‘).
    `true`: in der Reichweite.
    @key 10008329/p171/abs6/satz1
    @key 10008329/p171/abs6/satz2 -/
def arbvgErfasst (sitzInMitgliedstaat vereinbartGroesser : Bool) : Bool := sitzInMitgliedstaat || vereinbartGroesser

/-- Die Angelegenheiten des § 172. -/
inductive Auslandsfrage where
  | arbeitnehmerzahl
  | pflichtenOertlicheLeitung
  | entsendung
  | beendigungMitgliedschaft
  | verschwiegenheit
  | schutz
  | bildungsfreistellung
  /-- Alles andere im V. Teil. -/
  | uebrige
  deriving DecidableEq, Repr

/-- **Gelten die Bestimmungen auch bei zentraler Leitung im Ausland (§ 172)?**
    @key 10008329/p172/t1 -/
def arbvgAuchBeiAuslandsleitung : Auslandsfrage → Bool
  | .uebrige => false
  | _ => true

/-- **Satz (Schwellen):** 999 insgesamt nein, 1 000 ja; 149 in einem der beiden Staaten nein, 150 ja; drei Staaten mit nur einem großen genügen nicht. Gruppe:
    zwei Unternehmen in zwei Staaten; ein Unternehmen in zwei Staaten oder zwei Unternehmen im selben Staat nicht. -/
theorem arbvg_europa_schwellen :
    arbvgUnternehmenSchwellen [850, 150] = true ∧ arbvgUnternehmenSchwellen [849, 150] = false ∧ arbvgUnternehmenSchwellen [1000, 149] = false ∧
    arbvgUnternehmenSchwellen [900, 100, 100] = false ∧
    arbvgGruppeSchwellen [⟨1, 1, 850⟩, ⟨2, 2, 150⟩] = true ∧ arbvgGruppeSchwellen [⟨1, 1, 850⟩, ⟨2, 2, 149⟩] = false ∧
    arbvgGruppeSchwellen [⟨1, 1, 500⟩, ⟨1, 2, 500⟩] = false ∧ arbvgGruppeSchwellen [⟨1, 1, 500⟩, ⟨2, 1, 500⟩] = false ∧
    arbvgGruppeSchwellen [⟨1, 1, 500⟩, ⟨2, 2, 499⟩] = false ∧
    arbvgGruppeSchwellen [⟨1, 1, 150⟩, ⟨2, 2, 150⟩, ⟨3, 3, 100⟩, ⟨4, 3, 100⟩, ⟨5, 3, 100⟩, ⟨6, 3, 100⟩, ⟨7, 3, 100⟩, ⟨8, 3, 100⟩, ⟨9, 3, 100⟩] = true ∧
    arbvgGruppeSchwellen [⟨1, 1, 150⟩, ⟨2, 2, 149⟩, ⟨3, 3, 101⟩, ⟨4, 3, 100⟩, ⟨5, 3, 100⟩, ⟨6, 3, 100⟩, ⟨7, 3, 100⟩, ⟨8, 3, 100⟩, ⟨9, 3, 100⟩] = false := by decide +kernel

/-- **Satz (Geltung und Durchschnitt):** ohne Leitung im Inland nein, offene Unterstellung offen; der Durchschnitt muss erreicht sein. -/
theorem arbvg_europa_geltung :
    arbvgGeltung ja ja true = ja ∧ arbvgGeltung ja nein true = nein ∧ arbvgGeltung offen ja true = offen ∧ arbvgGeltung ja ja false = nein ∧
    arbvgDurchschnittErreicht [900, 1100] 1000 = true ∧ arbvgDurchschnittErreicht [900, 1099] 1000 = false ∧
    arbvgDurchschnittErreicht [] 0 = false := by decide

/-- **Satz (zentrale Leitung):** Vertreter vor Größe; größte Einheit; Gleichstand offen; in einem anderen Mitgliedstaat nicht im Inland. -/
theorem arbvg_europa_leitung :
    arbvgZentraleLeitung true true false [] [] = .imInland ∧ arbvgZentraleLeitung true false true [500] [100] = .nichtImInland ∧
    arbvgZentraleLeitung false false true [10] [500] = .vertreter ∧ arbvgZentraleLeitung false false false [300, 200] [250] = .groessteEinheitImInland ∧
    arbvgZentraleLeitung false false false [200] [250] = .nichtImInland ∧ arbvgZentraleLeitung false false false [250] [250] = .offen ∧
    arbvgZentraleLeitung false false false [] [250] = .nichtImInland ∧
    arbvgZentraleLeitung false false false [1] [] = .groessteEinheitImInland ∧
    arbvgZentraleLeitung false false false [100, 100] [150] = .nichtImInland ∧
    arbvgZentraleLeitung false false false [150] [100, 100] = .groessteEinheitImInland ∧
    arbvgZentraleLeitung false false false [150] [150, 10] = .offen := by decide +kernel

/-- **Satz (Reichweite und § 172):** Sitz außerhalb nur bei Vereinbarung; § 172 erfasst die genannten Angelegenheiten, die übrigen nicht. -/
theorem arbvg_europa_auslandsleitung :
    arbvgErfasst true false = true ∧ arbvgErfasst false false = false ∧ arbvgErfasst false true = true ∧
    arbvgAuchBeiAuslandsleitung .arbeitnehmerzahl = true ∧ arbvgAuchBeiAuslandsleitung .entsendung = true ∧
    arbvgAuchBeiAuslandsleitung .bildungsfreistellung = true ∧ arbvgAuchBeiAuslandsleitung .uebrige = false := by decide

end AustrianLawLean.ArbVG.EuropaGeltung171
